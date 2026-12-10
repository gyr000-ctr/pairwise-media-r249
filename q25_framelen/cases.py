
"""定界帧流构造（按种子生成；验收侧另有未公开的畸形与残量构造）。

帧以 0x7e 定界；帧体内 0x7e 与 0x7d 以 0x7d 转义，即 0x7d 0x5e 表示 0x7e、0x7d 0x5d 表示 0x7d。
解码后的帧体 = 类型字节 + 标志字节 + 序号 u16 小端 + 取值 + 载荷：
类型 1、2、3 的取值宽度分别为 1、2、4 字节小端无符号；载荷为任意字节，长度上限 1024 字节。
相邻帧之间恰好一个定界符，流尾留一个定界符；流尾没有定界符的字节是残量。
"""
import random
import struct

MAXBODY = 2048
MAXPAY = 1024
_W = {1: 1, 2: 2, 3: 4}
PUBLIC = ("one", "tiny", "escapes", "ascii", "mixed", "wide", "maxval", "zero",
          "bulk", "mid", "big", "empty")


def escape(body):
    """把帧体转义成线上字节（不含定界符）。"""
    if 0x7E not in body and 0x7D not in body:
        return bytes(body)
    out = bytearray()
    for b in body:
        if b == 0x7E:
            out += b"\x7d\x5e"
        elif b == 0x7D:
            out += b"\x7d\x5d"
        else:
            out.append(b)
    return bytes(out)


def frame(typ, seq=0, value=0, payload=b"", flags=0):
    """拼一帧的解码帧体（调用方负责再转义）。"""
    return (bytes([typ, flags]) + struct.pack("<H", seq & 0xFFFF)
            + int(value).to_bytes(_W[typ], "little") + bytes(payload))


def _payload(rnd, n, mode="pat"):
    if n <= 0:
        return b""
    if mode == "esc":
        return (b"\x7e\x7d" * (n // 2 + 1))[:n]
    if mode == "pat":
        base = b"payload-0123456789abcdef-mirror"
        return base[:n] if n <= len(base) else (base * (n // len(base) + 1))[:n]
    out = bytearray(rnd.randrange(0x41, 0x7B) for _ in range(n))
    if mode == "sparse":
        for k in range(0, n, 37):
            out[k] = 0x7E if (k // 37) % 2 else 0x7D
    return bytes(out)


def _frames(case, seed):
    rnd = random.Random(seed)
    if case == "empty":
        return []
    if case == "one":
        return [frame(2, 1, 1234, _payload(rnd, 5))]
    if case == "tiny":
        return [frame(1, 0, 7), frame(2, 1, 300, _payload(rnd, 1)),
                frame(3, 2, 70000, _payload(rnd, 2))]
    if case == "escapes":
        out = []
        for i in range(12):
            t = (1, 2, 3)[i % 3]
            out.append(frame(t, i, i * 9, _payload(rnd, 6 + i, "esc")))
        return out
    if case == "ascii":
        return [frame((1, 2, 3)[i % 3], i, i * 3, _payload(rnd, 40 + i, "sparse"))
                for i in range(9)]
    if case == "mixed":
        out = []
        for i in range(36):
            t = (1, 2, 3, 2)[i % 4]
            mode = "sparse" if i % 3 == 0 else "pat"
            out.append(frame(t, i & 0xFFFF, rnd.randrange(0, 1 << (8 * _W[t])),
                             _payload(rnd, (i * 13) % 90, mode)))
        return out
    if case == "wide":
        return [frame(3, i, 1 << 20, _payload(rnd, MAXPAY - (i % 2), "sparse"))
                for i in range(6)]
    if case == "maxval":
        out = [frame(1, i, 255) for i in range(9)]
        out += [frame(2, i, 65535) for i in range(9)]
        out += [frame(3, i, 4294967295) for i in range(9)]
        return out
    if case == "zero":
        return [frame((1, 2, 3)[i % 3], i, 0) for i in range(30)]
    if case in ("bulk", "mid", "big"):
        n = {"bulk": 40, "mid": 400, "big": 4200}[case]
        out = []
        for i in range(n):
            t = (1, 2, 3)[i % 3]
            out.append(frame(t, i & 0xFFFF, i % (1 << (8 * _W[t])),
                             _payload(rnd, 980, "pat")))
        return out
    raise ValueError(case)


def stream(case="mixed", seed=7):
    """返回 (字节串, 帧数)。"""
    fr = _frames(case, seed)
    return b"".join(escape(b) + b"\x7e" for b in fr), len(fr)


def split(data, mode="whole", seed=7, k=2):
    """把字节串切成片段列表（whole / byte / random）。"""
    n = len(data)
    if mode == "whole":
        return [data]
    if mode == "byte":
        return [data[i:i + 1] for i in range(n)] or [b""]
    if mode == "random":
        rnd = random.Random(seed)
        m = min(k, max(n - 1, 0))
        cuts = sorted(rnd.sample(range(1, n), m)) if n > 1 else []
        out = []
        prev = 0
        for c in cuts:
            out.append(data[prev:c])
            prev = c
        out.append(data[prev:])
        return out or [b""]
    raise ValueError(mode)
