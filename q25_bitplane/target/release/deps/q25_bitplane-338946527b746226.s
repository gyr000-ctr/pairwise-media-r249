	.att_syntax
	.file	"q25_bitplane.ef64cf0d7080a663-cgu.0"
	.section	.text._RINvNtCskADBYZwJmSU_4core3ptr9drop_glueINtNtCsgFX3jaOk65H_5alloc3vec3VecIBC_hEEECskyhP8xI3kBj_12q25_bitplane,"ax",@progbits
	.prefalign	4, .Lfunc_end0, nop
	.type	_RINvNtCskADBYZwJmSU_4core3ptr9drop_glueINtNtCsgFX3jaOk65H_5alloc3vec3VecIBC_hEEECskyhP8xI3kBj_12q25_bitplane,@function
_RINvNtCskADBYZwJmSU_4core3ptr9drop_glueINtNtCsgFX3jaOk65H_5alloc3vec3VecIBC_hEEECskyhP8xI3kBj_12q25_bitplane:
	.cfi_startproc
	pushq	%rbp
	.cfi_def_cfa_offset 16
	pushq	%r15
	.cfi_def_cfa_offset 24
	pushq	%r14
	.cfi_def_cfa_offset 32
	pushq	%r13
	.cfi_def_cfa_offset 40
	pushq	%r12
	.cfi_def_cfa_offset 48
	pushq	%rbx
	.cfi_def_cfa_offset 56
	pushq	%rax
	.cfi_def_cfa_offset 64
	.cfi_offset %rbx, -56
	.cfi_offset %r12, -48
	.cfi_offset %r13, -40
	.cfi_offset %r14, -32
	.cfi_offset %r15, -24
	.cfi_offset %rbp, -16
	movq	%rdi, %r14
	movq	8(%rdi), %rax
	movq	%rax, (%rsp)
	movq	16(%rdi), %r12
	testq	%r12, %r12
	je	.LBB0_5
	data16
	leaq	_RNvNCNKNvCskyhP8xI3kBj_12q25_bitplane4LIVE0s_023___RUST_STD_INTERNAL_VAL@TLSGD(%rip), %rdi
	data16
	data16
	rex64
	callq	__tls_get_addr@PLT
	movq	%rax, %r15
	movq	(%rsp), %rax
	leaq	8(%rax), %r13
	movq	free@GOTPCREL(%rip), %rbp
	jmp	.LBB0_2
	.p2align	4
.LBB0_4:
	addq	$24, %r13
	decq	%r12
	je	.LBB0_5
.LBB0_2:
	movq	-8(%r13), %rbx
	testq	%rbx, %rbx
	je	.LBB0_4
	movq	(%r13), %rdi
	callq	*%rbp
	subq	%rbx, (%r15)
	jmp	.LBB0_4
.LBB0_5:
	movq	(%r14), %rax
	testq	%rax, %rax
	je	.LBB0_7
	shlq	$3, %rax
	leaq	(%rax,%rax,2), %rbx
	movq	(%rsp), %rdi
	callq	*free@GOTPCREL(%rip)
	data16
	leaq	_RNvNCNKNvCskyhP8xI3kBj_12q25_bitplane4LIVE0s_023___RUST_STD_INTERNAL_VAL@TLSGD(%rip), %rdi
	data16
	data16
	rex64
	callq	__tls_get_addr@PLT
	subq	%rbx, (%rax)
.LBB0_7:
	addq	$8, %rsp
	.cfi_def_cfa_offset 56
	popq	%rbx
	.cfi_def_cfa_offset 48
	popq	%r12
	.cfi_def_cfa_offset 40
	popq	%r13
	.cfi_def_cfa_offset 32
	popq	%r14
	.cfi_def_cfa_offset 24
	popq	%r15
	.cfi_def_cfa_offset 16
	popq	%rbp
	.cfi_def_cfa_offset 8
	retq
.Lfunc_end0:
	.size	_RINvNtCskADBYZwJmSU_4core3ptr9drop_glueINtNtCsgFX3jaOk65H_5alloc3vec3VecIBC_hEEECskyhP8xI3kBj_12q25_bitplane, .Lfunc_end0-_RINvNtCskADBYZwJmSU_4core3ptr9drop_glueINtNtCsgFX3jaOk65H_5alloc3vec3VecIBC_hEEECskyhP8xI3kBj_12q25_bitplane
	.cfi_endproc

	.section	.text._RINvNtCskADBYZwJmSU_4core3ptr9drop_glueINtNtCsgFX3jaOk65H_5alloc3vec3VecIBC_tEEECskyhP8xI3kBj_12q25_bitplane,"ax",@progbits
	.prefalign	4, .Lfunc_end1, nop
	.type	_RINvNtCskADBYZwJmSU_4core3ptr9drop_glueINtNtCsgFX3jaOk65H_5alloc3vec3VecIBC_tEEECskyhP8xI3kBj_12q25_bitplane,@function
_RINvNtCskADBYZwJmSU_4core3ptr9drop_glueINtNtCsgFX3jaOk65H_5alloc3vec3VecIBC_tEEECskyhP8xI3kBj_12q25_bitplane:
	.cfi_startproc
	pushq	%rbp
	.cfi_def_cfa_offset 16
	pushq	%r15
	.cfi_def_cfa_offset 24
	pushq	%r14
	.cfi_def_cfa_offset 32
	pushq	%r13
	.cfi_def_cfa_offset 40
	pushq	%r12
	.cfi_def_cfa_offset 48
	pushq	%rbx
	.cfi_def_cfa_offset 56
	pushq	%rax
	.cfi_def_cfa_offset 64
	.cfi_offset %rbx, -56
	.cfi_offset %r12, -48
	.cfi_offset %r13, -40
	.cfi_offset %r14, -32
	.cfi_offset %r15, -24
	.cfi_offset %rbp, -16
	movq	%rdi, %r14
	movq	8(%rdi), %rax
	movq	%rax, (%rsp)
	movq	16(%rdi), %r12
	testq	%r12, %r12
	je	.LBB1_5
	data16
	leaq	_RNvNCNKNvCskyhP8xI3kBj_12q25_bitplane4LIVE0s_023___RUST_STD_INTERNAL_VAL@TLSGD(%rip), %rdi
	data16
	data16
	rex64
	callq	__tls_get_addr@PLT
	movq	%rax, %r15
	movq	(%rsp), %rax
	leaq	8(%rax), %r13
	movq	free@GOTPCREL(%rip), %rbp
	jmp	.LBB1_2
	.p2align	4
.LBB1_4:
	addq	$24, %r13
	decq	%r12
	je	.LBB1_5
.LBB1_2:
	movq	-8(%r13), %rbx
	testq	%rbx, %rbx
	je	.LBB1_4
	movq	(%r13), %rdi
	addq	%rbx, %rbx
	callq	*%rbp
	subq	%rbx, (%r15)
	jmp	.LBB1_4
.LBB1_5:
	movq	(%r14), %rax
	testq	%rax, %rax
	je	.LBB1_7
	shlq	$3, %rax
	leaq	(%rax,%rax,2), %rbx
	movq	(%rsp), %rdi
	callq	*free@GOTPCREL(%rip)
	data16
	leaq	_RNvNCNKNvCskyhP8xI3kBj_12q25_bitplane4LIVE0s_023___RUST_STD_INTERNAL_VAL@TLSGD(%rip), %rdi
	data16
	data16
	rex64
	callq	__tls_get_addr@PLT
	subq	%rbx, (%rax)
.LBB1_7:
	addq	$8, %rsp
	.cfi_def_cfa_offset 56
	popq	%rbx
	.cfi_def_cfa_offset 48
	popq	%r12
	.cfi_def_cfa_offset 40
	popq	%r13
	.cfi_def_cfa_offset 32
	popq	%r14
	.cfi_def_cfa_offset 24
	popq	%r15
	.cfi_def_cfa_offset 16
	popq	%rbp
	.cfi_def_cfa_offset 8
	retq
.Lfunc_end1:
	.size	_RINvNtCskADBYZwJmSU_4core3ptr9drop_glueINtNtCsgFX3jaOk65H_5alloc3vec3VecIBC_tEEECskyhP8xI3kBj_12q25_bitplane, .Lfunc_end1-_RINvNtCskADBYZwJmSU_4core3ptr9drop_glueINtNtCsgFX3jaOk65H_5alloc3vec3VecIBC_tEEECskyhP8xI3kBj_12q25_bitplane
	.cfi_endproc

	.section	.text._RNvCs5fGHjzWXRav_7___rustc12___rust_alloc,"ax",@progbits
	.globl	_RNvCs5fGHjzWXRav_7___rustc12___rust_alloc
	.prefalign	4, .Lfunc_end2, nop
	.type	_RNvCs5fGHjzWXRav_7___rustc12___rust_alloc,@function
_RNvCs5fGHjzWXRav_7___rustc12___rust_alloc:
	.cfi_startproc
	pushq	%r14
	.cfi_def_cfa_offset 16
	pushq	%rbx
	.cfi_def_cfa_offset 24
	pushq	%rax
	.cfi_def_cfa_offset 32
	.cfi_offset %rbx, -24
	.cfi_offset %r14, -16
	movq	%rdi, %rbx
	cmpq	$17, %rsi
	setb	%al
	cmpq	%rdi, %rsi
	setbe	%cl
	testb	%cl, %al
	je	.LBB2_5
	movq	%rbx, %rdi
	callq	*malloc@GOTPCREL(%rip)
	testq	%rax, %rax
	jne	.LBB2_2
	jmp	.LBB2_6
.LBB2_5:
	movq	$0, (%rsp)
	cmpq	$9, %rsi
	movl	$8, %eax
	cmovaeq	%rsi, %rax
	movq	%rsp, %rdi
	movq	%rax, %rsi
	movq	%rbx, %rdx
	callq	*posix_memalign@GOTPCREL(%rip)
	testl	%eax, %eax
	je	.LBB2_7
.LBB2_6:
	xorl	%eax, %eax
	addq	$8, %rsp
	.cfi_def_cfa_offset 24
	popq	%rbx
	.cfi_def_cfa_offset 16
	popq	%r14
	.cfi_def_cfa_offset 8
	retq
.LBB2_7:
	.cfi_def_cfa_offset 32
	movq	(%rsp), %rax
	testq	%rax, %rax
	je	.LBB2_6
.LBB2_2:
	movq	%rax, %r14
	data16
	leaq	_RNvNCNKNvCskyhP8xI3kBj_12q25_bitplane6ALLOCS0s_023___RUST_STD_INTERNAL_VAL@TLSGD(%rip), %rdi
	data16
	data16
	rex64
	callq	__tls_get_addr@PLT
	incq	(%rax)
	data16
	leaq	_RNvNCNKNvCskyhP8xI3kBj_12q25_bitplane4LIVE0s_023___RUST_STD_INTERNAL_VAL@TLSGD(%rip), %rdi
	data16
	data16
	rex64
	callq	__tls_get_addr@PLT
	addq	(%rax), %rbx
	movq	%rbx, (%rax)
	data16
	leaq	_RNvNCNKNvCskyhP8xI3kBj_12q25_bitplane4PEAK0s_023___RUST_STD_INTERNAL_VAL@TLSGD(%rip), %rdi
	data16
	data16
	rex64
	callq	__tls_get_addr@PLT
	cmpq	(%rax), %rbx
	jle	.LBB2_4
	movq	%rbx, (%rax)
.LBB2_4:
	movq	%r14, %rax
	addq	$8, %rsp
	.cfi_def_cfa_offset 24
	popq	%rbx
	.cfi_def_cfa_offset 16
	popq	%r14
	.cfi_def_cfa_offset 8
	retq
.Lfunc_end2:
	.size	_RNvCs5fGHjzWXRav_7___rustc12___rust_alloc, .Lfunc_end2-_RNvCs5fGHjzWXRav_7___rustc12___rust_alloc
	.cfi_endproc

	.section	.text._RNvCs5fGHjzWXRav_7___rustc14___rust_dealloc,"ax",@progbits
	.globl	_RNvCs5fGHjzWXRav_7___rustc14___rust_dealloc
	.prefalign	4, .Lfunc_end3, nop
	.type	_RNvCs5fGHjzWXRav_7___rustc14___rust_dealloc,@function
_RNvCs5fGHjzWXRav_7___rustc14___rust_dealloc:
	.cfi_startproc
	pushq	%rbx
	.cfi_def_cfa_offset 16
	.cfi_offset %rbx, -16
	movq	%rsi, %rbx
	callq	*free@GOTPCREL(%rip)
	data16
	leaq	_RNvNCNKNvCskyhP8xI3kBj_12q25_bitplane4LIVE0s_023___RUST_STD_INTERNAL_VAL@TLSGD(%rip), %rdi
	data16
	data16
	rex64
	callq	__tls_get_addr@PLT
	subq	%rbx, (%rax)
	popq	%rbx
	.cfi_def_cfa_offset 8
	retq
.Lfunc_end3:
	.size	_RNvCs5fGHjzWXRav_7___rustc14___rust_dealloc, .Lfunc_end3-_RNvCs5fGHjzWXRav_7___rustc14___rust_dealloc
	.cfi_endproc

	.section	.text._RNvCs5fGHjzWXRav_7___rustc14___rust_realloc,"ax",@progbits
	.globl	_RNvCs5fGHjzWXRav_7___rustc14___rust_realloc
	.prefalign	4, .Lfunc_end4, nop
	.type	_RNvCs5fGHjzWXRav_7___rustc14___rust_realloc,@function
_RNvCs5fGHjzWXRav_7___rustc14___rust_realloc:
	.cfi_startproc
	pushq	%r14
	.cfi_def_cfa_offset 16
	pushq	%rbx
	.cfi_def_cfa_offset 24
	pushq	%rax
	.cfi_def_cfa_offset 32
	.cfi_offset %rbx, -24
	.cfi_offset %r14, -16
	movq	%rsi, %rax
	cmpq	$17, %rdx
	setb	%r8b
	cmpq	%rcx, %rdx
	setbe	%sil
	andb	%r8b, %sil
	movq	%rcx, %rbx
	subq	%rax, %rbx
	testb	%sil, %sil
	je	.LBB4_1
	movq	%rcx, %rsi
	callq	*realloc@GOTPCREL(%rip)
	testq	%rax, %rax
	jne	.LBB4_4
.LBB4_6:
	addq	$8, %rsp
	.cfi_def_cfa_offset 24
	popq	%rbx
	.cfi_def_cfa_offset 16
	popq	%r14
	.cfi_def_cfa_offset 8
	retq
.LBB4_1:
	.cfi_def_cfa_offset 32
	movq	%rdx, %rsi
	movq	%rax, %rdx
	callq	*_RNvNtNtCs8ZKwes1zzDd_3std3sys5alloc16realloc_fallback@GOTPCREL(%rip)
	testq	%rax, %rax
	je	.LBB4_6
.LBB4_4:
	movq	%rax, %r14
	data16
	leaq	_RNvNCNKNvCskyhP8xI3kBj_12q25_bitplane6ALLOCS0s_023___RUST_STD_INTERNAL_VAL@TLSGD(%rip), %rdi
	data16
	data16
	rex64
	callq	__tls_get_addr@PLT
	incq	(%rax)
	data16
	leaq	_RNvNCNKNvCskyhP8xI3kBj_12q25_bitplane4LIVE0s_023___RUST_STD_INTERNAL_VAL@TLSGD(%rip), %rdi
	data16
	data16
	rex64
	callq	__tls_get_addr@PLT
	addq	(%rax), %rbx
	movq	%rbx, (%rax)
	data16
	leaq	_RNvNCNKNvCskyhP8xI3kBj_12q25_bitplane4PEAK0s_023___RUST_STD_INTERNAL_VAL@TLSGD(%rip), %rdi
	data16
	data16
	rex64
	callq	__tls_get_addr@PLT
	movq	%rax, %rcx
	movq	%r14, %rax
	cmpq	(%rcx), %rbx
	jle	.LBB4_6
	movq	%rbx, (%rcx)
	addq	$8, %rsp
	.cfi_def_cfa_offset 24
	popq	%rbx
	.cfi_def_cfa_offset 16
	popq	%r14
	.cfi_def_cfa_offset 8
	retq
.Lfunc_end4:
	.size	_RNvCs5fGHjzWXRav_7___rustc14___rust_realloc, .Lfunc_end4-_RNvCs5fGHjzWXRav_7___rustc14___rust_realloc
	.cfi_endproc

	.section	.text._RNvCs5fGHjzWXRav_7___rustc19___rust_alloc_zeroed,"ax",@progbits
	.globl	_RNvCs5fGHjzWXRav_7___rustc19___rust_alloc_zeroed
	.prefalign	4, .Lfunc_end5, nop
	.type	_RNvCs5fGHjzWXRav_7___rustc19___rust_alloc_zeroed,@function
_RNvCs5fGHjzWXRav_7___rustc19___rust_alloc_zeroed:
	.cfi_startproc
	pushq	%r15
	.cfi_def_cfa_offset 16
	pushq	%r14
	.cfi_def_cfa_offset 24
	pushq	%rbx
	.cfi_def_cfa_offset 32
	subq	$16, %rsp
	.cfi_def_cfa_offset 48
	.cfi_offset %rbx, -32
	.cfi_offset %r14, -24
	.cfi_offset %r15, -16
	movq	%rdi, %rbx
	cmpq	$17, %rsi
	setb	%al
	cmpq	%rdi, %rsi
	setbe	%cl
	testb	%cl, %al
	je	.LBB5_5
	movq	%rbx, %rdi
	callq	*malloc@GOTPCREL(%rip)
	movq	%rax, %r14
	testq	%r14, %r14
	jne	.LBB5_2
	jmp	.LBB5_8
.LBB5_5:
	movq	$0, 8(%rsp)
	cmpq	$9, %rsi
	movl	$8, %eax
	cmovaeq	%rsi, %rax
	leaq	8(%rsp), %rdi
	movq	%rax, %rsi
	movq	%rbx, %rdx
	callq	*posix_memalign@GOTPCREL(%rip)
	testl	%eax, %eax
	je	.LBB5_7
.LBB5_8:
	xorl	%r14d, %r14d
	jmp	.LBB5_9
.LBB5_7:
	movq	8(%rsp), %r14
	testq	%r14, %r14
	je	.LBB5_8
.LBB5_2:
	data16
	leaq	_RNvNCNKNvCskyhP8xI3kBj_12q25_bitplane6ALLOCS0s_023___RUST_STD_INTERNAL_VAL@TLSGD(%rip), %rdi
	data16
	data16
	rex64
	callq	__tls_get_addr@PLT
	incq	(%rax)
	data16
	leaq	_RNvNCNKNvCskyhP8xI3kBj_12q25_bitplane4LIVE0s_023___RUST_STD_INTERNAL_VAL@TLSGD(%rip), %rdi
	data16
	data16
	rex64
	callq	__tls_get_addr@PLT
	movq	(%rax), %r15
	addq	%rbx, %r15
	movq	%r15, (%rax)
	data16
	leaq	_RNvNCNKNvCskyhP8xI3kBj_12q25_bitplane4PEAK0s_023___RUST_STD_INTERNAL_VAL@TLSGD(%rip), %rdi
	data16
	data16
	rex64
	callq	__tls_get_addr@PLT
	cmpq	(%rax), %r15
	jle	.LBB5_4
	movq	%r15, (%rax)
.LBB5_4:
	movq	%r14, %rdi
	xorl	%esi, %esi
	movq	%rbx, %rdx
	callq	*memset@GOTPCREL(%rip)
.LBB5_9:
	movq	%r14, %rax
	addq	$16, %rsp
	.cfi_def_cfa_offset 32
	popq	%rbx
	.cfi_def_cfa_offset 24
	popq	%r14
	.cfi_def_cfa_offset 16
	popq	%r15
	.cfi_def_cfa_offset 8
	retq
.Lfunc_end5:
	.size	_RNvCs5fGHjzWXRav_7___rustc19___rust_alloc_zeroed, .Lfunc_end5-_RNvCs5fGHjzWXRav_7___rustc19___rust_alloc_zeroed
	.cfi_endproc

	.section	.text._RNvCskyhP8xI3kBj_12q25_bitplane4scan,"ax",@progbits
	.globl	_RNvCskyhP8xI3kBj_12q25_bitplane4scan
	.prefalign	4, .Lfunc_end6, nop
	.type	_RNvCskyhP8xI3kBj_12q25_bitplane4scan,@function
_RNvCskyhP8xI3kBj_12q25_bitplane4scan:
	.cfi_startproc
	pushq	%rbp
	.cfi_def_cfa_offset 16
	pushq	%r15
	.cfi_def_cfa_offset 24
	pushq	%r14
	.cfi_def_cfa_offset 32
	pushq	%r13
	.cfi_def_cfa_offset 40
	pushq	%r12
	.cfi_def_cfa_offset 48
	pushq	%rbx
	.cfi_def_cfa_offset 56
	subq	$104, %rsp
	.cfi_def_cfa_offset 160
	.cfi_offset %rbx, -56
	.cfi_offset %r12, -48
	.cfi_offset %r13, -40
	.cfi_offset %r14, -32
	.cfi_offset %r15, -24
	.cfi_offset %rbp, -16
	movl	$42401, %eax
	cmpq	$24, %rdx
	jb	.LBB6_11
	movl	(%rsi), %r8d
	movl	$42402, %eax
	movq	%r8, 88(%rsp)
	cmpq	$2097152, %r8
	ja	.LBB6_11
	movl	$42403, %eax
	cmpl	$64, 4(%rsi)
	jne	.LBB6_11
	movl	$42404, %eax
	cmpl	$0, 8(%rsi)
	jne	.LBB6_11
	movl	$42405, %eax
	cmpl	$0, 12(%rsi)
	jne	.LBB6_11
	movq	88(%rsp), %rax
	leaq	(%rax,%rax), %r10
	leal	126(%r10), %r8d
	andl	$16777088, %r8d
	addq	$-24, %rdx
	movl	$42406, %eax
	subq	%r8, %rdx
	jb	.LBB6_11
	cmpq	%r10, %r8
	jb	.LBB6_34
	vmovsd	16(%rsi), %xmm0
	je	.LBB6_12
	xorl	%r9d, %r9d
	movq	%r10, %rax
.LBB6_9:
	orw	24(%rsi,%rax), %r9w
	addq	$2, %rax
	cmpq	%rax, %r8
	jne	.LBB6_9
	movl	$42407, %eax
	testw	%r9w, %r9w
	je	.LBB6_12
.LBB6_11:
	movl	%eax, 4(%rdi)
	movl	$1, %eax
.LBB6_17:
	movl	%eax, (%rdi)
	movq	%rdi, %rax
	addq	$104, %rsp
	.cfi_def_cfa_offset 56
	popq	%rbx
	.cfi_def_cfa_offset 48
	popq	%r12
	.cfi_def_cfa_offset 40
	popq	%r13
	.cfi_def_cfa_offset 32
	popq	%r14
	.cfi_def_cfa_offset 24
	popq	%r15
	.cfi_def_cfa_offset 16
	popq	%rbp
	.cfi_def_cfa_offset 8
	retq
.LBB6_12:
	.cfi_def_cfa_offset 160
	cmpl	$32, 88(%rsp)
	movq	%rdx, 96(%rsp)
	jae	.LBB6_13
	cmpq	$0, 88(%rsp)
	je	.LBB6_19
	movl	%r8d, %eax
	shrl	%eax
	movq	88(%rsp), %rcx
	leaq	-1(%rcx), %r9
	cmpq	%r9, %rax
	jbe	.LBB6_33
	movw	$-1, %ax
	movl	%eax, 32(%rsp)
	movq	$0, 48(%rsp)
	xorl	%ebx, %ebx
	xorl	%r15d, %r15d
	xorl	%r12d, %r12d
	xorl	%edx, %edx
	movl	$0, 36(%rsp)
	xorl	%r8d, %r8d
	xorl	%r10d, %r10d
	xorl	%r14d, %r14d
	xorl	%ebp, %ebp
	movl	$0, 24(%rsp)
	movl	$0, 20(%rsp)
	movl	$0, 16(%rsp)
	movq	$0, 40(%rsp)
	movl	$0, 12(%rsp)
	movl	$0, 8(%rsp)
	movq	$0, 64(%rsp)
	movq	$0, 56(%rsp)
	movl	$0, 28(%rsp)
	xorl	%r13d, %r13d
.LBB6_22:
	movl	%r8d, 80(%rsp)
	movzbl	24(%rsi,%r13,2), %r8d
	movzbl	25(%rsi,%r13,2), %eax
	movl	%eax, %r9d
	shll	$8, %r9d
	orq	%r8, %r9
	andl	%r9d, 32(%rsp)
	orl	%r9d, 28(%rsp)
	movq	56(%rsp), %r11
	xorl	%r9d, %r11d
	movq	%r11, 56(%rsp)
	addq	%r9, 64(%rsp)
	movl	%r8d, %r9d
	andl	$1, %r9d
	addl	%r9d, 8(%rsp)
	movl	%ebp, %ecx
	movq	48(%rsp), %r11
	movq	88(%rsp), %r9
	btl	$1, %r8d
	adcl	$0, 12(%rsp)
	btl	$2, %r8d
	movq	40(%rsp), %rbp
	adcl	$0, %ebp
	movq	%rbp, 40(%rsp)
	btl	$3, %r8d
	adcl	$0, 16(%rsp)
	btl	$4, %r8d
	adcl	$0, 20(%rsp)
	btl	$5, %r8d
	adcl	$0, 24(%rsp)
	btl	$6, %r8d
	adcl	$0, %ecx
	movl	%ecx, %ebp
	shrl	$7, %r8d
	addl	%r8d, %r14d
	movl	%eax, %r8d
	andl	$1, %r8d
	addl	%r8d, %r10d
	movl	80(%rsp), %r8d
	btl	$1, %eax
	adcl	$0, %r8d
	btl	$2, %eax
	adcl	$0, 36(%rsp)
	btl	$3, %eax
	adcl	$0, %edx
	btl	$4, %eax
	adcl	$0, %r12d
	btl	$5, %eax
	adcl	$0, %r15d
	btl	$6, %eax
	adcl	$0, %ebx
	shrl	$7, %eax
	addl	%eax, %r11d
	movq	%r11, 48(%rsp)
	incq	%r13
	cmpq	%r13, %r9
	jne	.LBB6_22
	jmp	.LBB6_16
.LBB6_13:
	addq	$24, %rsi
	testb	$1, %sil
	movq	%r10, 80(%rsp)
	jne	.LBB6_14
	movzbl	_RNvNvCskyhP8xI3kBj_12q25_bitplane7feature6CACHED.0(%rip), %eax
	decb	%al
	cmpb	$3, %al
	jae	.LBB6_24
	cmpb	$1, %al
	je	.LBB6_31
	movzbl	%al, %eax
	cmpl	$2, %eax
	je	.LBB6_27
	movq	$0, 56(%rsp)
	movw	$-1, %ax
	movl	%eax, 32(%rsp)
	xorl	%r13d, %r13d
	movl	$0, 28(%rsp)
	movq	$0, 64(%rsp)
	movq	$0, 48(%rsp)
	xorl	%ebx, %ebx
	xorl	%r15d, %r15d
	xorl	%r12d, %r12d
	xorl	%edx, %edx
	movl	$0, 36(%rsp)
	xorl	%r8d, %r8d
	xorl	%r10d, %r10d
	xorl	%r14d, %r14d
	xorl	%ebp, %ebp
	movl	$0, 24(%rsp)
	movl	$0, 20(%rsp)
	movl	$0, 16(%rsp)
	movq	$0, 40(%rsp)
	movl	$0, 12(%rsp)
	movl	$0, 8(%rsp)
.LBB6_30:
	movl	%ebp, 76(%rsp)
	movzwl	(%rsi,%r13), %eax
	movl	%r8d, %r9d
	movl	%eax, %r8d
	andl	$1, %r8d
	addl	%r8d, 8(%rsp)
	movl	%r9d, %r8d
	movl	%r10d, %ecx
	andl	%eax, 32(%rsp)
	orl	%eax, 28(%rsp)
	movq	56(%rsp), %r10
	xorl	%eax, %r10d
	movq	%r10, 56(%rsp)
	movl	76(%rsp), %ebp
	addq	%rax, 64(%rsp)
	btl	$1, %eax
	adcl	$0, 12(%rsp)
	btl	$2, %eax
	movq	40(%rsp), %r11
	adcl	$0, %r11d
	movq	%r11, 40(%rsp)
	btl	$3, %eax
	adcl	$0, 16(%rsp)
	btl	$4, %eax
	adcl	$0, 20(%rsp)
	btl	$5, %eax
	adcl	$0, 24(%rsp)
	btl	$6, %eax
	adcl	$0, %ebp
	btl	$7, %eax
	adcl	$0, %r14d
	btl	$8, %eax
	adcl	$0, %ecx
	movl	%ecx, %r10d
	btl	$9, %eax
	adcl	$0, %r8d
	btl	$10, %eax
	adcl	$0, 36(%rsp)
	btl	$11, %eax
	adcl	$0, %edx
	btl	$12, %eax
	adcl	$0, %r12d
	btl	$13, %eax
	adcl	$0, %r15d
	btl	$14, %eax
	adcl	$0, %ebx
	shrl	$15, %eax
	movq	48(%rsp), %r11
	addl	%eax, %r11d
	movq	%r11, 48(%rsp)
	addq	$2, %r13
	cmpq	%r13, 80(%rsp)
	jne	.LBB6_30
	jmp	.LBB6_16
.LBB6_14:
	movw	$-1, %ax
	movl	%eax, 32(%rsp)
	movq	$0, 48(%rsp)
	xorl	%r13d, %r13d
	xorl	%ebx, %ebx
	xorl	%r15d, %r15d
	xorl	%r12d, %r12d
	movl	$0, 12(%rsp)
	movl	$0, 8(%rsp)
	movq	$0, 64(%rsp)
	movq	$0, 56(%rsp)
	movl	$0, 28(%rsp)
	xorl	%edx, %edx
	movl	$0, 36(%rsp)
	xorl	%r8d, %r8d
	xorl	%r10d, %r10d
	xorl	%r14d, %r14d
	xorl	%ebp, %ebp
	movl	$0, 24(%rsp)
	movl	$0, 20(%rsp)
	movl	$0, 16(%rsp)
	movq	$0, 40(%rsp)
.LBB6_15:
	movzwl	(%rsi,%r13), %eax
	movl	%r8d, %r9d
	movl	%eax, %r8d
	andl	$1, %r8d
	addl	%r8d, 8(%rsp)
	movl	%r9d, %r8d
	movl	%r10d, %ecx
	andl	%eax, 32(%rsp)
	orl	%eax, 28(%rsp)
	movq	56(%rsp), %r10
	xorl	%eax, %r10d
	movq	%r10, 56(%rsp)
	addq	%rax, 64(%rsp)
	btl	$1, %eax
	adcl	$0, 12(%rsp)
	btl	$2, %eax
	movq	40(%rsp), %r11
	adcl	$0, %r11d
	movq	%r11, 40(%rsp)
	btl	$3, %eax
	adcl	$0, 16(%rsp)
	btl	$4, %eax
	adcl	$0, 20(%rsp)
	btl	$5, %eax
	adcl	$0, 24(%rsp)
	btl	$6, %eax
	adcl	$0, %ebp
	btl	$7, %eax
	adcl	$0, %r14d
	btl	$8, %eax
	adcl	$0, %ecx
	movl	%ecx, %r10d
	btl	$9, %eax
	adcl	$0, %r8d
	btl	$10, %eax
	adcl	$0, 36(%rsp)
	btl	$11, %eax
	adcl	$0, %edx
	btl	$12, %eax
	adcl	$0, %r12d
	btl	$13, %eax
	adcl	$0, %r15d
	btl	$14, %eax
	adcl	$0, %ebx
	shrl	$15, %eax
	movq	48(%rsp), %r11
	addl	%eax, %r11d
	movq	%r11, 48(%rsp)
	addq	$2, %r13
	cmpq	%r13, 80(%rsp)
	jne	.LBB6_15
	jmp	.LBB6_16
.LBB6_19:
	movw	$-1, %ax
	movl	%eax, 32(%rsp)
	movq	$0, 40(%rsp)
	movl	$0, 16(%rsp)
	movl	$0, 20(%rsp)
	movl	$0, 24(%rsp)
	xorl	%ebp, %ebp
	xorl	%r14d, %r14d
	xorl	%r10d, %r10d
	xorl	%r8d, %r8d
	movl	$0, 36(%rsp)
	xorl	%edx, %edx
	xorl	%r12d, %r12d
	xorl	%r15d, %r15d
	xorl	%ebx, %ebx
	movl	$0, 12(%rsp)
	movq	$0, 56(%rsp)
	movl	$0, 28(%rsp)
	movq	$0, 64(%rsp)
	movq	$0, 48(%rsp)
	movl	$0, 8(%rsp)
	jmp	.LBB6_16
.LBB6_24:
	movb	$3, _RNvNvCskyhP8xI3kBj_12q25_bitplane7feature6CACHED.0(%rip)
.LBB6_27:
	movq	$0, 56(%rsp)
	movw	$-1, %ax
	movl	%eax, 32(%rsp)
	xorl	%r13d, %r13d
	movl	$0, 28(%rsp)
	movq	$0, 64(%rsp)
	movq	$0, 48(%rsp)
	xorl	%ebx, %ebx
	xorl	%r15d, %r15d
	xorl	%r12d, %r12d
	xorl	%edx, %edx
	movl	$0, 36(%rsp)
	xorl	%r8d, %r8d
	xorl	%r10d, %r10d
	xorl	%r14d, %r14d
	xorl	%ebp, %ebp
	movl	$0, 24(%rsp)
	movl	$0, 20(%rsp)
	movl	$0, 16(%rsp)
	movq	$0, 40(%rsp)
	movl	$0, 12(%rsp)
	movl	$0, 8(%rsp)
.LBB6_28:
	movl	%ebp, 76(%rsp)
	movzwl	(%rsi,%r13), %eax
	movl	%r8d, %r9d
	movl	%eax, %r8d
	andl	$1, %r8d
	addl	%r8d, 8(%rsp)
	movl	%r9d, %r8d
	movl	%r10d, %ecx
	andl	%eax, 32(%rsp)
	orl	%eax, 28(%rsp)
	movq	56(%rsp), %r10
	xorl	%eax, %r10d
	movq	%r10, 56(%rsp)
	movl	76(%rsp), %ebp
	addq	%rax, 64(%rsp)
	btl	$1, %eax
	adcl	$0, 12(%rsp)
	btl	$2, %eax
	movq	40(%rsp), %r11
	adcl	$0, %r11d
	movq	%r11, 40(%rsp)
	btl	$3, %eax
	adcl	$0, 16(%rsp)
	btl	$4, %eax
	adcl	$0, 20(%rsp)
	btl	$5, %eax
	adcl	$0, 24(%rsp)
	btl	$6, %eax
	adcl	$0, %ebp
	btl	$7, %eax
	adcl	$0, %r14d
	btl	$8, %eax
	adcl	$0, %ecx
	movl	%ecx, %r10d
	btl	$9, %eax
	adcl	$0, %r8d
	btl	$10, %eax
	adcl	$0, 36(%rsp)
	btl	$11, %eax
	adcl	$0, %edx
	btl	$12, %eax
	adcl	$0, %r12d
	btl	$13, %eax
	adcl	$0, %r15d
	btl	$14, %eax
	adcl	$0, %ebx
	shrl	$15, %eax
	movq	48(%rsp), %r11
	addl	%eax, %r11d
	movq	%r11, 48(%rsp)
	addq	$2, %r13
	cmpq	%r13, 80(%rsp)
	jne	.LBB6_28
.LBB6_16:
	vcvtusi2sdq	64(%rsp), %xmm15, %xmm1
	movl	8(%rsp), %eax
	movl	%eax, 8(%rdi)
	movl	12(%rsp), %eax
	movl	%eax, 12(%rdi)
	movq	40(%rsp), %rax
	movl	%eax, 16(%rdi)
	movl	16(%rsp), %eax
	movl	%eax, 20(%rdi)
	movl	20(%rsp), %eax
	movl	%eax, 24(%rdi)
	movl	24(%rsp), %eax
	movl	%eax, 28(%rdi)
	movl	%ebp, 32(%rdi)
	movl	%r14d, 36(%rdi)
	movl	%r10d, 40(%rdi)
	movl	%r8d, 44(%rdi)
	movl	36(%rsp), %eax
	movl	%eax, 48(%rdi)
	movl	%edx, 52(%rdi)
	movl	%r12d, 56(%rdi)
	movl	%r15d, 60(%rdi)
	movl	%ebx, 64(%rdi)
	movq	48(%rsp), %rax
	movl	%eax, 68(%rdi)
	xorl	%eax, %eax
	movq	88(%rsp), %rcx
	testq	%rcx, %rcx
	movq	%rcx, 72(%rdi)
	movl	32(%rsp), %edx
	cmovel	%eax, %edx
	vmulsd	%xmm1, %xmm0, %xmm0
	vmovsd	%xmm0, 80(%rdi)
	movq	96(%rsp), %rcx
	movq	%rcx, 88(%rdi)
	movw	%dx, 96(%rdi)
	movl	28(%rsp), %ecx
	cmovel	%eax, %ecx
	movw	%cx, 98(%rdi)
	movq	56(%rsp), %rcx
	cmovel	%eax, %ecx
	movw	%cx, 100(%rdi)
	jmp	.LBB6_17
.LBB6_31:
	movq	$0, 56(%rsp)
	movw	$-1, %ax
	movl	%eax, 32(%rsp)
	xorl	%r13d, %r13d
	movl	$0, 28(%rsp)
	movq	$0, 64(%rsp)
	movq	$0, 48(%rsp)
	xorl	%ebx, %ebx
	xorl	%r15d, %r15d
	xorl	%r12d, %r12d
	xorl	%edx, %edx
	movl	$0, 36(%rsp)
	xorl	%r8d, %r8d
	xorl	%r10d, %r10d
	xorl	%r14d, %r14d
	xorl	%ebp, %ebp
	movl	$0, 24(%rsp)
	movl	$0, 20(%rsp)
	movl	$0, 16(%rsp)
	movq	$0, 40(%rsp)
	movl	$0, 12(%rsp)
	movl	$0, 8(%rsp)
.LBB6_32:
	movl	%ebp, 76(%rsp)
	movzwl	(%rsi,%r13), %eax
	movl	%r8d, %r9d
	movl	%eax, %r8d
	andl	$1, %r8d
	addl	%r8d, 8(%rsp)
	movl	%r9d, %r8d
	movl	%r10d, %ecx
	andl	%eax, 32(%rsp)
	orl	%eax, 28(%rsp)
	movq	56(%rsp), %r10
	xorl	%eax, %r10d
	movq	%r10, 56(%rsp)
	movl	76(%rsp), %ebp
	addq	%rax, 64(%rsp)
	btl	$1, %eax
	adcl	$0, 12(%rsp)
	btl	$2, %eax
	movq	40(%rsp), %r11
	adcl	$0, %r11d
	movq	%r11, 40(%rsp)
	btl	$3, %eax
	adcl	$0, 16(%rsp)
	btl	$4, %eax
	adcl	$0, 20(%rsp)
	btl	$5, %eax
	adcl	$0, 24(%rsp)
	btl	$6, %eax
	adcl	$0, %ebp
	btl	$7, %eax
	adcl	$0, %r14d
	btl	$8, %eax
	adcl	$0, %ecx
	movl	%ecx, %r10d
	btl	$9, %eax
	adcl	$0, %r8d
	btl	$10, %eax
	adcl	$0, 36(%rsp)
	btl	$11, %eax
	adcl	$0, %edx
	btl	$12, %eax
	adcl	$0, %r12d
	btl	$13, %eax
	adcl	$0, %r15d
	btl	$14, %eax
	adcl	$0, %ebx
	shrl	$15, %eax
	movq	48(%rsp), %r11
	addl	%eax, %r11d
	movq	%r11, 48(%rsp)
	addq	$2, %r13
	cmpq	%r13, 80(%rsp)
	jne	.LBB6_32
	jmp	.LBB6_16
.LBB6_34:
	leaq	.Lanon.018525ea3beeec2ca03800942432850e.1(%rip), %rcx
	movq	%r10, %rdi
	movq	%r8, %rsi
	movq	%r8, %rdx
	callq	*_RNvNtNtCskADBYZwJmSU_4core5slice5index16slice_index_fail@GOTPCREL(%rip)
.LBB6_33:
	leaq	.Lanon.018525ea3beeec2ca03800942432850e.10(%rip), %rdx
	movq	%r8, %rdi
	movq	%r8, %rsi
	callq	*_RNvNtCskADBYZwJmSU_4core9panicking18panic_bounds_check@GOTPCREL(%rip)
.Lfunc_end6:
	.size	_RNvCskyhP8xI3kBj_12q25_bitplane4scan, .Lfunc_end6-_RNvCskyhP8xI3kBj_12q25_bitplane4scan
	.cfi_endproc

	.section	.rodata.cst8,"aM",@progbits,8
	.p2align	3, 0x0
.LCPI7_0:
	.quad	0x7fffffffffffffff
	.section	.text._RNvCskyhP8xI3kBj_12q25_bitplane8baseline,"ax",@progbits
	.globl	_RNvCskyhP8xI3kBj_12q25_bitplane8baseline
	.prefalign	4, .Lfunc_end7, nop
	.type	_RNvCskyhP8xI3kBj_12q25_bitplane8baseline,@function
_RNvCskyhP8xI3kBj_12q25_bitplane8baseline:
.Lfunc_begin0:
	.cfi_startproc
	.cfi_personality 155, DW.ref.rust_eh_personality
	.cfi_lsda 27, .Lexception0
	pushq	%rbp
	.cfi_def_cfa_offset 16
	pushq	%r15
	.cfi_def_cfa_offset 24
	pushq	%r14
	.cfi_def_cfa_offset 32
	pushq	%r13
	.cfi_def_cfa_offset 40
	pushq	%r12
	.cfi_def_cfa_offset 48
	pushq	%rbx
	.cfi_def_cfa_offset 56
	subq	$296, %rsp
	.cfi_def_cfa_offset 352
	.cfi_offset %rbx, -56
	.cfi_offset %r12, -48
	.cfi_offset %r13, -40
	.cfi_offset %r14, -32
	.cfi_offset %r15, -24
	.cfi_offset %rbp, -16
	movl	$42401, %eax
	cmpq	$24, %rdx
	jb	.LBB7_11
	movq	%rdx, %r15
	movq	%rsi, %rbx
	movl	(%rsi), %edx
	movl	$42402, %eax
	cmpq	$2097152, %rdx
	ja	.LBB7_11
	movl	$42403, %eax
	cmpl	$64, 4(%rbx)
	jne	.LBB7_11
	movl	$42404, %eax
	cmpl	$0, 8(%rbx)
	jne	.LBB7_11
	movl	$42405, %eax
	cmpl	$0, 12(%rbx)
	jne	.LBB7_11
	leaq	(%rdx,%rdx), %r12
	leal	126(%r12), %ebp
	andl	$16777088, %ebp
	addq	$-24, %r15
	movl	$42406, %eax
	subq	%rbp, %r15
	jb	.LBB7_11
	cmpq	%r12, %rbp
	jb	.LBB7_189
	vmovsd	16(%rbx), %xmm0
	vmovsd	%xmm0, 280(%rsp)
	je	.LBB7_13
	xorl	%ecx, %ecx
	movq	%r12, %rax
.LBB7_9:
	orw	24(%rbx,%rax), %cx
	addq	$2, %rax
	cmpq	%rax, %rbp
	jne	.LBB7_9
	movl	$42407, %eax
	testw	%cx, %cx
	je	.LBB7_13
.LBB7_11:
	movl	%eax, 4(%rdi)
	movl	$1, (%rdi)
.LBB7_12:
	movq	%rdi, %rax
	addq	$296, %rsp
	.cfi_def_cfa_offset 56
	popq	%rbx
	.cfi_def_cfa_offset 48
	popq	%r12
	.cfi_def_cfa_offset 40
	popq	%r13
	.cfi_def_cfa_offset 32
	popq	%r14
	.cfi_def_cfa_offset 24
	popq	%r15
	.cfi_def_cfa_offset 16
	popq	%rbp
	.cfi_def_cfa_offset 8
	retq
.LBB7_13:
	.cfi_def_cfa_offset 352
	testq	%rdx, %rdx
	movq	%rdx, 104(%rsp)
	movq	%rdi, 272(%rsp)
	movq	%r15, 264(%rsp)
	movq	%r12, 80(%rsp)
	je	.LBB7_25
	callq	*_RNvCs5fGHjzWXRav_7___rustc35___rust_no_alloc_shim_is_unstable_v2@GOTPCREL(%rip)
	movq	%r12, %rdi
	callq	*malloc@GOTPCREL(%rip)
	testq	%rax, %rax
	je	.LBB7_237
	movq	%rax, %r13
	data16
	leaq	_RNvNCNKNvCskyhP8xI3kBj_12q25_bitplane6ALLOCS0s_023___RUST_STD_INTERNAL_VAL@TLSGD(%rip), %rdi
	data16
	data16
	rex64
	callq	__tls_get_addr@PLT
	incq	(%rax)
	data16
	leaq	_RNvNCNKNvCskyhP8xI3kBj_12q25_bitplane4LIVE0s_023___RUST_STD_INTERNAL_VAL@TLSGD(%rip), %rdi
	data16
	data16
	rex64
	callq	__tls_get_addr@PLT
	movq	(%rax), %r14
	addq	%r12, %r14
	movq	%r14, (%rax)
	data16
	leaq	_RNvNCNKNvCskyhP8xI3kBj_12q25_bitplane4PEAK0s_023___RUST_STD_INTERNAL_VAL@TLSGD(%rip), %rdi
	data16
	data16
	rex64
	callq	__tls_get_addr@PLT
	cmpq	(%rax), %r14
	jle	.LBB7_17
	movq	%r14, (%rax)
.LBB7_17:
	movq	80(%rsp), %rax
	movq	%rax, 136(%rsp)
	movq	%r13, 144(%rsp)
	movq	$0, 152(%rsp)
	xorl	%r14d, %r14d
	leaq	.Lanon.018525ea3beeec2ca03800942432850e.8(%rip), %rax
	movq	%rax, 16(%rsp)
	movq	_RNvMs4_NtCsgFX3jaOk65H_5alloc7raw_vecINtB5_6RawVechE8grow_oneB7_@GOTPCREL(%rip), %r15
	jmp	.LBB7_19
.LBB7_18:
	movq	144(%rsp), %rax
	movb	%r12b, 1(%rax,%r14)
	addq	$2, %r14
	incq	%r13
	movq	%r13, 152(%rsp)
	cmpq	%r14, 80(%rsp)
	movq	%r13, %r14
	je	.LBB7_26
.LBB7_19:
	cmpq	%r14, %rbp
	je	.LBB7_194
	movzbl	24(%rbx,%r14), %r12d
	cmpq	136(%rsp), %r14
	jne	.LBB7_22
.Ltmp0:
	leaq	136(%rsp), %rdi
	callq	*%r15
.Ltmp1:
.LBB7_22:
	movq	144(%rsp), %rax
	movb	%r12b, (%rax,%r14)
	leaq	1(%r14), %r13
	movq	%r13, 152(%rsp)
	cmpq	%r14, %rbp
	je	.LBB7_195
	movzbl	25(%rbx,%r14), %r12d
	cmpq	136(%rsp), %r13
	jne	.LBB7_18
.Ltmp2:
	leaq	136(%rsp), %rdi
	callq	*%r15
.Ltmp3:
	jmp	.LBB7_18
.LBB7_25:
	movq	%r12, 136(%rsp)
	movq	$1, 144(%rsp)
	movq	$0, 152(%rsp)
.LBB7_26:
	callq	*_RNvCs5fGHjzWXRav_7___rustc35___rust_no_alloc_shim_is_unstable_v2@GOTPCREL(%rip)
	movl	$384, %ebx
	movl	$384, %edi
	callq	*malloc@GOTPCREL(%rip)
	testq	%rax, %rax
	je	.LBB7_235
	movq	%rax, %r13
	data16
	leaq	_RNvNCNKNvCskyhP8xI3kBj_12q25_bitplane6ALLOCS0s_023___RUST_STD_INTERNAL_VAL@TLSGD(%rip), %rdi
	data16
	data16
	rex64
	callq	__tls_get_addr@PLT
	movq	%rax, 96(%rsp)
	incq	(%rax)
	data16
	leaq	_RNvNCNKNvCskyhP8xI3kBj_12q25_bitplane4LIVE0s_023___RUST_STD_INTERNAL_VAL@TLSGD(%rip), %rdi
	data16
	data16
	rex64
	callq	__tls_get_addr@PLT
	addq	(%rax), %rbx
	movq	%rax, 24(%rsp)
	movq	%rbx, (%rax)
	data16
	leaq	_RNvNCNKNvCskyhP8xI3kBj_12q25_bitplane4PEAK0s_023___RUST_STD_INTERNAL_VAL@TLSGD(%rip), %rdi
	data16
	data16
	rex64
	callq	__tls_get_addr@PLT
	movq	%rax, 16(%rsp)
	cmpq	(%rax), %rbx
	jle	.LBB7_29
	movq	16(%rsp), %rax
	movq	%rbx, (%rax)
.LBB7_29:
	movq	$16, 40(%rsp)
	movq	%r13, 48(%rsp)
	movq	$0, 56(%rsp)
	movl	$16, %ebx
	xorl	%r15d, %r15d
	leaq	40(%rsp), %rbp
	movq	_RNvMs4_NtCsgFX3jaOk65H_5alloc7raw_vecINtB5_6RawVecINtNtB7_3vec3VechEE8grow_oneCs8ZKwes1zzDd_3std@GOTPCREL(%rip), %r14
	movq	104(%rsp), %r12
	jmp	.LBB7_31
.LBB7_37:
.Ltmp7:
	movq	%rbp, %rdi
	callq	*%r14
.Ltmp8:
.LBB7_30:
	movq	48(%rsp), %rax
	leaq	(%r15,%r15,2), %rcx
	movq	104(%rsp), %r12
	movq	%r12, (%rax,%rcx,8)
	movq	%r13, 8(%rax,%rcx,8)
	movq	$0, 16(%rax,%rcx,8)
	incq	%r15
	movq	%r15, 56(%rsp)
	decl	%ebx
	je	.LBB7_38
.LBB7_31:
	testl	%r12d, %r12d
	je	.LBB7_36
	callq	*_RNvCs5fGHjzWXRav_7___rustc35___rust_no_alloc_shim_is_unstable_v2@GOTPCREL(%rip)
	movq	%r12, %rdi
	callq	*malloc@GOTPCREL(%rip)
	testq	%rax, %rax
	je	.LBB7_192
	movq	%rax, %r13
	movq	96(%rsp), %rax
	incq	(%rax)
	movq	24(%rsp), %rcx
	movq	(%rcx), %rax
	addq	%r12, %rax
	movq	%rax, (%rcx)
	movq	16(%rsp), %rcx
	cmpq	(%rcx), %rax
	jle	.LBB7_35
	movq	16(%rsp), %rcx
	movq	%rax, (%rcx)
.LBB7_35:
	movq	56(%rsp), %r15
	cmpq	40(%rsp), %r15
	jne	.LBB7_30
	jmp	.LBB7_37
.LBB7_36:
	movl	$1, %r13d
	cmpq	40(%rsp), %r15
	jne	.LBB7_30
	jmp	.LBB7_37
.LBB7_38:
	testl	%r12d, %r12d
	je	.LBB7_135
	leaq	(%r12,%r12), %rax
	movq	%rax, 128(%rsp)
	leaq	.Lanon.018525ea3beeec2ca03800942432850e.6(%rip), %rax
	movq	%rax, 32(%rsp)
	xorl	%ebx, %ebx
	jmp	.LBB7_41
.LBB7_40:
	shrb	$7, %bpl
	movq	368(%r14), %rax
	movb	%bpl, (%rax,%r15)
	incq	%r15
	movq	%r15, 376(%r14)
	addq	$2, %rbx
	cmpq	%rbx, 128(%rsp)
	movq	104(%rsp), %r14
	je	.LBB7_91
.LBB7_41:
	movq	152(%rsp), %rsi
	cmpq	%rsi, %rbx
	jae	.LBB7_208
	leaq	1(%rbx), %rdi
	cmpq	%rsi, %rdi
	jae	.LBB7_207
	cmpq	$0, 56(%rsp)
	je	.LBB7_197
	movq	144(%rsp), %rax
	movzbl	(%rbx,%rax), %r15d
	movzbl	1(%rax,%rbx), %ebp
	movq	48(%rsp), %r13
	movq	16(%r13), %r14
	cmpq	(%r13), %r14
	jne	.LBB7_46
.Ltmp10:
	movq	%r13, %rdi
	callq	*_RNvMs4_NtCsgFX3jaOk65H_5alloc7raw_vecINtB5_6RawVechE8grow_oneB7_@GOTPCREL(%rip)
.Ltmp11:
.LBB7_46:
	movl	%r15d, %eax
	andb	$1, %al
	movq	8(%r13), %rcx
	movb	%al, (%rcx,%r14)
	incq	%r14
	movq	%r14, 16(%r13)
	movq	56(%rsp), %rsi
	cmpq	$9, %rsi
	jb	.LBB7_206
	movq	48(%rsp), %r14
	movq	208(%r14), %r12
	cmpq	192(%r14), %r12
	jne	.LBB7_49
.Ltmp12:
	leaq	192(%r14), %rdi
	callq	*_RNvMs4_NtCsgFX3jaOk65H_5alloc7raw_vecINtB5_6RawVechE8grow_oneB7_@GOTPCREL(%rip)
.Ltmp13:
.LBB7_49:
	movl	%ebp, %eax
	andb	$1, %al
	movq	200(%r14), %rcx
	movb	%al, (%rcx,%r12)
	incq	%r12
	movq	%r12, 208(%r14)
	movq	56(%rsp), %rsi
	cmpq	$2, %rsi
	jb	.LBB7_205
	movq	48(%rsp), %r14
	movq	40(%r14), %r12
	cmpq	24(%r14), %r12
	jne	.LBB7_52
.Ltmp14:
	leaq	24(%r14), %rdi
	callq	*_RNvMs4_NtCsgFX3jaOk65H_5alloc7raw_vecINtB5_6RawVechE8grow_oneB7_@GOTPCREL(%rip)
.Ltmp15:
.LBB7_52:
	movl	%r15d, %eax
	shrb	%al
	andb	$1, %al
	movq	32(%r14), %rcx
	movb	%al, (%rcx,%r12)
	incq	%r12
	movq	%r12, 40(%r14)
	movq	56(%rsp), %rsi
	cmpq	$10, %rsi
	jb	.LBB7_204
	movq	48(%rsp), %r14
	movq	232(%r14), %r12
	cmpq	216(%r14), %r12
	jne	.LBB7_55
.Ltmp16:
	leaq	216(%r14), %rdi
	callq	*_RNvMs4_NtCsgFX3jaOk65H_5alloc7raw_vecINtB5_6RawVechE8grow_oneB7_@GOTPCREL(%rip)
.Ltmp17:
.LBB7_55:
	movl	%ebp, %eax
	shrb	%al
	andb	$1, %al
	movq	224(%r14), %rcx
	movb	%al, (%rcx,%r12)
	incq	%r12
	movq	%r12, 232(%r14)
	movq	56(%rsp), %rsi
	cmpq	$3, %rsi
	jb	.LBB7_203
	movq	48(%rsp), %r14
	movq	64(%r14), %r12
	cmpq	48(%r14), %r12
	jne	.LBB7_58
.Ltmp18:
	leaq	48(%r14), %rdi
	callq	*_RNvMs4_NtCsgFX3jaOk65H_5alloc7raw_vecINtB5_6RawVechE8grow_oneB7_@GOTPCREL(%rip)
.Ltmp19:
.LBB7_58:
	movl	%r15d, %eax
	shrb	$2, %al
	andb	$1, %al
	movq	56(%r14), %rcx
	movb	%al, (%rcx,%r12)
	incq	%r12
	movq	%r12, 64(%r14)
	movq	56(%rsp), %rsi
	cmpq	$11, %rsi
	jb	.LBB7_202
	movq	48(%rsp), %r14
	movq	256(%r14), %r12
	cmpq	240(%r14), %r12
	jne	.LBB7_61
.Ltmp20:
	leaq	240(%r14), %rdi
	callq	*_RNvMs4_NtCsgFX3jaOk65H_5alloc7raw_vecINtB5_6RawVechE8grow_oneB7_@GOTPCREL(%rip)
.Ltmp21:
.LBB7_61:
	movl	%ebp, %eax
	shrb	$2, %al
	andb	$1, %al
	movq	248(%r14), %rcx
	movb	%al, (%rcx,%r12)
	incq	%r12
	movq	%r12, 256(%r14)
	movq	56(%rsp), %rsi
	cmpq	$4, %rsi
	jb	.LBB7_201
	movq	48(%rsp), %r14
	movq	88(%r14), %r12
	cmpq	72(%r14), %r12
	jne	.LBB7_64
.Ltmp22:
	leaq	72(%r14), %rdi
	callq	*_RNvMs4_NtCsgFX3jaOk65H_5alloc7raw_vecINtB5_6RawVechE8grow_oneB7_@GOTPCREL(%rip)
.Ltmp23:
.LBB7_64:
	movl	%r15d, %eax
	shrb	$3, %al
	andb	$1, %al
	movq	80(%r14), %rcx
	movb	%al, (%rcx,%r12)
	incq	%r12
	movq	%r12, 88(%r14)
	movq	56(%rsp), %rsi
	cmpq	$12, %rsi
	jb	.LBB7_200
	movq	48(%rsp), %r14
	movq	280(%r14), %r12
	cmpq	264(%r14), %r12
	jne	.LBB7_67
.Ltmp24:
	leaq	264(%r14), %rdi
	callq	*_RNvMs4_NtCsgFX3jaOk65H_5alloc7raw_vecINtB5_6RawVechE8grow_oneB7_@GOTPCREL(%rip)
.Ltmp25:
.LBB7_67:
	movl	%ebp, %eax
	shrb	$3, %al
	andb	$1, %al
	movq	272(%r14), %rcx
	movb	%al, (%rcx,%r12)
	incq	%r12
	movq	%r12, 280(%r14)
	movq	56(%rsp), %rsi
	cmpq	$5, %rsi
	jb	.LBB7_199
	movq	48(%rsp), %r14
	movq	112(%r14), %r12
	cmpq	96(%r14), %r12
	jne	.LBB7_70
.Ltmp26:
	leaq	96(%r14), %rdi
	callq	*_RNvMs4_NtCsgFX3jaOk65H_5alloc7raw_vecINtB5_6RawVechE8grow_oneB7_@GOTPCREL(%rip)
.Ltmp27:
.LBB7_70:
	movl	%r15d, %eax
	shrb	$4, %al
	andb	$1, %al
	movq	104(%r14), %rcx
	movb	%al, (%rcx,%r12)
	incq	%r12
	movq	%r12, 112(%r14)
	movq	56(%rsp), %rsi
	cmpq	$13, %rsi
	jb	.LBB7_198
	movq	48(%rsp), %r14
	movq	304(%r14), %r12
	cmpq	288(%r14), %r12
	jne	.LBB7_73
.Ltmp28:
	leaq	288(%r14), %rdi
	callq	*_RNvMs4_NtCsgFX3jaOk65H_5alloc7raw_vecINtB5_6RawVechE8grow_oneB7_@GOTPCREL(%rip)
.Ltmp29:
.LBB7_73:
	movl	%ebp, %eax
	shrb	$4, %al
	andb	$1, %al
	movq	296(%r14), %rcx
	movb	%al, (%rcx,%r12)
	incq	%r12
	movq	%r12, 304(%r14)
	movq	56(%rsp), %rsi
	cmpq	$6, %rsi
	jb	.LBB7_217
	movq	48(%rsp), %r14
	movq	136(%r14), %r12
	cmpq	120(%r14), %r12
	jne	.LBB7_76
.Ltmp30:
	leaq	120(%r14), %rdi
	callq	*_RNvMs4_NtCsgFX3jaOk65H_5alloc7raw_vecINtB5_6RawVechE8grow_oneB7_@GOTPCREL(%rip)
.Ltmp31:
.LBB7_76:
	movl	%r15d, %eax
	shrb	$5, %al
	andb	$1, %al
	movq	128(%r14), %rcx
	movb	%al, (%rcx,%r12)
	incq	%r12
	movq	%r12, 136(%r14)
	movq	56(%rsp), %rsi
	cmpq	$14, %rsi
	jb	.LBB7_213
	movq	48(%rsp), %r14
	movq	328(%r14), %r12
	cmpq	312(%r14), %r12
	jne	.LBB7_79
.Ltmp32:
	leaq	312(%r14), %rdi
	callq	*_RNvMs4_NtCsgFX3jaOk65H_5alloc7raw_vecINtB5_6RawVechE8grow_oneB7_@GOTPCREL(%rip)
.Ltmp33:
.LBB7_79:
	movl	%ebp, %eax
	shrb	$5, %al
	andb	$1, %al
	movq	320(%r14), %rcx
	movb	%al, (%rcx,%r12)
	incq	%r12
	movq	%r12, 328(%r14)
	movq	56(%rsp), %rsi
	cmpq	$7, %rsi
	jb	.LBB7_212
	movq	48(%rsp), %r14
	movq	160(%r14), %r12
	cmpq	144(%r14), %r12
	jne	.LBB7_82
.Ltmp34:
	leaq	144(%r14), %rdi
	callq	*_RNvMs4_NtCsgFX3jaOk65H_5alloc7raw_vecINtB5_6RawVechE8grow_oneB7_@GOTPCREL(%rip)
.Ltmp35:
.LBB7_82:
	movl	%r15d, %eax
	shrb	$6, %al
	andb	$1, %al
	movq	152(%r14), %rcx
	movb	%al, (%rcx,%r12)
	incq	%r12
	movq	%r12, 160(%r14)
	movq	56(%rsp), %rsi
	cmpq	$15, %rsi
	jb	.LBB7_211
	movq	48(%rsp), %r14
	movq	352(%r14), %r12
	cmpq	336(%r14), %r12
	jne	.LBB7_85
.Ltmp36:
	leaq	336(%r14), %rdi
	callq	*_RNvMs4_NtCsgFX3jaOk65H_5alloc7raw_vecINtB5_6RawVechE8grow_oneB7_@GOTPCREL(%rip)
.Ltmp37:
.LBB7_85:
	movl	%ebp, %eax
	shrb	$6, %al
	andb	$1, %al
	movq	344(%r14), %rcx
	movb	%al, (%rcx,%r12)
	incq	%r12
	movq	%r12, 352(%r14)
	movq	56(%rsp), %rsi
	cmpq	$8, %rsi
	jb	.LBB7_210
	movq	48(%rsp), %r14
	movq	184(%r14), %r12
	cmpq	168(%r14), %r12
	jne	.LBB7_88
.Ltmp38:
	leaq	168(%r14), %rdi
	callq	*_RNvMs4_NtCsgFX3jaOk65H_5alloc7raw_vecINtB5_6RawVechE8grow_oneB7_@GOTPCREL(%rip)
.Ltmp39:
.LBB7_88:
	shrb	$7, %r15b
	movq	176(%r14), %rax
	movb	%r15b, (%rax,%r12)
	incq	%r12
	movq	%r12, 184(%r14)
	movq	56(%rsp), %rsi
	cmpq	$16, %rsi
	jb	.LBB7_209
	movq	48(%rsp), %r14
	movq	376(%r14), %r15
	cmpq	360(%r14), %r15
	jne	.LBB7_40
.Ltmp40:
	leaq	360(%r14), %rdi
	callq	*_RNvMs4_NtCsgFX3jaOk65H_5alloc7raw_vecINtB5_6RawVechE8grow_oneB7_@GOTPCREL(%rip)
.Ltmp41:
	jmp	.LBB7_40
.LBB7_91:
	callq	*_RNvCs5fGHjzWXRav_7___rustc35___rust_no_alloc_shim_is_unstable_v2@GOTPCREL(%rip)
	movq	80(%rsp), %rbx
	movq	%rbx, %rdi
	callq	*malloc@GOTPCREL(%rip)
	testq	%rax, %rax
	je	.LBB7_238
	movq	96(%rsp), %rcx
	incq	(%rcx)
	movq	24(%rsp), %rcx
	addq	(%rcx), %rbx
	movq	%rbx, (%rcx)
	movq	16(%rsp), %rcx
	cmpq	(%rcx), %rbx
	jle	.LBB7_94
	movq	16(%rsp), %rcx
	movq	%rbx, (%rcx)
.LBB7_94:
	movq	%r14, 208(%rsp)
	movq	%rax, 216(%rsp)
	movq	$0, 224(%rsp)
	leaq	.Lanon.018525ea3beeec2ca03800942432850e.2(%rip), %rcx
	movq	%rcx, 8(%rsp)
	xorl	%r13d, %r13d
	jmp	.LBB7_96
.LBB7_95:
	addl	%ebx, %ebx
	movzwl	68(%rsp), %ecx
	orl	%ebx, %ecx
	shll	$2, %r12d
	movzwl	%cx, %ecx
	orl	%r12d, %ecx
	movl	72(%rsp), %edx
	shll	$3, %edx
	movzwl	%cx, %ecx
	orl	%edx, %ecx
	movl	76(%rsp), %edx
	shll	$4, %edx
	movzwl	%cx, %ecx
	orl	%edx, %ecx
	movl	88(%rsp), %edx
	shll	$5, %edx
	movzwl	%cx, %ecx
	orl	%edx, %ecx
	movl	92(%rsp), %edx
	shll	$6, %edx
	movzwl	%cx, %ecx
	orl	%edx, %ecx
	movl	120(%rsp), %edx
	shll	$7, %edx
	movzwl	%cx, %ecx
	orl	%edx, %ecx
	movl	112(%rsp), %edx
	shll	$8, %edx
	movzwl	%cx, %ecx
	orl	%edx, %ecx
	shll	$9, %r15d
	orl	%ecx, %r15d
	shll	$10, %ebp
	orl	%r15d, %ebp
	shll	$11, %r14d
	orl	%ebp, %r14d
	movl	116(%rsp), %edx
	shll	$12, %edx
	orl	%r14d, %edx
	movl	32(%rsp), %ecx
	shll	$13, %ecx
	orl	%edx, %ecx
	movl	128(%rsp), %edx
	shll	$14, %edx
	orl	%ecx, %edx
	movl	80(%rsp), %ecx
	shll	$15, %ecx
	orl	%edx, %ecx
	movw	%cx, (%rax,%r13,2)
	incq	%r13
	movq	%r13, 224(%rsp)
	movq	104(%rsp), %rcx
	cmpq	%r13, %rcx
	je	.LBB7_131
.LBB7_96:
	movq	56(%rsp), %rdx
	testq	%rdx, %rdx
	je	.LBB7_222
	movq	48(%rsp), %rcx
	movq	16(%rcx), %rsi
	cmpq	%rsi, %r13
	jae	.LBB7_190
	cmpq	$1, %rdx
	je	.LBB7_223
	movq	40(%rcx), %rsi
	cmpq	%rsi, %r13
	jae	.LBB7_190
	cmpq	$2, %rdx
	je	.LBB7_219
	movq	64(%rcx), %rsi
	cmpq	%rsi, %r13
	jae	.LBB7_190
	cmpq	$3, %rdx
	je	.LBB7_220
	movq	88(%rcx), %rsi
	cmpq	%rsi, %r13
	jae	.LBB7_190
	cmpq	$4, %rdx
	je	.LBB7_218
	movq	112(%rcx), %rsi
	cmpq	%rsi, %r13
	jae	.LBB7_190
	cmpq	$5, %rdx
	je	.LBB7_224
	movq	136(%rcx), %rsi
	cmpq	%rsi, %r13
	jae	.LBB7_190
	cmpq	$6, %rdx
	je	.LBB7_225
	movq	160(%rcx), %rsi
	cmpq	%rsi, %r13
	jae	.LBB7_190
	cmpq	$7, %rdx
	je	.LBB7_221
	movq	184(%rcx), %rsi
	cmpq	%rsi, %r13
	jae	.LBB7_190
	cmpq	$8, %rdx
	je	.LBB7_226
	movq	208(%rcx), %rsi
	cmpq	%rsi, %r13
	jae	.LBB7_190
	cmpq	$9, %rdx
	je	.LBB7_227
	movq	232(%rcx), %rsi
	cmpq	%rsi, %r13
	jae	.LBB7_190
	cmpq	$10, %rdx
	je	.LBB7_228
	movq	256(%rcx), %rsi
	cmpq	%rsi, %r13
	jae	.LBB7_190
	cmpq	$11, %rdx
	je	.LBB7_229
	movq	280(%rcx), %rsi
	cmpq	%rsi, %r13
	jae	.LBB7_190
	cmpq	$12, %rdx
	je	.LBB7_230
	movq	304(%rcx), %rsi
	cmpq	%rsi, %r13
	jae	.LBB7_190
	cmpq	$13, %rdx
	je	.LBB7_231
	movq	328(%rcx), %rsi
	cmpq	%rsi, %r13
	jae	.LBB7_190
	cmpq	$14, %rdx
	je	.LBB7_233
	movq	352(%rcx), %rsi
	cmpq	%rsi, %r13
	jae	.LBB7_190
	cmpq	$15, %rdx
	je	.LBB7_232
	movq	376(%rcx), %rsi
	cmpq	%rsi, %r13
	jae	.LBB7_190
	movq	8(%rcx), %rdx
	movzbl	(%rdx,%r13), %edx
	movl	%edx, 68(%rsp)
	movq	32(%rcx), %rdx
	movzbl	(%rdx,%r13), %ebx
	movq	56(%rcx), %rdx
	movzbl	(%rdx,%r13), %r12d
	movq	80(%rcx), %rdx
	movzbl	(%rdx,%r13), %edx
	movl	%edx, 72(%rsp)
	movq	104(%rcx), %rdx
	movzbl	(%rdx,%r13), %edx
	movl	%edx, 76(%rsp)
	movq	128(%rcx), %rdx
	movzbl	(%rdx,%r13), %edx
	movl	%edx, 88(%rsp)
	movq	152(%rcx), %rdx
	movzbl	(%rdx,%r13), %edx
	movl	%edx, 92(%rsp)
	movq	176(%rcx), %rdx
	movzbl	(%rdx,%r13), %edx
	movl	%edx, 120(%rsp)
	movq	200(%rcx), %rdx
	movzbl	(%rdx,%r13), %edx
	movl	%edx, 112(%rsp)
	movq	224(%rcx), %rdx
	movzbl	(%rdx,%r13), %r15d
	movq	248(%rcx), %rdx
	movzbl	(%rdx,%r13), %ebp
	movq	272(%rcx), %rdx
	movzbl	(%rdx,%r13), %r14d
	movq	296(%rcx), %rdx
	movzbl	(%rdx,%r13), %edx
	movl	%edx, 116(%rsp)
	movq	320(%rcx), %rdx
	movzbl	(%rdx,%r13), %edx
	movl	%edx, 32(%rsp)
	movq	344(%rcx), %rdx
	movzbl	(%rdx,%r13), %edx
	movl	%edx, 128(%rsp)
	movq	368(%rcx), %rcx
	movzbl	(%rcx,%r13), %ecx
	movl	%ecx, 80(%rsp)
	cmpq	208(%rsp), %r13
	jne	.LBB7_95
.Ltmp43:
	leaq	208(%rsp), %rdi
	callq	*_RNvMs4_NtCsgFX3jaOk65H_5alloc7raw_vecINtB5_6RawVectE8grow_oneCskyhP8xI3kBj_12q25_bitplane@GOTPCREL(%rip)
.Ltmp44:
	movq	216(%rsp), %rax
	jmp	.LBB7_95
.LBB7_131:
	leaq	63(%rcx), %rbx
	shrq	$6, %rbx
	je	.LBB7_136
	leal	(,%rbx,8), %eax
	leaq	(%rax,%rax,2), %rbp
	callq	*_RNvCs5fGHjzWXRav_7___rustc35___rust_no_alloc_shim_is_unstable_v2@GOTPCREL(%rip)
	movq	%rbp, %rdi
	callq	*malloc@GOTPCREL(%rip)
	testq	%rax, %rax
	je	.LBB7_239
	movq	96(%rsp), %rcx
	incq	(%rcx)
	movq	24(%rsp), %rcx
	addq	(%rcx), %rbp
	movq	%rbp, (%rcx)
	movq	16(%rsp), %rcx
	cmpq	(%rcx), %rbp
	jle	.LBB7_137
	movq	16(%rsp), %rcx
	movq	%rbp, (%rcx)
	jmp	.LBB7_137
.LBB7_135:
	movq	$0, 208(%rsp)
	movq	$2, 216(%rsp)
	movq	$0, 224(%rsp)
	movl	$8, %eax
	xorl	%ebx, %ebx
	xorl	%r13d, %r13d
	jmp	.LBB7_137
.LBB7_136:
	movl	$8, %eax
	xorl	%ebx, %ebx
.LBB7_137:
	movq	%rbx, 184(%rsp)
	movq	%rax, 192(%rsp)
	movq	$0, 200(%rsp)
	callq	*_RNvCs5fGHjzWXRav_7___rustc35___rust_no_alloc_shim_is_unstable_v2@GOTPCREL(%rip)
	movl	$128, %edi
	callq	*malloc@GOTPCREL(%rip)
	testq	%rax, %rax
	je	.LBB7_236
	movq	%rax, %rbp
	movq	96(%rsp), %rax
	incq	(%rax)
	movq	24(%rsp), %rcx
	movq	(%rcx), %rax
	subq	$-128, %rax
	movq	%rax, (%rcx)
	movq	16(%rsp), %rcx
	cmpq	(%rcx), %rax
	jle	.LBB7_140
	movq	16(%rsp), %rcx
	movq	%rax, (%rcx)
.LBB7_140:
	movq	$64, 160(%rsp)
	movq	%rbp, 168(%rsp)
	movq	$0, 176(%rsp)
	movq	216(%rsp), %rax
	movq	%rax, 240(%rsp)
	testq	%r13, %r13
	je	.LBB7_157
	addq	%r13, %r13
	xorl	%ebx, %ebx
	movq	_RNvMs4_NtCsgFX3jaOk65H_5alloc7raw_vecINtB5_6RawVectE8grow_oneCskyhP8xI3kBj_12q25_bitplane@GOTPCREL(%rip), %r14
	xorl	%r12d, %r12d
	jmp	.LBB7_144
.LBB7_142:
	movq	$64, 160(%rsp)
	movq	%rbp, 168(%rsp)
	movq	$0, 176(%rsp)
	xorl	%r12d, %r12d
.LBB7_143:
	addq	$2, %rbx
	cmpq	%rbx, %r13
	je	.LBB7_153
.LBB7_144:
	movq	240(%rsp), %rax
	movzwl	(%rax,%rbx), %r15d
	cmpq	160(%rsp), %r12
	jne	.LBB7_147
.Ltmp56:
	leaq	160(%rsp), %rdi
	callq	*%r14
.Ltmp57:
	movq	168(%rsp), %rbp
.LBB7_147:
	movw	%r15w, (%rbp,%r12,2)
	incq	%r12
	movq	%r12, 176(%rsp)
	cmpq	$64, %r12
	jne	.LBB7_143
	movq	160(%rsp), %r12
	movq	200(%rsp), %r15
	cmpq	184(%rsp), %r15
	jne	.LBB7_150
.Ltmp59:
	leaq	184(%rsp), %rdi
	callq	*_RNvMs4_NtCsgFX3jaOk65H_5alloc7raw_vecINtB5_6RawVecINtNtB7_3vec3VectEE8grow_oneCskyhP8xI3kBj_12q25_bitplane@GOTPCREL(%rip)
.Ltmp60:
.LBB7_150:
	movq	192(%rsp), %rax
	leaq	(%r15,%r15,2), %rcx
	movq	%r12, (%rax,%rcx,8)
	movq	%rbp, 8(%rax,%rcx,8)
	movq	$64, 16(%rax,%rcx,8)
	incq	%r15
	movq	%r15, 200(%rsp)
	callq	*_RNvCs5fGHjzWXRav_7___rustc35___rust_no_alloc_shim_is_unstable_v2@GOTPCREL(%rip)
	movl	$128, %edi
	callq	*malloc@GOTPCREL(%rip)
	testq	%rax, %rax
	je	.LBB7_234
	movq	%rax, %rbp
	movq	96(%rsp), %rax
	incq	(%rax)
	movq	24(%rsp), %rcx
	movq	(%rcx), %rax
	subq	$-128, %rax
	movq	%rax, (%rcx)
	movq	16(%rsp), %rcx
	cmpq	(%rcx), %rax
	jle	.LBB7_142
	movq	16(%rsp), %rcx
	movq	%rax, (%rcx)
	jmp	.LBB7_142
.LBB7_153:
	testq	%r12, %r12
	je	.LBB7_157
	movq	160(%rsp), %rbx
	movq	168(%rsp), %rbp
	movq	200(%rsp), %r14
	cmpq	184(%rsp), %r14
	jne	.LBB7_156
.Ltmp62:
	leaq	184(%rsp), %rdi
	callq	*_RNvMs4_NtCsgFX3jaOk65H_5alloc7raw_vecINtB5_6RawVecINtNtB7_3vec3VectEE8grow_oneCskyhP8xI3kBj_12q25_bitplane@GOTPCREL(%rip)
.Ltmp63:
.LBB7_156:
	movq	192(%rsp), %r8
	leaq	(%r14,%r14,2), %rax
	movq	%rbx, (%r8,%rax,8)
	movq	%rbp, 8(%r8,%rax,8)
	movq	%r12, 16(%r8,%rax,8)
	incq	%r14
	xorl	%eax, %eax
	jmp	.LBB7_158
.LBB7_157:
	movq	192(%rsp), %r8
	movq	200(%rsp), %r14
	movb	$1, %al
.LBB7_158:
	testq	%r14, %r14
	movq	%r14, 256(%rsp)
	movq	%r8, 248(%rsp)
	movl	%eax, 236(%rsp)
	je	.LBB7_166
	leaq	(%r14,%r14,2), %rax
	leaq	(%r8,%rax,8), %rax
	movq	%rax, 288(%rsp)
	movw	$-1, %ax
	movl	%eax, 92(%rsp)
	vxorpd	%xmm0, %xmm0, %xmm0
	vmovddup	.LCPI7_0(%rip), %xmm1
	xorl	%ebx, %ebx
	xorl	%ebp, %ebp
	movl	$0, 88(%rsp)
	xorl	%r12d, %r12d
	xorl	%r13d, %r13d
	movl	$0, 76(%rsp)
	xorl	%r14d, %r14d
	xorl	%ecx, %ecx
	xorl	%edx, %edx
	xorl	%esi, %esi
	xorl	%edi, %edi
	xorl	%r11d, %r11d
	xorl	%r15d, %r15d
	vxorpd	%xmm2, %xmm2, %xmm2
	movl	$0, 72(%rsp)
	movl	$0, 68(%rsp)
	movl	$0, 96(%rsp)
	xorl	%r10d, %r10d
	xorl	%r9d, %r9d
	vmovsd	280(%rsp), %xmm8
	jmp	.LBB7_162
.LBB7_160:
	movl	%r12d, %eax
	movl	76(%rsp), %r13d
	movl	%r10d, %r15d
	movl	%r9d, %r14d
	movl	72(%rsp), %r12d
	movl	68(%rsp), %edi
	movl	96(%rsp), %edx
.LBB7_161:
	movl	%edx, 96(%rsp)
	movl	%edi, 68(%rsp)
	movl	%r12d, 72(%rsp)
	movl	%r14d, %r9d
	movl	%r13d, 76(%rsp)
	movl	%r15d, %r10d
	movl	112(%rsp), %r15d
	movl	116(%rsp), %edi
	movl	32(%rsp), %edx
	movl	128(%rsp), %r14d
	movl	80(%rsp), %r13d
	movl	%eax, %r12d
	movq	8(%rsp), %r8
	addq	$24, %r8
	cmpq	288(%rsp), %r8
	je	.LBB7_165
.LBB7_162:
	movq	16(%r8), %rax
	movq	%rax, 16(%rsp)
	testq	%rax, %rax
	movq	%r8, 8(%rsp)
	movl	%r14d, 128(%rsp)
	movl	%r13d, 80(%rsp)
	movl	%edx, 32(%rsp)
	movl	%edi, 116(%rsp)
	movl	%r15d, 112(%rsp)
	je	.LBB7_160
	movq	8(%r8), %rax
	movq	%rax, 120(%rsp)
	movq	16(%rsp), %r8
	addq	%r8, %r8
	movq	%r8, 16(%rsp)
	xorl	%r8d, %r8d
	movl	%r12d, %eax
	movl	76(%rsp), %r13d
	movl	%r10d, %r15d
	movl	%r9d, %r14d
	movl	72(%rsp), %r12d
	movl	68(%rsp), %edi
	movl	96(%rsp), %edx
	.p2align	4
.LBB7_164:
	movq	120(%rsp), %r9
	movzwl	(%r9,%r8), %r10d
	movl	%r10d, %r9d
	andl	$1, %r9d
	addl	%r9d, %ebx
	btl	$1, %r10d
	adcl	$0, %ebp
	btl	$2, %r10d
	adcl	$0, 88(%rsp)
	btl	$3, %r10d
	adcl	$0, %eax
	btl	$4, %r10d
	adcl	$0, 80(%rsp)
	btl	$5, %r10d
	adcl	$0, %r13d
	btl	$6, %r10d
	adcl	$0, 128(%rsp)
	btl	$7, %r10d
	adcl	$0, %ecx
	btl	$8, %r10d
	adcl	$0, 32(%rsp)
	btl	$9, %r10d
	adcl	$0, %esi
	btl	$10, %r10d
	adcl	$0, 116(%rsp)
	btl	$11, %r10d
	adcl	$0, %r11d
	btl	$12, %r10d
	adcl	$0, 112(%rsp)
	btl	$13, %r10d
	adcl	$0, %r12d
	btl	$14, %r10d
	adcl	$0, %edi
	andl	%r10d, 92(%rsp)
	orl	%r10d, %r14d
	xorl	%r10d, %r15d
	vcvtsi2sd	%r10d, %xmm15, %xmm3
	shrl	$15, %r10d
	addl	%r10d, %edx
	vmovapd	%xmm0, %xmm4
	vmulsd	%xmm3, %xmm8, %xmm3
	vaddsd	%xmm3, %xmm0, %xmm0
	vandpd	%xmm1, %xmm4, %xmm5
	vandpd	%xmm1, %xmm3, %xmm6
	vsubsd	%xmm0, %xmm4, %xmm7
	vaddsd	%xmm7, %xmm3, %xmm7
	vsubsd	%xmm0, %xmm3, %xmm3
	vaddsd	%xmm3, %xmm4, %xmm3
	vcmpnlesd	%xmm5, %xmm6, %k1
	vmovsd	%xmm3, %xmm7, %xmm7 {%k1}
	vaddsd	%xmm7, %xmm2, %xmm2
	addq	$2, %r8
	cmpq	%r8, 16(%rsp)
	jne	.LBB7_164
	jmp	.LBB7_161
.LBB7_165:
	vaddsd	%xmm2, %xmm0, %xmm0
	movq	%rbx, 16(%rsp)
	movl	%ebp, 120(%rsp)
	movl	%r12d, 8(%rsp)
	movl	%r13d, 80(%rsp)
	movl	76(%rsp), %r13d
	movl	72(%rsp), %ebx
	movl	68(%rsp), %ebp
	movl	96(%rsp), %eax
	jmp	.LBB7_167
.LBB7_166:
	vxorpd	%xmm0, %xmm0, %xmm0
	movw	$-1, %cx
	movl	%ecx, 92(%rsp)
	movq	$0, 16(%rsp)
	movl	$0, 120(%rsp)
	movl	$0, 88(%rsp)
	movl	$0, 8(%rsp)
	movl	$0, 80(%rsp)
	xorl	%r13d, %r13d
	xorl	%r14d, %r14d
	xorl	%ecx, %ecx
	xorl	%edx, %edx
	xorl	%esi, %esi
	xorl	%edi, %edi
	xorl	%r11d, %r11d
	xorl	%r15d, %r15d
	xorl	%ebx, %ebx
	xorl	%ebp, %ebp
	xorl	%eax, %eax
	xorl	%r9d, %r9d
	xorl	%r10d, %r10d
.LBB7_167:
	movq	272(%rsp), %r8
	movq	16(%rsp), %r12
	movl	%r12d, 8(%r8)
	movl	120(%rsp), %r12d
	movl	%r12d, 12(%r8)
	movl	88(%rsp), %r12d
	movl	%r12d, 16(%r8)
	movl	8(%rsp), %r12d
	movl	%r12d, 20(%r8)
	movl	80(%rsp), %r12d
	movl	%r12d, 24(%r8)
	movl	%r13d, 28(%r8)
	movl	%r14d, 32(%r8)
	movl	%ecx, 36(%r8)
	movl	%edx, 40(%r8)
	movl	%esi, 44(%r8)
	movl	%edi, 48(%r8)
	movl	%r11d, 52(%r8)
	movl	%r15d, 56(%r8)
	movl	%ebx, 60(%r8)
	movl	%ebp, 64(%r8)
	movl	%eax, 68(%r8)
	movq	104(%rsp), %rax
	testl	%eax, %eax
	movl	92(%rsp), %ecx
	cmovel	%eax, %ecx
	cmovel	%eax, %r9d
	cmovel	%eax, %r10d
	movq	%rax, 72(%r8)
	vmovsd	%xmm0, 80(%r8)
	movq	264(%rsp), %rax
	movq	%rax, 88(%r8)
	movw	%cx, 96(%r8)
	movw	%r9w, 98(%r8)
	movw	%r10w, 100(%r8)
	movq	%r8, %rbp
	movl	$0, (%r8)
	cmpb	$0, 236(%rsp)
	je	.LBB7_170
	movq	160(%rsp), %rbx
	testq	%rbx, %rbx
	je	.LBB7_170
	movq	168(%rsp), %rdi
	addq	%rbx, %rbx
	callq	*free@GOTPCREL(%rip)
	movq	24(%rsp), %rax
	subq	%rbx, (%rax)
.LBB7_170:
	movq	256(%rsp), %r12
	testq	%r12, %r12
	movq	248(%rsp), %r13
	je	.LBB7_175
	leaq	8(%r13), %rbx
	movq	free@GOTPCREL(%rip), %r14
	jmp	.LBB7_173
.LBB7_172:
	addq	$24, %rbx
	decq	%r12
	je	.LBB7_175
.LBB7_173:
	movq	-8(%rbx), %r15
	testq	%r15, %r15
	je	.LBB7_172
	movq	(%rbx), %rdi
	addq	%r15, %r15
	callq	*%r14
	movq	24(%rsp), %rax
	subq	%r15, (%rax)
	jmp	.LBB7_172
.LBB7_175:
	movq	184(%rsp), %rax
	testq	%rax, %rax
	je	.LBB7_177
	shlq	$3, %rax
	leaq	(%rax,%rax,2), %rbx
	movq	%r13, %rdi
	callq	*free@GOTPCREL(%rip)
	movq	24(%rsp), %rax
	subq	%rbx, (%rax)
.LBB7_177:
	movq	208(%rsp), %rbx
	testq	%rbx, %rbx
	je	.LBB7_179
	addq	%rbx, %rbx
	movq	240(%rsp), %rdi
	callq	*free@GOTPCREL(%rip)
	movq	24(%rsp), %rax
	subq	%rbx, (%rax)
.LBB7_179:
	movq	48(%rsp), %r15
	movq	56(%rsp), %rbx
	testq	%rbx, %rbx
	je	.LBB7_184
	leaq	8(%r15), %r14
	movq	free@GOTPCREL(%rip), %r12
	jmp	.LBB7_182
.LBB7_181:
	addq	$24, %r14
	decq	%rbx
	je	.LBB7_184
.LBB7_182:
	movq	-8(%r14), %r13
	testq	%r13, %r13
	je	.LBB7_181
	movq	(%r14), %rdi
	callq	*%r12
	movq	24(%rsp), %rax
	subq	%r13, (%rax)
	jmp	.LBB7_181
.LBB7_184:
	movq	40(%rsp), %rax
	testq	%rax, %rax
	je	.LBB7_186
	shlq	$3, %rax
	leaq	(%rax,%rax,2), %rbx
	movq	%r15, %rdi
	callq	*free@GOTPCREL(%rip)
	movq	24(%rsp), %rax
	subq	%rbx, (%rax)
.LBB7_186:
	movq	136(%rsp), %rbx
	testq	%rbx, %rbx
	je	.LBB7_188
	movq	144(%rsp), %rdi
	callq	*free@GOTPCREL(%rip)
	movq	24(%rsp), %rax
	subq	%rbx, (%rax)
.LBB7_188:
	movq	%rbp, %rdi
	jmp	.LBB7_12
.LBB7_189:
	leaq	.Lanon.018525ea3beeec2ca03800942432850e.1(%rip), %rcx
	movq	%r12, %rdi
	movq	%rbp, %rsi
	movq	%rbp, %rdx
	callq	*_RNvNtNtCskADBYZwJmSU_4core5slice5index16slice_index_fail@GOTPCREL(%rip)
.LBB7_190:
	leaq	.Lanon.018525ea3beeec2ca03800942432850e.3(%rip), %rax
	movq	%rax, 8(%rsp)
.LBB7_191:
.Ltmp48:
	movq	%r13, %rdi
	movq	8(%rsp), %rdx
	callq	*_RNvNtCskADBYZwJmSU_4core9panicking18panic_bounds_check@GOTPCREL(%rip)
.Ltmp49:
	jmp	.LBB7_240
.LBB7_192:
	movl	$1, %edi
.LBB7_193:
.Ltmp51:
	movq	104(%rsp), %rsi
	callq	*_RNvNtCsgFX3jaOk65H_5alloc7raw_vec12handle_error@GOTPCREL(%rip)
.Ltmp52:
	jmp	.LBB7_240
.LBB7_194:
	movq	%r14, %r13
	jmp	.LBB7_196
.LBB7_195:
	leaq	.Lanon.018525ea3beeec2ca03800942432850e.9(%rip), %rax
	movq	%rax, 16(%rsp)
.LBB7_196:
.Ltmp5:
	movq	%r13, %rdi
	movq	%rbp, %rsi
	movq	16(%rsp), %rdx
	callq	*_RNvNtCskADBYZwJmSU_4core9panicking18panic_bounds_check@GOTPCREL(%rip)
.Ltmp6:
	jmp	.LBB7_240
.LBB7_197:
	xorl	%edi, %edi
	xorl	%esi, %esi
	jmp	.LBB7_216
.LBB7_198:
	movl	$12, %edi
	jmp	.LBB7_214
.LBB7_199:
	movl	$4, %edi
	jmp	.LBB7_216
.LBB7_200:
	movl	$11, %edi
	jmp	.LBB7_214
.LBB7_201:
	movl	$3, %edi
	jmp	.LBB7_216
.LBB7_202:
	movl	$10, %edi
	jmp	.LBB7_214
.LBB7_203:
	movl	$2, %edi
	jmp	.LBB7_216
.LBB7_204:
	movl	$9, %edi
	jmp	.LBB7_214
.LBB7_205:
	movl	$1, %edi
	jmp	.LBB7_216
.LBB7_206:
	movl	$8, %edi
	jmp	.LBB7_214
.LBB7_207:
	leaq	.Lanon.018525ea3beeec2ca03800942432850e.5(%rip), %rax
	jmp	.LBB7_215
.LBB7_208:
	movq	%rbx, %rdi
	leaq	.Lanon.018525ea3beeec2ca03800942432850e.4(%rip), %rax
	jmp	.LBB7_215
.LBB7_209:
	movl	$15, %edi
	jmp	.LBB7_214
.LBB7_210:
	movl	$7, %edi
	jmp	.LBB7_216
.LBB7_211:
	movl	$14, %edi
	jmp	.LBB7_214
.LBB7_212:
	movl	$6, %edi
	jmp	.LBB7_216
.LBB7_213:
	movl	$13, %edi
.LBB7_214:
	leaq	.Lanon.018525ea3beeec2ca03800942432850e.7(%rip), %rax
.LBB7_215:
	movq	%rax, 32(%rsp)
.LBB7_216:
.Ltmp53:
	movq	32(%rsp), %rdx
	callq	*_RNvNtCskADBYZwJmSU_4core9panicking18panic_bounds_check@GOTPCREL(%rip)
.Ltmp54:
	jmp	.LBB7_240
.LBB7_217:
	movl	$5, %edi
	jmp	.LBB7_216
.LBB7_218:
	movl	$4, %r13d
	movl	$4, %esi
	jmp	.LBB7_191
.LBB7_219:
	movl	$2, %r13d
	movl	$2, %esi
	jmp	.LBB7_191
.LBB7_220:
	movl	$3, %r13d
	movl	$3, %esi
	jmp	.LBB7_191
.LBB7_221:
	movl	$7, %r13d
	movl	$7, %esi
	jmp	.LBB7_191
.LBB7_222:
	xorl	%r13d, %r13d
	xorl	%esi, %esi
	jmp	.LBB7_191
.LBB7_223:
	movl	$1, %r13d
	movl	$1, %esi
	jmp	.LBB7_191
.LBB7_224:
	movl	$5, %r13d
	movl	$5, %esi
	jmp	.LBB7_191
.LBB7_225:
	movl	$6, %r13d
	movl	$6, %esi
	jmp	.LBB7_191
.LBB7_226:
	movl	$8, %r13d
	movl	$8, %esi
	jmp	.LBB7_191
.LBB7_227:
	movl	$9, %r13d
	movl	$9, %esi
	jmp	.LBB7_191
.LBB7_228:
	movl	$10, %r13d
	movl	$10, %esi
	jmp	.LBB7_191
.LBB7_229:
	movl	$11, %r13d
	movl	$11, %esi
	jmp	.LBB7_191
.LBB7_230:
	movl	$12, %r13d
	movl	$12, %esi
	jmp	.LBB7_191
.LBB7_231:
	movl	$13, %r13d
	movl	$13, %esi
	jmp	.LBB7_191
.LBB7_232:
	movl	$15, %r13d
	movl	$15, %esi
	jmp	.LBB7_191
.LBB7_233:
	movl	$14, %r13d
	movl	$14, %esi
	jmp	.LBB7_191
.LBB7_234:
.Ltmp65:
	movl	$2, %edi
	movl	$128, %esi
	callq	*_RNvNtCsgFX3jaOk65H_5alloc7raw_vec12handle_error@GOTPCREL(%rip)
.Ltmp66:
	jmp	.LBB7_240
.LBB7_235:
.Ltmp71:
	movl	$8, %edi
	movl	$384, %esi
	callq	*_RNvNtCsgFX3jaOk65H_5alloc7raw_vec12handle_error@GOTPCREL(%rip)
.Ltmp72:
	jmp	.LBB7_240
.LBB7_236:
.Ltmp68:
	movl	$2, %edi
	movl	$128, %esi
	callq	*_RNvNtCsgFX3jaOk65H_5alloc7raw_vec12handle_error@GOTPCREL(%rip)
.Ltmp69:
	jmp	.LBB7_240
.LBB7_237:
	movl	$1, %edi
	movq	%r12, %rsi
	callq	*_RNvNtCsgFX3jaOk65H_5alloc7raw_vec12handle_error@GOTPCREL(%rip)
.LBB7_238:
	movl	$2, %edi
	movq	%rbx, 104(%rsp)
	jmp	.LBB7_193
.LBB7_239:
.Ltmp46:
	movl	$8, %edi
	movq	%rbp, %rsi
	callq	*_RNvNtCsgFX3jaOk65H_5alloc7raw_vec12handle_error@GOTPCREL(%rip)
.Ltmp47:
.LBB7_240:
	ud2
.LBB7_241:
.Ltmp64:
	movq	%rax, %r14
	testq	%rbx, %rbx
	je	.LBB7_252
	addq	%rbx, %rbx
	movq	%rbp, %rdi
	jmp	.LBB7_249
.LBB7_243:
.Ltmp70:
	jmp	.LBB7_251
.LBB7_244:
.Ltmp61:
	movq	%rax, %r14
	testq	%r12, %r12
	je	.LBB7_252
	addq	%r12, %r12
	movq	%rbp, %rdi
	callq	*free@GOTPCREL(%rip)
	movq	24(%rsp), %rax
	subq	%r12, (%rax)
	jmp	.LBB7_252
.LBB7_246:
.Ltmp45:
	jmp	.LBB7_261
.LBB7_247:
.Ltmp58:
	movq	%rax, %r14
	movq	160(%rsp), %rbx
	testq	%rbx, %rbx
	je	.LBB7_252
	movq	168(%rsp), %rdi
	addq	%rbx, %rbx
.LBB7_249:
	callq	*free@GOTPCREL(%rip)
	movq	24(%rsp), %rax
	subq	%rbx, (%rax)
	jmp	.LBB7_252
.LBB7_250:
.Ltmp67:
.LBB7_251:
	movq	%rax, %r14
.LBB7_252:
	leaq	184(%rsp), %rdi
	callq	_RINvNtCskADBYZwJmSU_4core3ptr9drop_glueINtNtCsgFX3jaOk65H_5alloc3vec3VecIBC_tEEECskyhP8xI3kBj_12q25_bitplane
	jmp	.LBB7_262
.LBB7_253:
.Ltmp9:
	movq	%rax, %r14
	cmpl	$0, 104(%rsp)
	je	.LBB7_264
	movq	%r13, %rdi
	callq	*free@GOTPCREL(%rip)
	movq	24(%rsp), %rax
	movq	104(%rsp), %rcx
	subq	%rcx, (%rax)
	jmp	.LBB7_264
.LBB7_255:
.Ltmp4:
	jmp	.LBB7_257
.LBB7_256:
.Ltmp73:
.LBB7_257:
	movq	%rax, %r14
	jmp	.LBB7_265
.LBB7_258:
.Ltmp42:
	movq	%rax, %r14
	jmp	.LBB7_264
.LBB7_259:
.Ltmp55:
	movq	%rax, %r14
	jmp	.LBB7_264
.LBB7_260:
.Ltmp50:
.LBB7_261:
	movq	%rax, %r14
.LBB7_262:
	movq	208(%rsp), %rbx
	testq	%rbx, %rbx
	je	.LBB7_264
	movq	216(%rsp), %rdi
	addq	%rbx, %rbx
	callq	*free@GOTPCREL(%rip)
	movq	24(%rsp), %rax
	subq	%rbx, (%rax)
.LBB7_264:
	leaq	40(%rsp), %rdi
	callq	_RINvNtCskADBYZwJmSU_4core3ptr9drop_glueINtNtCsgFX3jaOk65H_5alloc3vec3VecIBC_hEEECskyhP8xI3kBj_12q25_bitplane
.LBB7_265:
	movq	136(%rsp), %rbx
	testq	%rbx, %rbx
	je	.LBB7_267
	movq	144(%rsp), %rdi
	callq	*free@GOTPCREL(%rip)
	data16
	leaq	_RNvNCNKNvCskyhP8xI3kBj_12q25_bitplane4LIVE0s_023___RUST_STD_INTERNAL_VAL@TLSGD(%rip), %rdi
	data16
	data16
	rex64
	callq	__tls_get_addr@PLT
	subq	%rbx, (%rax)
.LBB7_267:
	movq	%r14, %rdi
	callq	_Unwind_Resume@PLT
.Lfunc_end7:
	.size	_RNvCskyhP8xI3kBj_12q25_bitplane8baseline, .Lfunc_end7-_RNvCskyhP8xI3kBj_12q25_bitplane8baseline
	.cfi_endproc
	.section	.gcc_except_table._RNvCskyhP8xI3kBj_12q25_bitplane8baseline,"a",@progbits
	.p2align	2, 0x0
GCC_except_table7:
.Lexception0:
	.byte	255
	.byte	255
	.byte	1
	.uleb128 .Lcst_end0-.Lcst_begin0
.Lcst_begin0:
	.uleb128 .Ltmp0-.Lfunc_begin0
	.uleb128 .Ltmp3-.Ltmp0
	.uleb128 .Ltmp4-.Lfunc_begin0
	.byte	0
	.uleb128 .Ltmp7-.Lfunc_begin0
	.uleb128 .Ltmp8-.Ltmp7
	.uleb128 .Ltmp9-.Lfunc_begin0
	.byte	0
	.uleb128 .Ltmp10-.Lfunc_begin0
	.uleb128 .Ltmp41-.Ltmp10
	.uleb128 .Ltmp42-.Lfunc_begin0
	.byte	0
	.uleb128 .Ltmp43-.Lfunc_begin0
	.uleb128 .Ltmp44-.Ltmp43
	.uleb128 .Ltmp45-.Lfunc_begin0
	.byte	0
	.uleb128 .Ltmp56-.Lfunc_begin0
	.uleb128 .Ltmp57-.Ltmp56
	.uleb128 .Ltmp58-.Lfunc_begin0
	.byte	0
	.uleb128 .Ltmp59-.Lfunc_begin0
	.uleb128 .Ltmp60-.Ltmp59
	.uleb128 .Ltmp61-.Lfunc_begin0
	.byte	0
	.uleb128 .Ltmp62-.Lfunc_begin0
	.uleb128 .Ltmp63-.Ltmp62
	.uleb128 .Ltmp64-.Lfunc_begin0
	.byte	0
	.uleb128 .Ltmp63-.Lfunc_begin0
	.uleb128 .Ltmp48-.Ltmp63
	.byte	0
	.byte	0
	.uleb128 .Ltmp48-.Lfunc_begin0
	.uleb128 .Ltmp49-.Ltmp48
	.uleb128 .Ltmp50-.Lfunc_begin0
	.byte	0
	.uleb128 .Ltmp51-.Lfunc_begin0
	.uleb128 .Ltmp52-.Ltmp51
	.uleb128 .Ltmp55-.Lfunc_begin0
	.byte	0
	.uleb128 .Ltmp5-.Lfunc_begin0
	.uleb128 .Ltmp6-.Ltmp5
	.uleb128 .Ltmp73-.Lfunc_begin0
	.byte	0
	.uleb128 .Ltmp53-.Lfunc_begin0
	.uleb128 .Ltmp54-.Ltmp53
	.uleb128 .Ltmp55-.Lfunc_begin0
	.byte	0
	.uleb128 .Ltmp65-.Lfunc_begin0
	.uleb128 .Ltmp66-.Ltmp65
	.uleb128 .Ltmp67-.Lfunc_begin0
	.byte	0
	.uleb128 .Ltmp71-.Lfunc_begin0
	.uleb128 .Ltmp72-.Ltmp71
	.uleb128 .Ltmp73-.Lfunc_begin0
	.byte	0
	.uleb128 .Ltmp68-.Lfunc_begin0
	.uleb128 .Ltmp69-.Ltmp68
	.uleb128 .Ltmp70-.Lfunc_begin0
	.byte	0
	.uleb128 .Ltmp69-.Lfunc_begin0
	.uleb128 .Ltmp46-.Ltmp69
	.byte	0
	.byte	0
	.uleb128 .Ltmp46-.Lfunc_begin0
	.uleb128 .Ltmp47-.Ltmp46
	.uleb128 .Ltmp50-.Lfunc_begin0
	.byte	0
	.uleb128 .Ltmp47-.Lfunc_begin0
	.uleb128 .Lfunc_end7-.Ltmp47
	.byte	0
	.byte	0
.Lcst_end0:
	.p2align	2, 0x0

	.section	.text.unlikely._RNvMs4_NtCsgFX3jaOk65H_5alloc7raw_vecINtB5_6RawVecINtNtB7_3vec3VectEE8grow_oneCskyhP8xI3kBj_12q25_bitplane,"ax",@progbits
	.globl	_RNvMs4_NtCsgFX3jaOk65H_5alloc7raw_vecINtB5_6RawVecINtNtB7_3vec3VectEE8grow_oneCskyhP8xI3kBj_12q25_bitplane
	.prefalign	4, .Lfunc_end8, nop
	.type	_RNvMs4_NtCsgFX3jaOk65H_5alloc7raw_vecINtB5_6RawVecINtNtB7_3vec3VectEE8grow_oneCskyhP8xI3kBj_12q25_bitplane,@function
_RNvMs4_NtCsgFX3jaOk65H_5alloc7raw_vecINtB5_6RawVecINtNtB7_3vec3VectEE8grow_oneCskyhP8xI3kBj_12q25_bitplane:
	.cfi_startproc
	pushq	%rax
	.cfi_def_cfa_offset 16
	movq	(%rdi), %rsi
	movl	$8, %edx
	movl	$24, %ecx
	callq	_RNvMs5_NtCsgFX3jaOk65H_5alloc7raw_vecNtB5_11RawVecInner14grow_amortizedCskyhP8xI3kBj_12q25_bitplane
	cmpq	$-1, %rax
	jne	.LBB8_2
	popq	%rax
	.cfi_def_cfa_offset 8
	retq
.LBB8_2:
	.cfi_def_cfa_offset 16
	movq	%rax, %rdi
	movq	%rdx, %rsi
	callq	*_RNvNtCsgFX3jaOk65H_5alloc7raw_vec12handle_error@GOTPCREL(%rip)
.Lfunc_end8:
	.size	_RNvMs4_NtCsgFX3jaOk65H_5alloc7raw_vecINtB5_6RawVecINtNtB7_3vec3VectEE8grow_oneCskyhP8xI3kBj_12q25_bitplane, .Lfunc_end8-_RNvMs4_NtCsgFX3jaOk65H_5alloc7raw_vecINtB5_6RawVecINtNtB7_3vec3VectEE8grow_oneCskyhP8xI3kBj_12q25_bitplane
	.cfi_endproc

	.section	.text.unlikely._RNvMs4_NtCsgFX3jaOk65H_5alloc7raw_vecINtB5_6RawVectE8grow_oneCskyhP8xI3kBj_12q25_bitplane,"ax",@progbits
	.globl	_RNvMs4_NtCsgFX3jaOk65H_5alloc7raw_vecINtB5_6RawVectE8grow_oneCskyhP8xI3kBj_12q25_bitplane
	.prefalign	4, .Lfunc_end9, nop
	.type	_RNvMs4_NtCsgFX3jaOk65H_5alloc7raw_vecINtB5_6RawVectE8grow_oneCskyhP8xI3kBj_12q25_bitplane,@function
_RNvMs4_NtCsgFX3jaOk65H_5alloc7raw_vecINtB5_6RawVectE8grow_oneCskyhP8xI3kBj_12q25_bitplane:
	.cfi_startproc
	pushq	%rax
	.cfi_def_cfa_offset 16
	movq	(%rdi), %rsi
	movl	$2, %edx
	movl	$2, %ecx
	callq	_RNvMs5_NtCsgFX3jaOk65H_5alloc7raw_vecNtB5_11RawVecInner14grow_amortizedCskyhP8xI3kBj_12q25_bitplane
	cmpq	$-1, %rax
	jne	.LBB9_2
	popq	%rax
	.cfi_def_cfa_offset 8
	retq
.LBB9_2:
	.cfi_def_cfa_offset 16
	movq	%rax, %rdi
	movq	%rdx, %rsi
	callq	*_RNvNtCsgFX3jaOk65H_5alloc7raw_vec12handle_error@GOTPCREL(%rip)
.Lfunc_end9:
	.size	_RNvMs4_NtCsgFX3jaOk65H_5alloc7raw_vecINtB5_6RawVectE8grow_oneCskyhP8xI3kBj_12q25_bitplane, .Lfunc_end9-_RNvMs4_NtCsgFX3jaOk65H_5alloc7raw_vecINtB5_6RawVectE8grow_oneCskyhP8xI3kBj_12q25_bitplane
	.cfi_endproc

	.section	.text.unlikely._RNvMs5_NtCsgFX3jaOk65H_5alloc7raw_vecNtB5_11RawVecInner11finish_growCskyhP8xI3kBj_12q25_bitplane,"ax",@progbits
	.prefalign	4, .Lfunc_end10, nop
	.type	_RNvMs5_NtCsgFX3jaOk65H_5alloc7raw_vecNtB5_11RawVecInner11finish_growCskyhP8xI3kBj_12q25_bitplane,@function
_RNvMs5_NtCsgFX3jaOk65H_5alloc7raw_vecNtB5_11RawVecInner11finish_growCskyhP8xI3kBj_12q25_bitplane:
	.cfi_startproc
	pushq	%rbp
	.cfi_def_cfa_offset 16
	pushq	%r15
	.cfi_def_cfa_offset 24
	pushq	%r14
	.cfi_def_cfa_offset 32
	pushq	%r13
	.cfi_def_cfa_offset 40
	pushq	%r12
	.cfi_def_cfa_offset 48
	pushq	%rbx
	.cfi_def_cfa_offset 56
	pushq	%rax
	.cfi_def_cfa_offset 64
	.cfi_offset %rbx, -56
	.cfi_offset %r12, -48
	.cfi_offset %r13, -40
	.cfi_offset %r14, -32
	.cfi_offset %r15, -24
	.cfi_offset %rbp, -16
	movq	%r8, %r15
	movq	%rdx, %r8
	movq	%rdi, %rbx
	movq	%r9, %rax
	mulq	%rcx
	movq	%rax, %r14
	seto	%al
	movabsq	$-9223372036854775808, %rcx
	subq	%r15, %rcx
	cmpq	%rcx, %r14
	seta	%cl
	orb	%al, %cl
	movl	$1, %ebp
	je	.LBB10_2
	movl	$8, %eax
	xorl	%r14d, %r14d
	jmp	.LBB10_19
.LBB10_2:
	testq	%rsi, %rsi
	je	.LBB10_8
	movq	%r9, %r13
	imulq	%rsi, %r13
	movq	%r8, %rdi
	cmpq	%r14, %r15
	jbe	.LBB10_5
	movq	%r15, %rsi
	movq	%r13, %rdx
	movq	%r14, %rcx
	callq	*_RNvNtNtCs8ZKwes1zzDd_3std3sys5alloc16realloc_fallback@GOTPCREL(%rip)
	movq	%rax, %r12
	testq	%rax, %rax
	jne	.LBB10_7
	jmp	.LBB10_20
.LBB10_8:
	testq	%r14, %r14
	je	.LBB10_9
	callq	*_RNvCs5fGHjzWXRav_7___rustc35___rust_no_alloc_shim_is_unstable_v2@GOTPCREL(%rip)
	cmpq	%r14, %r15
	jbe	.LBB10_13
	movq	$0, (%rsp)
	movq	%rsp, %rdi
	movl	$8, %esi
	movq	%r14, %rdx
	callq	*posix_memalign@GOTPCREL(%rip)
	testl	%eax, %eax
	jne	.LBB10_20
	movq	(%rsp), %r12
	jmp	.LBB10_14
.LBB10_5:
	movq	%r14, %rsi
	callq	*realloc@GOTPCREL(%rip)
	movq	%rax, %r12
	testq	%rax, %rax
	je	.LBB10_20
.LBB10_7:
	data16
	leaq	_RNvNCNKNvCskyhP8xI3kBj_12q25_bitplane6ALLOCS0s_023___RUST_STD_INTERNAL_VAL@TLSGD(%rip), %rdi
	data16
	data16
	rex64
	callq	__tls_get_addr@PLT
	incq	(%rax)
	movq	%r14, %r15
	subq	%r13, %r15
	data16
	leaq	_RNvNCNKNvCskyhP8xI3kBj_12q25_bitplane4LIVE0s_023___RUST_STD_INTERNAL_VAL@TLSGD(%rip), %rdi
	data16
	data16
	rex64
	callq	__tls_get_addr@PLT
	addq	(%rax), %r15
	movq	%r15, (%rax)
	data16
	leaq	_RNvNCNKNvCskyhP8xI3kBj_12q25_bitplane4PEAK0s_023___RUST_STD_INTERNAL_VAL@TLSGD(%rip), %rdi
	data16
	data16
	rex64
	callq	__tls_get_addr@PLT
	cmpq	(%rax), %r15
	jg	.LBB10_17
	jmp	.LBB10_18
.LBB10_9:
	movq	%r15, %r12
	jmp	.LBB10_18
.LBB10_13:
	movq	%r14, %rdi
	callq	*malloc@GOTPCREL(%rip)
	movq	%rax, %r12
.LBB10_14:
	testq	%r12, %r12
	je	.LBB10_20
	data16
	leaq	_RNvNCNKNvCskyhP8xI3kBj_12q25_bitplane6ALLOCS0s_023___RUST_STD_INTERNAL_VAL@TLSGD(%rip), %rdi
	data16
	data16
	rex64
	callq	__tls_get_addr@PLT
	incq	(%rax)
	data16
	leaq	_RNvNCNKNvCskyhP8xI3kBj_12q25_bitplane4LIVE0s_023___RUST_STD_INTERNAL_VAL@TLSGD(%rip), %rdi
	data16
	data16
	rex64
	callq	__tls_get_addr@PLT
	movq	(%rax), %r15
	addq	%r14, %r15
	movq	%r15, (%rax)
	data16
	leaq	_RNvNCNKNvCskyhP8xI3kBj_12q25_bitplane4PEAK0s_023___RUST_STD_INTERNAL_VAL@TLSGD(%rip), %rdi
	data16
	data16
	rex64
	callq	__tls_get_addr@PLT
	cmpq	(%rax), %r15
	jle	.LBB10_18
.LBB10_17:
	movq	%r15, (%rax)
.LBB10_18:
	movq	%r12, 8(%rbx)
	movl	$16, %eax
	xorl	%ebp, %ebp
	jmp	.LBB10_19
.LBB10_20:
	movq	%r15, 8(%rbx)
	movl	$16, %eax
.LBB10_19:
	movq	%r14, (%rbx,%rax)
	movq	%rbp, (%rbx)
	addq	$8, %rsp
	.cfi_def_cfa_offset 56
	popq	%rbx
	.cfi_def_cfa_offset 48
	popq	%r12
	.cfi_def_cfa_offset 40
	popq	%r13
	.cfi_def_cfa_offset 32
	popq	%r14
	.cfi_def_cfa_offset 24
	popq	%r15
	.cfi_def_cfa_offset 16
	popq	%rbp
	.cfi_def_cfa_offset 8
	retq
.Lfunc_end10:
	.size	_RNvMs5_NtCsgFX3jaOk65H_5alloc7raw_vecNtB5_11RawVecInner11finish_growCskyhP8xI3kBj_12q25_bitplane, .Lfunc_end10-_RNvMs5_NtCsgFX3jaOk65H_5alloc7raw_vecNtB5_11RawVecInner11finish_growCskyhP8xI3kBj_12q25_bitplane
	.cfi_endproc

	.section	.text.unlikely._RNvMs5_NtCsgFX3jaOk65H_5alloc7raw_vecNtB5_11RawVecInner14grow_amortizedCskyhP8xI3kBj_12q25_bitplane,"ax",@progbits
	.prefalign	4, .Lfunc_end11, nop
	.type	_RNvMs5_NtCsgFX3jaOk65H_5alloc7raw_vecNtB5_11RawVecInner14grow_amortizedCskyhP8xI3kBj_12q25_bitplane,@function
_RNvMs5_NtCsgFX3jaOk65H_5alloc7raw_vecNtB5_11RawVecInner14grow_amortizedCskyhP8xI3kBj_12q25_bitplane:
	.cfi_startproc
	pushq	%r14
	.cfi_def_cfa_offset 16
	pushq	%rbx
	.cfi_def_cfa_offset 24
	subq	$24, %rsp
	.cfi_def_cfa_offset 48
	.cfi_offset %rbx, -24
	.cfi_offset %r14, -16
	movq	%rcx, %r9
	movq	%rdx, %r8
	movq	%rdi, %rbx
	incq	%rsi
	movq	(%rdi), %rax
	leaq	(%rax,%rax), %rcx
	cmpq	%rcx, %rsi
	cmovbeq	%rcx, %rsi
	cmpq	$5, %rsi
	movl	$4, %r14d
	cmovaeq	%rsi, %r14
	movq	8(%rdi), %rdx
	movq	%rsp, %rdi
	movq	%rax, %rsi
	movq	%r14, %rcx
	callq	_RNvMs5_NtCsgFX3jaOk65H_5alloc7raw_vecNtB5_11RawVecInner11finish_growCskyhP8xI3kBj_12q25_bitplane
	cmpb	$0, (%rsp)
	je	.LBB11_2
	movq	8(%rsp), %rax
	movq	16(%rsp), %rdx
	addq	$24, %rsp
	.cfi_def_cfa_offset 24
	popq	%rbx
	.cfi_def_cfa_offset 16
	popq	%r14
	.cfi_def_cfa_offset 8
	retq
.LBB11_2:
	.cfi_def_cfa_offset 48
	movq	8(%rsp), %rax
	movq	%rax, 8(%rbx)
	movq	%r14, (%rbx)
	movq	$-1, %rax
	addq	$24, %rsp
	.cfi_def_cfa_offset 24
	popq	%rbx
	.cfi_def_cfa_offset 16
	popq	%r14
	.cfi_def_cfa_offset 8
	retq
.Lfunc_end11:
	.size	_RNvMs5_NtCsgFX3jaOk65H_5alloc7raw_vecNtB5_11RawVecInner14grow_amortizedCskyhP8xI3kBj_12q25_bitplane, .Lfunc_end11-_RNvMs5_NtCsgFX3jaOk65H_5alloc7raw_vecNtB5_11RawVecInner14grow_amortizedCskyhP8xI3kBj_12q25_bitplane
	.cfi_endproc

	.section	.text._RNvXCskyhP8xI3kBj_12q25_bitplaneNtB2_7TrackerNtNtNtCskADBYZwJmSU_4core5alloc6global11GlobalAlloc5alloc,"ax",@progbits
	.globl	_RNvXCskyhP8xI3kBj_12q25_bitplaneNtB2_7TrackerNtNtNtCskADBYZwJmSU_4core5alloc6global11GlobalAlloc5alloc
	.prefalign	4, .Lfunc_end12, nop
	.type	_RNvXCskyhP8xI3kBj_12q25_bitplaneNtB2_7TrackerNtNtNtCskADBYZwJmSU_4core5alloc6global11GlobalAlloc5alloc,@function
_RNvXCskyhP8xI3kBj_12q25_bitplaneNtB2_7TrackerNtNtNtCskADBYZwJmSU_4core5alloc6global11GlobalAlloc5alloc:
	.cfi_startproc
	pushq	%r14
	.cfi_def_cfa_offset 16
	pushq	%rbx
	.cfi_def_cfa_offset 24
	pushq	%rax
	.cfi_def_cfa_offset 32
	.cfi_offset %rbx, -24
	.cfi_offset %r14, -16
	movq	%rdx, %rbx
	cmpq	$17, %rsi
	setb	%al
	cmpq	%rdx, %rsi
	setbe	%cl
	testb	%cl, %al
	je	.LBB12_5
	movq	%rbx, %rdi
	callq	*malloc@GOTPCREL(%rip)
	testq	%rax, %rax
	jne	.LBB12_2
	jmp	.LBB12_6
.LBB12_5:
	movq	$0, (%rsp)
	cmpq	$9, %rsi
	movl	$8, %eax
	cmovaeq	%rsi, %rax
	movq	%rsp, %rdi
	movq	%rax, %rsi
	movq	%rbx, %rdx
	callq	*posix_memalign@GOTPCREL(%rip)
	testl	%eax, %eax
	je	.LBB12_7
.LBB12_6:
	xorl	%eax, %eax
	addq	$8, %rsp
	.cfi_def_cfa_offset 24
	popq	%rbx
	.cfi_def_cfa_offset 16
	popq	%r14
	.cfi_def_cfa_offset 8
	retq
.LBB12_7:
	.cfi_def_cfa_offset 32
	movq	(%rsp), %rax
	testq	%rax, %rax
	je	.LBB12_6
.LBB12_2:
	movq	%rax, %r14
	data16
	leaq	_RNvNCNKNvCskyhP8xI3kBj_12q25_bitplane6ALLOCS0s_023___RUST_STD_INTERNAL_VAL@TLSGD(%rip), %rdi
	data16
	data16
	rex64
	callq	__tls_get_addr@PLT
	incq	(%rax)
	data16
	leaq	_RNvNCNKNvCskyhP8xI3kBj_12q25_bitplane4LIVE0s_023___RUST_STD_INTERNAL_VAL@TLSGD(%rip), %rdi
	data16
	data16
	rex64
	callq	__tls_get_addr@PLT
	addq	(%rax), %rbx
	movq	%rbx, (%rax)
	data16
	leaq	_RNvNCNKNvCskyhP8xI3kBj_12q25_bitplane4PEAK0s_023___RUST_STD_INTERNAL_VAL@TLSGD(%rip), %rdi
	data16
	data16
	rex64
	callq	__tls_get_addr@PLT
	cmpq	(%rax), %rbx
	jle	.LBB12_4
	movq	%rbx, (%rax)
.LBB12_4:
	movq	%r14, %rax
	addq	$8, %rsp
	.cfi_def_cfa_offset 24
	popq	%rbx
	.cfi_def_cfa_offset 16
	popq	%r14
	.cfi_def_cfa_offset 8
	retq
.Lfunc_end12:
	.size	_RNvXCskyhP8xI3kBj_12q25_bitplaneNtB2_7TrackerNtNtNtCskADBYZwJmSU_4core5alloc6global11GlobalAlloc5alloc, .Lfunc_end12-_RNvXCskyhP8xI3kBj_12q25_bitplaneNtB2_7TrackerNtNtNtCskADBYZwJmSU_4core5alloc6global11GlobalAlloc5alloc
	.cfi_endproc

	.section	.text._RNvXCskyhP8xI3kBj_12q25_bitplaneNtB2_7TrackerNtNtNtCskADBYZwJmSU_4core5alloc6global11GlobalAlloc7dealloc,"ax",@progbits
	.globl	_RNvXCskyhP8xI3kBj_12q25_bitplaneNtB2_7TrackerNtNtNtCskADBYZwJmSU_4core5alloc6global11GlobalAlloc7dealloc
	.prefalign	4, .Lfunc_end13, nop
	.type	_RNvXCskyhP8xI3kBj_12q25_bitplaneNtB2_7TrackerNtNtNtCskADBYZwJmSU_4core5alloc6global11GlobalAlloc7dealloc,@function
_RNvXCskyhP8xI3kBj_12q25_bitplaneNtB2_7TrackerNtNtNtCskADBYZwJmSU_4core5alloc6global11GlobalAlloc7dealloc:
	.cfi_startproc
	pushq	%rbx
	.cfi_def_cfa_offset 16
	.cfi_offset %rbx, -16
	movq	%rcx, %rbx
	movq	%rsi, %rdi
	callq	*free@GOTPCREL(%rip)
	data16
	leaq	_RNvNCNKNvCskyhP8xI3kBj_12q25_bitplane4LIVE0s_023___RUST_STD_INTERNAL_VAL@TLSGD(%rip), %rdi
	data16
	data16
	rex64
	callq	__tls_get_addr@PLT
	subq	%rbx, (%rax)
	popq	%rbx
	.cfi_def_cfa_offset 8
	retq
.Lfunc_end13:
	.size	_RNvXCskyhP8xI3kBj_12q25_bitplaneNtB2_7TrackerNtNtNtCskADBYZwJmSU_4core5alloc6global11GlobalAlloc7dealloc, .Lfunc_end13-_RNvXCskyhP8xI3kBj_12q25_bitplaneNtB2_7TrackerNtNtNtCskADBYZwJmSU_4core5alloc6global11GlobalAlloc7dealloc
	.cfi_endproc

	.section	.text._RNvXCskyhP8xI3kBj_12q25_bitplaneNtB2_7TrackerNtNtNtCskADBYZwJmSU_4core5alloc6global11GlobalAlloc7realloc,"ax",@progbits
	.globl	_RNvXCskyhP8xI3kBj_12q25_bitplaneNtB2_7TrackerNtNtNtCskADBYZwJmSU_4core5alloc6global11GlobalAlloc7realloc
	.prefalign	4, .Lfunc_end14, nop
	.type	_RNvXCskyhP8xI3kBj_12q25_bitplaneNtB2_7TrackerNtNtNtCskADBYZwJmSU_4core5alloc6global11GlobalAlloc7realloc,@function
_RNvXCskyhP8xI3kBj_12q25_bitplaneNtB2_7TrackerNtNtNtCskADBYZwJmSU_4core5alloc6global11GlobalAlloc7realloc:
	.cfi_startproc
	pushq	%r14
	.cfi_def_cfa_offset 16
	pushq	%rbx
	.cfi_def_cfa_offset 24
	pushq	%rax
	.cfi_def_cfa_offset 32
	.cfi_offset %rbx, -24
	.cfi_offset %r14, -16
	cmpq	$17, %rdx
	setb	%r9b
	cmpq	%r8, %rdx
	setbe	%al
	movq	%rsi, %rdi
	andb	%r9b, %al
	movq	%r8, %rbx
	subq	%rcx, %rbx
	testb	%al, %al
	je	.LBB14_1
	movq	%r8, %rsi
	callq	*realloc@GOTPCREL(%rip)
	testq	%rax, %rax
	jne	.LBB14_4
.LBB14_6:
	addq	$8, %rsp
	.cfi_def_cfa_offset 24
	popq	%rbx
	.cfi_def_cfa_offset 16
	popq	%r14
	.cfi_def_cfa_offset 8
	retq
.LBB14_1:
	.cfi_def_cfa_offset 32
	movq	%rdx, %rsi
	movq	%rcx, %rdx
	movq	%r8, %rcx
	callq	*_RNvNtNtCs8ZKwes1zzDd_3std3sys5alloc16realloc_fallback@GOTPCREL(%rip)
	testq	%rax, %rax
	je	.LBB14_6
.LBB14_4:
	movq	%rax, %r14
	data16
	leaq	_RNvNCNKNvCskyhP8xI3kBj_12q25_bitplane6ALLOCS0s_023___RUST_STD_INTERNAL_VAL@TLSGD(%rip), %rdi
	data16
	data16
	rex64
	callq	__tls_get_addr@PLT
	incq	(%rax)
	data16
	leaq	_RNvNCNKNvCskyhP8xI3kBj_12q25_bitplane4LIVE0s_023___RUST_STD_INTERNAL_VAL@TLSGD(%rip), %rdi
	data16
	data16
	rex64
	callq	__tls_get_addr@PLT
	addq	(%rax), %rbx
	movq	%rbx, (%rax)
	data16
	leaq	_RNvNCNKNvCskyhP8xI3kBj_12q25_bitplane4PEAK0s_023___RUST_STD_INTERNAL_VAL@TLSGD(%rip), %rdi
	data16
	data16
	rex64
	callq	__tls_get_addr@PLT
	movq	%rax, %rcx
	movq	%r14, %rax
	cmpq	(%rcx), %rbx
	jle	.LBB14_6
	movq	%rbx, (%rcx)
	addq	$8, %rsp
	.cfi_def_cfa_offset 24
	popq	%rbx
	.cfi_def_cfa_offset 16
	popq	%r14
	.cfi_def_cfa_offset 8
	retq
.Lfunc_end14:
	.size	_RNvXCskyhP8xI3kBj_12q25_bitplaneNtB2_7TrackerNtNtNtCskADBYZwJmSU_4core5alloc6global11GlobalAlloc7realloc, .Lfunc_end14-_RNvXCskyhP8xI3kBj_12q25_bitplaneNtB2_7TrackerNtNtNtCskADBYZwJmSU_4core5alloc6global11GlobalAlloc7realloc
	.cfi_endproc

	.type	.Lanon.018525ea3beeec2ca03800942432850e.0,@object
	.section	.rodata.str1.1,"aMS",@progbits,1
.Lanon.018525ea3beeec2ca03800942432850e.0:
	.asciz	"src/lib.rs"
	.size	.Lanon.018525ea3beeec2ca03800942432850e.0, 11

	.type	.Lanon.018525ea3beeec2ca03800942432850e.1,@object
	.section	.data.rel.ro..Lanon.018525ea3beeec2ca03800942432850e.1,"aw",@progbits
	.p2align	3, 0x0
.Lanon.018525ea3beeec2ca03800942432850e.1:
	.quad	.Lanon.018525ea3beeec2ca03800942432850e.0
	.asciz	"\n\000\000\000\000\000\000\000~\000\000\000\024\000\000"
	.size	.Lanon.018525ea3beeec2ca03800942432850e.1, 24

	.type	.Lanon.018525ea3beeec2ca03800942432850e.2,@object
	.section	.data.rel.ro..Lanon.018525ea3beeec2ca03800942432850e.2,"aw",@progbits
	.p2align	3, 0x0
.Lanon.018525ea3beeec2ca03800942432850e.2:
	.quad	.Lanon.018525ea3beeec2ca03800942432850e.0
	.asciz	"\n\000\000\000\000\000\000\000\317\000\000\000\031\000\000"
	.size	.Lanon.018525ea3beeec2ca03800942432850e.2, 24

	.type	.Lanon.018525ea3beeec2ca03800942432850e.3,@object
	.section	.data.rel.ro..Lanon.018525ea3beeec2ca03800942432850e.3,"aw",@progbits
	.p2align	3, 0x0
.Lanon.018525ea3beeec2ca03800942432850e.3:
	.quad	.Lanon.018525ea3beeec2ca03800942432850e.0
	.asciz	"\n\000\000\000\000\000\000\000\317\000\000\000%\000\000"
	.size	.Lanon.018525ea3beeec2ca03800942432850e.3, 24

	.type	.Lanon.018525ea3beeec2ca03800942432850e.4,@object
	.section	.data.rel.ro..Lanon.018525ea3beeec2ca03800942432850e.4,"aw",@progbits
	.p2align	3, 0x0
.Lanon.018525ea3beeec2ca03800942432850e.4:
	.quad	.Lanon.018525ea3beeec2ca03800942432850e.0
	.asciz	"\n\000\000\000\000\000\000\000\304\000\000\000\026\000\000"
	.size	.Lanon.018525ea3beeec2ca03800942432850e.4, 24

	.type	.Lanon.018525ea3beeec2ca03800942432850e.5,@object
	.section	.data.rel.ro..Lanon.018525ea3beeec2ca03800942432850e.5,"aw",@progbits
	.p2align	3, 0x0
.Lanon.018525ea3beeec2ca03800942432850e.5:
	.quad	.Lanon.018525ea3beeec2ca03800942432850e.0
	.asciz	"\n\000\000\000\000\000\000\000\305\000\000\000\026\000\000"
	.size	.Lanon.018525ea3beeec2ca03800942432850e.5, 24

	.type	.Lanon.018525ea3beeec2ca03800942432850e.6,@object
	.section	.data.rel.ro..Lanon.018525ea3beeec2ca03800942432850e.6,"aw",@progbits
	.p2align	3, 0x0
.Lanon.018525ea3beeec2ca03800942432850e.6:
	.quad	.Lanon.018525ea3beeec2ca03800942432850e.0
	.asciz	"\n\000\000\000\000\000\000\000\307\000\000\000\023\000\000"
	.size	.Lanon.018525ea3beeec2ca03800942432850e.6, 24

	.type	.Lanon.018525ea3beeec2ca03800942432850e.7,@object
	.section	.data.rel.ro..Lanon.018525ea3beeec2ca03800942432850e.7,"aw",@progbits
	.p2align	3, 0x0
.Lanon.018525ea3beeec2ca03800942432850e.7:
	.quad	.Lanon.018525ea3beeec2ca03800942432850e.0
	.asciz	"\n\000\000\000\000\000\000\000\310\000\000\000\023\000\000"
	.size	.Lanon.018525ea3beeec2ca03800942432850e.7, 24

	.type	.Lanon.018525ea3beeec2ca03800942432850e.8,@object
	.section	.data.rel.ro..Lanon.018525ea3beeec2ca03800942432850e.8,"aw",@progbits
	.p2align	3, 0x0
.Lanon.018525ea3beeec2ca03800942432850e.8:
	.quad	.Lanon.018525ea3beeec2ca03800942432850e.0
	.asciz	"\n\000\000\000\000\000\000\000\274\000\000\000\023\000\000"
	.size	.Lanon.018525ea3beeec2ca03800942432850e.8, 24

	.type	.Lanon.018525ea3beeec2ca03800942432850e.9,@object
	.section	.data.rel.ro..Lanon.018525ea3beeec2ca03800942432850e.9,"aw",@progbits
	.p2align	3, 0x0
.Lanon.018525ea3beeec2ca03800942432850e.9:
	.quad	.Lanon.018525ea3beeec2ca03800942432850e.0
	.asciz	"\n\000\000\000\000\000\000\000\275\000\000\000\023\000\000"
	.size	.Lanon.018525ea3beeec2ca03800942432850e.9, 24

	.type	.Lanon.018525ea3beeec2ca03800942432850e.10,@object
	.section	.data.rel.ro..Lanon.018525ea3beeec2ca03800942432850e.10,"aw",@progbits
	.p2align	3, 0x0
.Lanon.018525ea3beeec2ca03800942432850e.10:
	.quad	.Lanon.018525ea3beeec2ca03800942432850e.0
	.asciz	"\n\000\000\000\000\000\000\000G\001\000\000)\000\000"
	.size	.Lanon.018525ea3beeec2ca03800942432850e.10, 24

	.type	_RNvNCNKNvCskyhP8xI3kBj_12q25_bitplane4LIVE0s_023___RUST_STD_INTERNAL_VAL,@object
	.section	.tbss._RNvNCNKNvCskyhP8xI3kBj_12q25_bitplane4LIVE0s_023___RUST_STD_INTERNAL_VAL,"awT",@nobits
	.globl	_RNvNCNKNvCskyhP8xI3kBj_12q25_bitplane4LIVE0s_023___RUST_STD_INTERNAL_VAL
	.p2align	3, 0x0
_RNvNCNKNvCskyhP8xI3kBj_12q25_bitplane4LIVE0s_023___RUST_STD_INTERNAL_VAL:
	.zero	8
	.size	_RNvNCNKNvCskyhP8xI3kBj_12q25_bitplane4LIVE0s_023___RUST_STD_INTERNAL_VAL, 8

	.type	_RNvNCNKNvCskyhP8xI3kBj_12q25_bitplane4PEAK0s_023___RUST_STD_INTERNAL_VAL,@object
	.section	.tbss._RNvNCNKNvCskyhP8xI3kBj_12q25_bitplane4PEAK0s_023___RUST_STD_INTERNAL_VAL,"awT",@nobits
	.globl	_RNvNCNKNvCskyhP8xI3kBj_12q25_bitplane4PEAK0s_023___RUST_STD_INTERNAL_VAL
	.p2align	3, 0x0
_RNvNCNKNvCskyhP8xI3kBj_12q25_bitplane4PEAK0s_023___RUST_STD_INTERNAL_VAL:
	.zero	8
	.size	_RNvNCNKNvCskyhP8xI3kBj_12q25_bitplane4PEAK0s_023___RUST_STD_INTERNAL_VAL, 8

	.type	_RNvNCNKNvCskyhP8xI3kBj_12q25_bitplane6ALLOCS0s_023___RUST_STD_INTERNAL_VAL,@object
	.section	.tbss._RNvNCNKNvCskyhP8xI3kBj_12q25_bitplane6ALLOCS0s_023___RUST_STD_INTERNAL_VAL,"awT",@nobits
	.globl	_RNvNCNKNvCskyhP8xI3kBj_12q25_bitplane6ALLOCS0s_023___RUST_STD_INTERNAL_VAL
	.p2align	3, 0x0
_RNvNCNKNvCskyhP8xI3kBj_12q25_bitplane6ALLOCS0s_023___RUST_STD_INTERNAL_VAL:
	.zero	8
	.size	_RNvNCNKNvCskyhP8xI3kBj_12q25_bitplane6ALLOCS0s_023___RUST_STD_INTERNAL_VAL, 8

	.type	_RNvNvCskyhP8xI3kBj_12q25_bitplane7feature6CACHED.0,@object
	.section	.bss._RNvNvCskyhP8xI3kBj_12q25_bitplane7feature6CACHED.0,"aw",@nobits
_RNvNvCskyhP8xI3kBj_12q25_bitplane7feature6CACHED.0:
	.byte	0
	.size	_RNvNvCskyhP8xI3kBj_12q25_bitplane7feature6CACHED.0, 1

	.hidden	DW.ref.rust_eh_personality
	.weak	DW.ref.rust_eh_personality
	.section	.data.DW.ref.rust_eh_personality,"awG",@progbits,DW.ref.rust_eh_personality,comdat
	.p2align	3, 0x0
	.type	DW.ref.rust_eh_personality,@object
	.size	DW.ref.rust_eh_personality, 8
DW.ref.rust_eh_personality:
	.quad	rust_eh_personality
	.ident	"rustc version 1.99.1 (58cf8f9c3 2026-10-13)"
	.section	".note.GNU-stack","",@progbits
