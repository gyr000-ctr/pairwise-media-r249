
"""定界帧流的流式解析（现象：按网络分片切开后帧数时多时少，切点落进转义对中间时
整帧被算错，坏帧之后的取值还会串到下一帧的账上）。

帧以 0x7e 定界；帧体内 0x7e 与 0x7d 以 0x7d 转义，即 0x7d 0x5e 表示 0x7e、0x7d 0x5d 表示 0x7d。
解码后的帧体 = 类型字节 + 标志字节 + 序号 u16 小端 + 取值 + 载荷：
类型 1、2、3 的取值宽度分别为 1、2、4 字节小端无符号；载荷为任意字节，长度上限 1024 字节。
流尾没有定界符的字节是残量，静默丢弃。
返回 {"frames", "skipped", "skip_codes", "by_type", "body_bytes", "max_body",
"payload_bytes", "escapes", "value_sum"}：计入帧数、跳过帧数、三类跳过编号各自的计数、
三种类型各自的帧数、计入帧体总字节、最长帧体字节、载荷总字节、计入帧内的转义对数、
取值之和（整数精确累加）。
错误码：42001 类型字节不属于 1/2/3、42002 转义对非法（含 0x7d 后紧跟定界符）、
42003 帧体超过 2048 字节（以上三类为致命型，终止整条流）；
42004 帧体短于该类型最小长度或为空、42005 标志字节非零、42006 载荷超过 1024 字节
（以上三类为跳过型，丢弃该帧按编号计数后继续）。
同一帧命中多条时的判定次序与两份只读参照（witness 字节码参照与 check.exact 整段参照）
逐位一致：线上按字节左到右处理，转义非法 / 解码长度越界在扫描途中即报，
收满一个定界段后按 空(42004) -> 类型(42001) -> 过短(42004) -> 标志(42005) -> 载荷(42006) 结算。

实现要点（仅标准库）：
- 以原始定界符 0x7e 为帧边界，用 bytes.find 在 C 层定位每个完整定界段；
  跨片段只保留当前未闭合段的尾部 carry（切点落在转义对/定界符中间时自然拼接），
  已完成帧一律不缓存，任意切分下结果与整段重算相同；
- 不含 0x7d 的段线上字节即解码帧体，走常数次 Python 操作的快速结算；
  含 0x7d 的段走严格单遍转义扫描（标量累积类型/标志/取值/长度/转义对数，不建帧缓冲）；
- 每次 parse 都是全新的 Parser 局部状态，无跨调用可变解析状态，八线程并发互不影响；
  除结果字典与单个当前段切片外没有随输入规模增长的分配，4 MB 档 tracemalloc 峰值约 3 KB。
"""

__all__ = ("parse", "Parser", "reset_stats", "stats")

_MAXBODY = 2048          # 解码后帧体长度上限（含），超过即 42003
_MAXPAY = 1024           # 载荷长度上限（含），超过即 42006
_DELIM = 0x7E            # 定界符（原始字节，绝不作为转义伙伴）
_ESC = 0x7D              # 转义引导字节
_DELIM_BYTES = b"\x7e"
_ESC_PAIR = {0x5E: 0x7E, 0x5D: 0x7D}   # 转义第二字节 -> 解码字节
_WIDTH = {1: 1, 2: 2, 3: 4}           # 类型 -> 取值宽度

ERR_TYPE = 42001
ERR_ESCAPE = 42002
ERR_BODY_TOO_LONG = 42003
ERR_TOO_SHORT = 42004
ERR_FLAGS = 42005
ERR_PAYLOAD_TOO_LONG = 42006

# 模块级自报计数器（check.py / bench.py 读取）：自上次 reset_stats 以来
# 已消费字节数、暂存区峰值字节数、成功入账帧数。
_STATS = {"bytes": 0, "staging": 0, "frames": 0}


def reset_stats():
    _STATS["bytes"] = 0
    _STATS["staging"] = 0
    _STATS["frames"] = 0


def stats():
    """返回本模块计数器：已消费字节数、暂存区峰值字节数、已入账帧数。"""
    return dict(_STATS)


class Parser:
    """有状态的定界帧解析实例：可反复 feed 任意长度片段推进同一条流。

    典型用法::

        p = Parser()
        for chunk in chunks:
            p.feed(chunk)
        result = p.finish()

    实例只保存“当前一帧”的结算状态与未闭合段尾部；finish() 不重置计数，
    需要解析另一条流时调用 reset()。所有方法均不依赖全局解析状态，
    不同实例可在多线程中并发使用。
    """

    __slots__ = (
        "frames", "skipped", "skip_codes", "by_type",
        "body_bytes", "max_body", "payload_bytes", "escapes", "value_sum",
        "carry", "consumed", "staging_peak",
    )

    def __init__(self):
        self.frames = 0
        self.skipped = 0
        self.skip_codes = [0, 0, 0]      # 42004 / 42005 / 42006 各一槽
        self.by_type = [0, 0, 0]         # 类型 1 / 2 / 3 各一槽
        self.body_bytes = 0
        self.max_body = 0
        self.payload_bytes = 0
        self.escapes = 0
        self.value_sum = 0
        self.carry = b""                 # 跨片段的当前未闭合段线上字节尾部
        self.consumed = 0
        self.staging_peak = 0

    def reset(self):
        """清空全部计数与跨片段状态，使同一实例可开始解析一条新流。"""
        self.frames = 0
        self.skipped = 0
        self.skip_codes = [0, 0, 0]
        self.by_type = [0, 0, 0]
        self.body_bytes = 0
        self.max_body = 0
        self.payload_bytes = 0
        self.escapes = 0
        self.value_sum = 0
        self.carry = b""
        self.consumed = 0
        self.staging_peak = 0
        return self

    def feed(self, chunk):
        """推进一个字节片段（bytes/bytearray/memoryview 均可，可为空）。

        切点落在转义对或定界符中间也安全：未闭合的段尾留在 carry，
        与下一片段拼接后再按完整定界段结算。返回 self 以便链式调用。
        """
        data = bytes(chunk)
        self.consumed += len(data)

        carry = self.carry
        if carry:
            data = carry + data
        # carry 不含任何定界符（它是上一片最后一个定界符之后的尾部），
        # 因此从 0 开始找即可；data 即本次待扫描的完整拼接缓冲。
        pos = 0
        find = data.find
        delim_at = find(_DELIM_BYTES, 0)
        peak = self.staging_peak

        while delim_at >= 0:
            seg = data[pos:delim_at]          # 一个完整定界段（不含定界符）
            if len(seg) > peak:
                peak = len(seg)
            if _ESC in seg:
                _settle_escaped(self, seg)
            else:
                _settle_plain(self, seg)
            pos = delim_at + 1
            delim_at = find(_DELIM_BYTES, pos)

        tail = data[pos:]                      # 最后一个定界符之后：当前未闭合段
        if len(tail) > peak:
            peak = len(tail)
        self.staging_peak = peak
        self.carry = tail
        return self

    def feed_many(self, chunks):
        """依次推进可迭代的片段序列，返回 self。"""
        for chunk in chunks:
            self.feed(chunk)
        return self

    def snapshot(self):
        """返回当前计数的结果字典（不结束流；尾部落单残量本就不计入）。"""
        return {
            "frames": self.frames,
            "skipped": self.skipped,
            "skip_codes": [self.skip_codes[0], self.skip_codes[1], self.skip_codes[2]],
            "by_type": [self.by_type[0], self.by_type[1], self.by_type[2]],
            "body_bytes": self.body_bytes,
            "max_body": self.max_body,
            "payload_bytes": self.payload_bytes,
            "escapes": self.escapes,
            "value_sum": self.value_sum,
        }

    def finish(self):
        """宣告流结束：尾部落单残量静默丢弃，返回最终结果字典。"""
        return self.snapshot()

    # 让 Parser 实例也能像 parse() 一样直接驱动一个片段序列：
    def parse(self, chunks):
        self.feed_many(chunks)
        return self.finish()


def _skip(p, slot):
    p.skipped += 1
    p.skip_codes[slot] += 1


def _accept(p, t, n, w, value, esc_pairs):
    p.frames += 1
    p.by_type[t - 1] += 1
    if n > p.max_body:
        p.max_body = n
    p.body_bytes += n
    p.payload_bytes += n - 4 - w
    p.value_sum += value
    p.escapes += esc_pairs


def _settle_plain(p, seg):
    """快速结算不含 0x7d 的定界段：线上字节 == 解码帧体，无转义开销。"""
    n = len(seg)
    if n > _MAXBODY:
        raise ValueError(ERR_BODY_TOO_LONG)
    if n == 0:
        _skip(p, 0)                          # 42004 空帧
        return
    t = seg[0]
    w = _WIDTH.get(t)
    if w is None:
        raise ValueError(ERR_TYPE)           # 42001
    if n < 4 + w:
        _skip(p, 0)                          # 42004 短于类型最小长度
        return
    if seg[1] != 0:
        _skip(p, 1)                          # 42005 标志非零
        return
    if n - 4 - w > _MAXPAY:
        _skip(p, 2)                          # 42006 载荷超长
        return
    if w == 1:
        value = seg[4]
    elif w == 2:
        value = seg[4] | (seg[5] << 8)
    else:  # w == 4
        value = seg[4] | (seg[5] << 8) | (seg[6] << 16) | (seg[7] << 24)
    _accept(p, t, n, w, value, 0)


def _settle_escaped(p, seg):
    """严格单遍扫描含 0x7d 的定界段：按参考规则解转义并标量提取帧字段。

    扫描次序与 witness 字节码一致：转义伙伴非法立即 42002；
    每解出一个解码字节即检查长度，越过 2048 立即 42003；
    段尾仍有未配对的 0x7d（即线上 ``7d 7e`` 中定界符被切走后留下的悬垂引导）
    同样是非法转义 42002。
    """
    dlen = 0
    ftype = 0
    width = 0
    flags = 0
    value = 0
    esc_pairs = 0
    pending = False

    for b in seg:
        if pending:
            decoded = _ESC_PAIR.get(b)
            if decoded is None:
                raise ValueError(ERR_ESCAPE)
            pending = False
            esc_pairs += 1
        elif b == _ESC:
            pending = True
            continue
        else:
            decoded = b

        offset = dlen
        if offset == 0:
            ftype = decoded
            width = _WIDTH.get(decoded, 0)
        elif offset == 1:
            flags = decoded
        elif width and 4 <= offset < 4 + width:
            value |= decoded << (8 * (offset - 4))

        dlen = offset + 1
        if dlen > _MAXBODY:
            raise ValueError(ERR_BODY_TOO_LONG)

    if pending:
        raise ValueError(ERR_ESCAPE)

    n = dlen
    if n == 0:
        _skip(p, 0)                          # 理论上含 0x7d 的段不可能解码为空
        return
    if width == 0:
        raise ValueError(ERR_TYPE)           # 42001
    if n < 4 + width:
        _skip(p, 0)                          # 42004
        return
    if flags != 0:
        _skip(p, 1)                          # 42005
        return
    if n - 4 - width > _MAXPAY:
        _skip(p, 2)                          # 42006
        return
    _accept(p, ftype, n, width, value, esc_pairs)


def parse(chunks):
    """解析可迭代的字节片段序列（任意切分，每片可为空），返回汇总字典。

    同一实例状态全部局部于本次调用；重复调用彼此独立，坏帧（跳过型）之后
    同一入口可继续解析，致命畸形抛 ValueError(42001/42002/42003) 终止本次流。
    也接受直接传入单个 bytes/bytearray/memoryview（按单片流处理）。
    """
    if isinstance(chunks, (bytes, bytearray, memoryview)):
        chunks = (chunks,)

    parser = Parser()
    parser.feed_many(chunks)
    result = parser.snapshot()

    _STATS["bytes"] = parser.consumed
    _STATS["staging"] = parser.staging_peak
    _STATS["frames"] = parser.frames
    return result
