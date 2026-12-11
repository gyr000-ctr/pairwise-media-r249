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

	.section	.text._RNvCskyhP8xI3kBj_12q25_bitplane11kernel_avx2,"ax",@progbits
	.prefalign	4, .Lfunc_end6, nop
	.type	_RNvCskyhP8xI3kBj_12q25_bitplane11kernel_avx2,@function
_RNvCskyhP8xI3kBj_12q25_bitplane11kernel_avx2:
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
	.cfi_offset %rbx, -56
	.cfi_offset %r12, -48
	.cfi_offset %r13, -40
	.cfi_offset %r14, -32
	.cfi_offset %r15, -24
	.cfi_offset %rbp, -16
	movq	%rsi, -16(%rsp)
	movq	%rdi, -24(%rsp)
	addq	%rdx, %rdx
	movq	%rdx, -8(%rsp)
	xorl	%r14d, %r14d
	movw	$-1, %bp
	xorl	%r12d, %r12d
	xorl	%r15d, %r15d
	xorl	%r13d, %r13d
	xorl	%eax, %eax
	xorl	%edi, %edi
	xorl	%esi, %esi
	movl	$0, -32(%rsp)
	movl	$0, -36(%rsp)
	movl	$0, -40(%rsp)
	movl	$0, -44(%rsp)
	movl	$0, -48(%rsp)
	movl	$0, -52(%rsp)
	movl	$0, -56(%rsp)
	xorl	%edx, %edx
	xorl	%ecx, %ecx
	xorl	%r8d, %r8d
	xorl	%r9d, %r9d
	xorl	%r10d, %r10d
	xorl	%r11d, %r11d
	.p2align	4
.LBB6_1:
	movl	%esi, -28(%rsp)
	movq	-16(%rsp), %rsi
	movzwl	(%rsi,%r12), %ebx
	movl	%edi, %esi
	movq	%rax, %rdi
	movl	%r13d, %eax
	movl	%r15d, %r13d
	movq	%r14, %r15
	movl	%ebp, %r14d
	movl	%ebx, %ebp
	andl	$1, %ebp
	addl	%ebp, %r11d
	movl	%r14d, %ebp
	movq	%r15, %r14
	movl	%r13d, %r15d
	movl	%eax, %r13d
	movq	%rdi, %rax
	movl	%esi, %edi
	movl	-28(%rsp), %esi
	andl	%ebx, %ebp
	orl	%ebx, %r13d
	xorl	%ebx, %r15d
	addq	%rbx, %rax
	btl	$1, %ebx
	adcl	$0, %r10d
	btl	$2, %ebx
	adcl	$0, %r9d
	btl	$3, %ebx
	adcl	$0, %r8d
	btl	$4, %ebx
	adcl	$0, %ecx
	btl	$5, %ebx
	adcl	$0, %edx
	btl	$6, %ebx
	adcl	$0, -56(%rsp)
	btl	$7, %ebx
	adcl	$0, -52(%rsp)
	btl	$8, %ebx
	adcl	$0, -48(%rsp)
	btl	$9, %ebx
	adcl	$0, -44(%rsp)
	btl	$10, %ebx
	adcl	$0, -40(%rsp)
	btl	$11, %ebx
	adcl	$0, -36(%rsp)
	btl	$12, %ebx
	adcl	$0, -32(%rsp)
	btl	$13, %ebx
	adcl	$0, %esi
	btl	$14, %ebx
	adcl	$0, %edi
	shrl	$15, %ebx
	addl	%ebx, %r14d
	addq	$2, %r12
	cmpq	%r12, -8(%rsp)
	jne	.LBB6_1
	movq	-24(%rsp), %rbx
	movl	%r11d, (%rbx)
	movl	%r10d, 4(%rbx)
	movl	%r9d, 8(%rbx)
	movl	%r8d, 12(%rbx)
	movl	%ecx, 16(%rbx)
	movl	%edx, 20(%rbx)
	movl	-56(%rsp), %ecx
	movl	%ecx, 24(%rbx)
	movl	-52(%rsp), %ecx
	movl	%ecx, 28(%rbx)
	movl	-48(%rsp), %ecx
	movl	%ecx, 32(%rbx)
	movl	-44(%rsp), %ecx
	movl	%ecx, 36(%rbx)
	movl	-40(%rsp), %ecx
	movl	%ecx, 40(%rbx)
	movl	-36(%rsp), %ecx
	movl	%ecx, 44(%rbx)
	movl	-32(%rsp), %ecx
	movl	%ecx, 48(%rbx)
	movl	%esi, 52(%rbx)
	movl	%edi, 56(%rbx)
	movl	%r14d, 60(%rbx)
	movq	%rax, 64(%rbx)
	movw	%bp, 72(%rbx)
	movw	%r13w, 74(%rbx)
	movw	%r15w, 76(%rbx)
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
.Lfunc_end6:
	.size	_RNvCskyhP8xI3kBj_12q25_bitplane11kernel_avx2, .Lfunc_end6-_RNvCskyhP8xI3kBj_12q25_bitplane11kernel_avx2
	.cfi_endproc

	.section	.text._RNvCskyhP8xI3kBj_12q25_bitplane13kernel_avx512,"ax",@progbits
	.prefalign	4, .Lfunc_end7, nop
	.type	_RNvCskyhP8xI3kBj_12q25_bitplane13kernel_avx512,@function
_RNvCskyhP8xI3kBj_12q25_bitplane13kernel_avx512:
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
	.cfi_offset %rbx, -56
	.cfi_offset %r12, -48
	.cfi_offset %r13, -40
	.cfi_offset %r14, -32
	.cfi_offset %r15, -24
	.cfi_offset %rbp, -16
	movq	%rsi, -16(%rsp)
	movq	%rdi, -24(%rsp)
	addq	%rdx, %rdx
	movq	%rdx, -8(%rsp)
	xorl	%r14d, %r14d
	movw	$-1, %bp
	xorl	%r12d, %r12d
	xorl	%r15d, %r15d
	xorl	%r13d, %r13d
	xorl	%eax, %eax
	xorl	%edi, %edi
	xorl	%esi, %esi
	movl	$0, -32(%rsp)
	movl	$0, -36(%rsp)
	movl	$0, -40(%rsp)
	movl	$0, -44(%rsp)
	movl	$0, -48(%rsp)
	movl	$0, -52(%rsp)
	movl	$0, -56(%rsp)
	xorl	%edx, %edx
	xorl	%ecx, %ecx
	xorl	%r8d, %r8d
	xorl	%r9d, %r9d
	xorl	%r10d, %r10d
	xorl	%r11d, %r11d
	.p2align	4
.LBB7_1:
	movl	%esi, -28(%rsp)
	movq	-16(%rsp), %rsi
	movzwl	(%rsi,%r12), %ebx
	movl	%edi, %esi
	movq	%rax, %rdi
	movl	%r13d, %eax
	movl	%r15d, %r13d
	movq	%r14, %r15
	movl	%ebp, %r14d
	movl	%ebx, %ebp
	andl	$1, %ebp
	addl	%ebp, %r11d
	movl	%r14d, %ebp
	movq	%r15, %r14
	movl	%r13d, %r15d
	movl	%eax, %r13d
	movq	%rdi, %rax
	movl	%esi, %edi
	movl	-28(%rsp), %esi
	andl	%ebx, %ebp
	orl	%ebx, %r13d
	xorl	%ebx, %r15d
	addq	%rbx, %rax
	btl	$1, %ebx
	adcl	$0, %r10d
	btl	$2, %ebx
	adcl	$0, %r9d
	btl	$3, %ebx
	adcl	$0, %r8d
	btl	$4, %ebx
	adcl	$0, %ecx
	btl	$5, %ebx
	adcl	$0, %edx
	btl	$6, %ebx
	adcl	$0, -56(%rsp)
	btl	$7, %ebx
	adcl	$0, -52(%rsp)
	btl	$8, %ebx
	adcl	$0, -48(%rsp)
	btl	$9, %ebx
	adcl	$0, -44(%rsp)
	btl	$10, %ebx
	adcl	$0, -40(%rsp)
	btl	$11, %ebx
	adcl	$0, -36(%rsp)
	btl	$12, %ebx
	adcl	$0, -32(%rsp)
	btl	$13, %ebx
	adcl	$0, %esi
	btl	$14, %ebx
	adcl	$0, %edi
	shrl	$15, %ebx
	addl	%ebx, %r14d
	addq	$2, %r12
	cmpq	%r12, -8(%rsp)
	jne	.LBB7_1
	movq	-24(%rsp), %rbx
	movl	%r11d, (%rbx)
	movl	%r10d, 4(%rbx)
	movl	%r9d, 8(%rbx)
	movl	%r8d, 12(%rbx)
	movl	%ecx, 16(%rbx)
	movl	%edx, 20(%rbx)
	movl	-56(%rsp), %ecx
	movl	%ecx, 24(%rbx)
	movl	-52(%rsp), %ecx
	movl	%ecx, 28(%rbx)
	movl	-48(%rsp), %ecx
	movl	%ecx, 32(%rbx)
	movl	-44(%rsp), %ecx
	movl	%ecx, 36(%rbx)
	movl	-40(%rsp), %ecx
	movl	%ecx, 40(%rbx)
	movl	-36(%rsp), %ecx
	movl	%ecx, 44(%rbx)
	movl	-32(%rsp), %ecx
	movl	%ecx, 48(%rbx)
	movl	%esi, 52(%rbx)
	movl	%edi, 56(%rbx)
	movl	%r14d, 60(%rbx)
	movq	%rax, 64(%rbx)
	movw	%bp, 72(%rbx)
	movw	%r13w, 74(%rbx)
	movw	%r15w, 76(%rbx)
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
.Lfunc_end7:
	.size	_RNvCskyhP8xI3kBj_12q25_bitplane13kernel_avx512, .Lfunc_end7-_RNvCskyhP8xI3kBj_12q25_bitplane13kernel_avx512
	.cfi_endproc

	.section	.rodata.cst16,"aM",@progbits,16
	.p2align	4, 0x0
.LCPI8_0:
	.long	1127219200
	.long	1160773632
	.long	0
	.long	0
.LCPI8_1:
	.quad	0x4330000000000000
	.quad	0x4530000000000000
	.section	.text._RNvCskyhP8xI3kBj_12q25_bitplane4scan,"ax",@progbits
	.globl	_RNvCskyhP8xI3kBj_12q25_bitplane4scan
	.prefalign	4, .Lfunc_end8, nop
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
	subq	$232, %rsp
	.cfi_def_cfa_offset 288
	.cfi_offset %rbx, -56
	.cfi_offset %r12, -48
	.cfi_offset %r13, -40
	.cfi_offset %r14, -32
	.cfi_offset %r15, -24
	.cfi_offset %rbp, -16
	movl	$42401, %eax
	cmpq	$24, %rdx
	jb	.LBB8_11
	movl	(%rsi), %r13d
	movl	$42402, %eax
	cmpq	$2097152, %r13
	ja	.LBB8_11
	movl	$42403, %eax
	cmpl	$64, 4(%rsi)
	jne	.LBB8_11
	movl	$42404, %eax
	cmpl	$0, 8(%rsi)
	jne	.LBB8_11
	movl	$42405, %eax
	cmpl	$0, 12(%rsi)
	jne	.LBB8_11
	movq	%rdx, %rcx
	leaq	(,%r13,2), %r8
	leal	126(%r8), %ebx
	andl	$16777088, %ebx
	addq	$-24, %rcx
	movl	$42406, %eax
	subq	%rbx, %rcx
	movq	%rcx, 216(%rsp)
	jb	.LBB8_11
	cmpq	%r8, %rbx
	jb	.LBB8_49
	movsd	16(%rsi), %xmm4
	je	.LBB8_12
	xorl	%ecx, %ecx
	movq	%r8, %rax
.LBB8_9:
	orw	24(%rsi,%rax), %cx
	addq	$2, %rax
	cmpq	%rax, %rbx
	jne	.LBB8_9
	movl	$42407, %eax
	testw	%cx, %cx
	je	.LBB8_12
.LBB8_11:
	movl	%eax, 4(%rdi)
	movl	$1, (%rdi)
.LBB8_48:
	movq	%rdi, %rax
	addq	$232, %rsp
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
.LBB8_12:
	.cfi_def_cfa_offset 288
	cmpl	$32, %r13d
	movq	%r13, 208(%rsp)
	jae	.LBB8_13
	xorps	%xmm0, %xmm0
	movaps	%xmm0, 112(%rsp)
	movaps	%xmm0, 96(%rsp)
	movaps	%xmm0, 80(%rsp)
	movaps	%xmm0, 64(%rsp)
	movl	$65535, 136(%rsp)
	movw	$0, 140(%rsp)
	movq	$0, 128(%rsp)
	testq	%r13, %r13
	je	.LBB8_44
	movw	$-1, %ax
	movl	%eax, 56(%rsp)
	xorl	%ecx, %ecx
	xorl	%eax, %eax
	movl	$0, 44(%rsp)
	movl	$0, 48(%rsp)
	movl	$0, 40(%rsp)
	movl	$0, 36(%rsp)
	movl	$0, 32(%rsp)
	movl	$0, 28(%rsp)
	movl	$0, 24(%rsp)
	movl	$0, 20(%rsp)
	movl	$0, 192(%rsp)
	movl	$0, 188(%rsp)
	movl	$0, 184(%rsp)
	movl	$0, 180(%rsp)
	movl	$0, 176(%rsp)
	movl	$0, 172(%rsp)
	movl	$0, 168(%rsp)
	movq	$0, 8(%rsp)
	movl	$0, 164(%rsp)
	movl	$0, 160(%rsp)
	movq	%r8, 152(%rsp)
	movq	%rbx, 200(%rsp)
.LBB8_23:
	movl	%eax, 196(%rsp)
	cmpq	%rcx, %rbx
	je	.LBB8_24
	movzbl	24(%rsi,%rcx), %ebx
	movzbl	25(%rsi,%rcx), %eax
	movl	%eax, %r8d
	shll	$8, %r8d
	orq	%rbx, %r8
	andl	%r8d, 56(%rsp)
	orl	%r8d, 160(%rsp)
	xorl	%r8d, 164(%rsp)
	movq	8(%rsp), %rdx
	addq	%r8, %rdx
	movq	%rdx, 8(%rsp)
	movl	%ebx, %r8d
	andl	$1, %r8d
	addl	%r8d, 168(%rsp)
	btl	$1, %ebx
	adcl	$0, 172(%rsp)
	btl	$2, %ebx
	adcl	$0, 176(%rsp)
	btl	$3, %ebx
	adcl	$0, 180(%rsp)
	btl	$4, %ebx
	adcl	$0, 184(%rsp)
	btl	$5, %ebx
	movl	188(%rsp), %r9d
	adcl	$0, %r9d
	btl	$6, %ebx
	movq	%rcx, 224(%rsp)
	movl	192(%rsp), %ecx
	adcl	$0, %ecx
	shrl	$7, %ebx
	movl	20(%rsp), %r14d
	addl	%ebx, %r14d
	movl	%eax, %r8d
	andl	$1, %r8d
	movl	24(%rsp), %r13d
	addl	%r8d, %r13d
	btl	$1, %eax
	movl	28(%rsp), %r12d
	adcl	$0, %r12d
	btl	$2, %eax
	movl	32(%rsp), %r15d
	adcl	$0, %r15d
	btl	$3, %eax
	movl	36(%rsp), %ebp
	adcl	$0, %ebp
	btl	$4, %eax
	movl	40(%rsp), %r11d
	adcl	$0, %r11d
	btl	$5, %eax
	movl	48(%rsp), %r10d
	adcl	$0, %r10d
	btl	$6, %eax
	movl	44(%rsp), %ebx
	adcl	$0, %ebx
	shrl	$7, %eax
	movl	196(%rsp), %edx
	addl	%eax, %edx
	movl	56(%rsp), %r8d
	movw	%r8w, 136(%rsp)
	movl	160(%rsp), %r8d
	movw	%r8w, 138(%rsp)
	movl	164(%rsp), %r8d
	movw	%r8w, 140(%rsp)
	movq	8(%rsp), %rax
	movq	%rax, 128(%rsp)
	movl	168(%rsp), %eax
	movl	%eax, 64(%rsp)
	movl	172(%rsp), %eax
	movl	%eax, 68(%rsp)
	movl	176(%rsp), %eax
	movl	%eax, 72(%rsp)
	movl	180(%rsp), %eax
	movl	%eax, 76(%rsp)
	movl	184(%rsp), %eax
	movl	%eax, 80(%rsp)
	movl	%r9d, 188(%rsp)
	movl	%r9d, 84(%rsp)
	movl	%ecx, 192(%rsp)
	movl	%ecx, 88(%rsp)
	movq	224(%rsp), %rcx
	movl	%r14d, 20(%rsp)
	movl	%r14d, 92(%rsp)
	movl	%r13d, 24(%rsp)
	movl	%r13d, 96(%rsp)
	movl	%r12d, 28(%rsp)
	movl	%r12d, 100(%rsp)
	movl	%r15d, 32(%rsp)
	movl	%r15d, 104(%rsp)
	movl	%ebp, 36(%rsp)
	movl	%ebp, 108(%rsp)
	movl	%r11d, 40(%rsp)
	movl	%r11d, 112(%rsp)
	movl	%r10d, 48(%rsp)
	movl	%r10d, 116(%rsp)
	movl	%ebx, 44(%rsp)
	movl	%ebx, 120(%rsp)
	movl	%edx, %eax
	movl	%edx, 124(%rsp)
	addq	$2, %rcx
	movq	152(%rsp), %r8
	cmpq	%rcx, %r8
	movq	200(%rsp), %rbx
	jne	.LBB8_23
	jmp	.LBB8_44
.LBB8_13:
	movq	%rsi, %rax
	addq	$24, %rax
	movq	%rax, 56(%rsp)
	testb	$1, %al
	jne	.LBB8_40
	movzbl	_RNvNvCskyhP8xI3kBj_12q25_bitplane7feature6CACHED.0(%rip), %ecx
	decb	%cl
	cmpb	$3, %cl
	jb	.LBB8_32
	movq	_RNvNtNtCs3Qv3aMegdv7_10std_detect6detect5cache5CACHE@GOTPCREL(%rip), %rbx
	movq	(%rbx), %rax
	testq	%rax, %rax
	je	.LBB8_16
	testl	$524288, %eax
	je	.LBB8_18
.LBB8_25:
	movq	(%rbx), %rax
	testq	%rax, %rax
	je	.LBB8_26
	testl	$8388608, %eax
	je	.LBB8_18
.LBB8_28:
	movq	(%rbx), %rax
	testq	%rax, %rax
	je	.LBB8_29
	movb	$2, %cl
	testl	$33554432, %eax
	jne	.LBB8_31
.LBB8_18:
	movq	(%rbx), %rax
	testq	%rax, %rax
	je	.LBB8_19
.LBB8_20:
	movzwl	%ax, %ecx
	shrl	$15, %ecx
.LBB8_31:
	leal	1(%rcx), %eax
	movb	%al, _RNvNvCskyhP8xI3kBj_12q25_bitplane7feature6CACHED.0(%rip)
.LBB8_32:
	cmpb	$1, %cl
	jbe	.LBB8_33
	leaq	64(%rsp), %rax
	movq	%rdi, %rbx
	movq	%rax, %rdi
	movq	56(%rsp), %rsi
	movq	%r13, %rdx
	movsd	%xmm4, 8(%rsp)
	callq	_RNvCskyhP8xI3kBj_12q25_bitplane13kernel_avx512
	jmp	.LBB8_38
.LBB8_40:
	movw	$-1, %ax
	movl	%eax, 40(%rsp)
	xorl	%r9d, %r9d
	xorl	%r15d, %r15d
	xorl	%esi, %esi
	xorl	%r13d, %r13d
	movl	$0, 44(%rsp)
	movl	$0, 48(%rsp)
	movl	$0, 32(%rsp)
	movl	$0, 24(%rsp)
	xorl	%eax, %eax
	movq	%r8, 152(%rsp)
	xorl	%r8d, %r8d
	xorl	%r10d, %r10d
	movl	$0, 36(%rsp)
	movl	$0, 28(%rsp)
	movl	$0, 20(%rsp)
	xorl	%ecx, %ecx
	xorl	%edx, %edx
	xorl	%r11d, %r11d
	xorl	%ebx, %ebx
	xorl	%ebp, %ebp
	xorl	%r14d, %r14d
.LBB8_41:
	movl	%r13d, 8(%rsp)
	movl	%esi, %r13d
	movq	56(%rsp), %rsi
	movzwl	(%rsi,%r15), %r12d
	movl	%r13d, %esi
	movl	%r12d, %r13d
	andl	$1, %r13d
	addl	%r13d, 24(%rsp)
	movl	8(%rsp), %r13d
	andl	%r12d, 40(%rsp)
	orl	%r12d, %r10d
	xorl	%r12d, %r8d
	addq	%r12, %rax
	btl	$1, %r12d
	adcl	$0, 32(%rsp)
	btl	$2, %r12d
	adcl	$0, %r14d
	btl	$3, %r12d
	adcl	$0, %ebp
	btl	$4, %r12d
	adcl	$0, %ebx
	btl	$5, %r12d
	adcl	$0, %r11d
	btl	$6, %r12d
	adcl	$0, %edx
	btl	$7, %r12d
	adcl	$0, %ecx
	btl	$8, %r12d
	adcl	$0, 20(%rsp)
	btl	$9, %r12d
	adcl	$0, 28(%rsp)
	btl	$10, %r12d
	adcl	$0, 36(%rsp)
	btl	$11, %r12d
	adcl	$0, %r9d
	btl	$12, %r12d
	adcl	$0, 48(%rsp)
	btl	$13, %r12d
	adcl	$0, 44(%rsp)
	btl	$14, %r12d
	adcl	$0, %r13d
	shrl	$15, %r12d
	addl	%r12d, %esi
	addq	$2, %r15
	cmpq	%r15, 152(%rsp)
	jne	.LBB8_41
	movl	40(%rsp), %r15d
	movw	%r15w, 136(%rsp)
	movw	%r10w, 138(%rsp)
	movw	%r8w, 140(%rsp)
	movq	%rax, 128(%rsp)
	movl	24(%rsp), %eax
	movl	%eax, 64(%rsp)
	movl	32(%rsp), %eax
	movl	%eax, 68(%rsp)
	movl	%r14d, 72(%rsp)
	movl	%ebp, 76(%rsp)
	movl	%ebx, 80(%rsp)
	movl	%r11d, 84(%rsp)
	movl	%edx, 88(%rsp)
	movl	%ecx, 92(%rsp)
	movl	20(%rsp), %eax
	movl	%eax, 96(%rsp)
	movl	28(%rsp), %eax
	movl	%eax, 100(%rsp)
	movl	36(%rsp), %eax
	movl	%eax, 104(%rsp)
	movl	%r9d, 108(%rsp)
	movl	48(%rsp), %eax
	movl	%eax, 112(%rsp)
	movl	44(%rsp), %eax
	movl	%eax, 116(%rsp)
	movl	%r13d, 120(%rsp)
	movl	%esi, 124(%rsp)
	jmp	.LBB8_44
.LBB8_33:
	jne	.LBB8_34
	leaq	64(%rsp), %rax
	movq	%rdi, %rbx
	movq	%rax, %rdi
	movq	56(%rsp), %rsi
	movq	%r13, %rdx
	movsd	%xmm4, 8(%rsp)
	callq	_RNvCskyhP8xI3kBj_12q25_bitplane11kernel_avx2
.LBB8_38:
	movsd	8(%rsp), %xmm4
	movq	%rbx, %rdi
	jmp	.LBB8_44
.LBB8_34:
	xorl	%r9d, %r9d
	movw	$-1, %r13w
	xorl	%r12d, %r12d
	xorl	%eax, %eax
	movl	$0, 44(%rsp)
	movq	$0, 48(%rsp)
	movl	$0, 40(%rsp)
	movl	$0, 36(%rsp)
	movl	$0, 32(%rsp)
	movl	$0, 28(%rsp)
	movl	$0, 24(%rsp)
	movl	$0, 20(%rsp)
	xorl	%esi, %esi
	xorl	%ecx, %ecx
	movq	%r8, 152(%rsp)
	xorl	%r8d, %r8d
	xorl	%edx, %edx
	xorl	%r10d, %r10d
	xorl	%r11d, %r11d
	xorl	%ebx, %ebx
	xorl	%ebp, %ebp
	xorl	%r14d, %r14d
.LBB8_35:
	movl	%eax, 8(%rsp)
	movq	56(%rsp), %rax
	movzwl	(%rax,%r12), %r15d
	movl	%r13d, %eax
	movl	%r15d, %r13d
	andl	$1, %r13d
	addl	%r13d, %r14d
	movl	%eax, %r13d
	movl	8(%rsp), %eax
	andl	%r15d, %r13d
	orl	%r15d, 44(%rsp)
	xorl	%r15d, %eax
	addq	%r15, 48(%rsp)
	btl	$1, %r15d
	adcl	$0, %ebp
	btl	$2, %r15d
	adcl	$0, %ebx
	btl	$3, %r15d
	adcl	$0, %r11d
	btl	$4, %r15d
	adcl	$0, %r10d
	btl	$5, %r15d
	adcl	$0, %edx
	btl	$6, %r15d
	adcl	$0, %r8d
	btl	$7, %r15d
	adcl	$0, %ecx
	btl	$8, %r15d
	adcl	$0, %esi
	btl	$9, %r15d
	adcl	$0, 20(%rsp)
	btl	$10, %r15d
	adcl	$0, 24(%rsp)
	btl	$11, %r15d
	adcl	$0, 28(%rsp)
	btl	$12, %r15d
	adcl	$0, 32(%rsp)
	btl	$13, %r15d
	adcl	$0, 36(%rsp)
	btl	$14, %r15d
	adcl	$0, 40(%rsp)
	shrl	$15, %r15d
	addl	%r15d, %r9d
	addq	$2, %r12
	cmpq	%r12, 152(%rsp)
	jne	.LBB8_35
	movl	%r14d, 64(%rsp)
	movl	%ebp, 68(%rsp)
	movl	%ebx, 72(%rsp)
	movl	%r11d, 76(%rsp)
	movl	%r10d, 80(%rsp)
	movl	%edx, 84(%rsp)
	movl	%r8d, 88(%rsp)
	movl	%ecx, 92(%rsp)
	movl	%esi, 96(%rsp)
	movl	20(%rsp), %ecx
	movl	%ecx, 100(%rsp)
	movl	24(%rsp), %ecx
	movl	%ecx, 104(%rsp)
	movl	28(%rsp), %ecx
	movl	%ecx, 108(%rsp)
	movl	32(%rsp), %ecx
	movl	%ecx, 112(%rsp)
	movl	36(%rsp), %ecx
	movl	%ecx, 116(%rsp)
	movl	40(%rsp), %ecx
	movl	%ecx, 120(%rsp)
	movl	%r9d, 124(%rsp)
	movq	48(%rsp), %rcx
	movq	%rcx, 128(%rsp)
	movw	%r13w, 136(%rsp)
	movl	44(%rsp), %ecx
	movw	%cx, 138(%rsp)
	movw	%ax, 140(%rsp)
.LBB8_44:
	movq	208(%rsp), %r8
	testq	%r8, %r8
	je	.LBB8_45
	movzwl	136(%rsp), %eax
	movzwl	138(%rsp), %ecx
	movzwl	140(%rsp), %esi
	jmp	.LBB8_47
.LBB8_45:
	xorl	%eax, %eax
	xorl	%ecx, %ecx
	xorl	%esi, %esi
.LBB8_47:
	movaps	64(%rsp), %xmm0
	movaps	80(%rsp), %xmm1
	movaps	96(%rsp), %xmm2
	movaps	112(%rsp), %xmm3
	movups	%xmm3, 56(%rdi)
	movups	%xmm2, 40(%rdi)
	movups	%xmm1, 24(%rdi)
	movsd	128(%rsp), %xmm1
	unpcklps	.LCPI8_0(%rip), %xmm1
	subpd	.LCPI8_1(%rip), %xmm1
	movups	%xmm0, 8(%rdi)
	movapd	%xmm1, %xmm0
	unpckhpd	%xmm1, %xmm0
	addsd	%xmm1, %xmm0
	mulsd	%xmm0, %xmm4
	movq	%r8, 72(%rdi)
	movsd	%xmm4, 80(%rdi)
	movq	216(%rsp), %rdx
	movq	%rdx, 88(%rdi)
	movw	%ax, 96(%rdi)
	movw	%cx, 98(%rdi)
	movw	%si, 100(%rdi)
	movl	$0, (%rdi)
	jmp	.LBB8_48
.LBB8_49:
	leaq	.Lanon.018525ea3beeec2ca03800942432850e.1(%rip), %rcx
	movq	%r8, %rdi
	movq	%rbx, %rsi
	movq	%rbx, %rdx
	callq	*_RNvNtNtCskADBYZwJmSU_4core5slice5index16slice_index_fail@GOTPCREL(%rip)
.LBB8_16:
	movq	%rdi, %r14
	movsd	%xmm4, 8(%rsp)
	movq	%r8, %rbp
	callq	*_RNvNtNtCs3Qv3aMegdv7_10std_detect6detect5cache21detect_and_initialize@GOTPCREL(%rip)
	movq	%rbp, %r8
	movsd	8(%rsp), %xmm4
	movq	%r14, %rdi
	testl	$524288, %eax
	jne	.LBB8_25
	jmp	.LBB8_18
.LBB8_19:
	movq	%rdi, %rbx
	movsd	%xmm4, 8(%rsp)
	movq	%r8, %r12
	callq	*_RNvNtNtCs3Qv3aMegdv7_10std_detect6detect5cache21detect_and_initialize@GOTPCREL(%rip)
	movq	%r12, %r8
	movsd	8(%rsp), %xmm4
	movq	%rbx, %rdi
	jmp	.LBB8_20
.LBB8_26:
	movq	%rdi, %r14
	movsd	%xmm4, 8(%rsp)
	movq	%r8, %rbp
	callq	*_RNvNtNtCs3Qv3aMegdv7_10std_detect6detect5cache21detect_and_initialize@GOTPCREL(%rip)
	movq	%rbp, %r8
	movsd	8(%rsp), %xmm4
	movq	%r14, %rdi
	testl	$8388608, %eax
	jne	.LBB8_28
	jmp	.LBB8_18
.LBB8_29:
	movq	%rdi, %r14
	movsd	%xmm4, 8(%rsp)
	movq	%r8, %rbp
	callq	*_RNvNtNtCs3Qv3aMegdv7_10std_detect6detect5cache21detect_and_initialize@GOTPCREL(%rip)
	movq	%rbp, %r8
	movsd	8(%rsp), %xmm4
	movq	%r14, %rdi
	movb	$2, %cl
	testl	$33554432, %eax
	je	.LBB8_18
	jmp	.LBB8_31
.LBB8_24:
	leaq	.Lanon.018525ea3beeec2ca03800942432850e.10(%rip), %rdx
	movq	%rcx, %rdi
	movq	200(%rsp), %rsi
	callq	*_RNvNtCskADBYZwJmSU_4core9panicking18panic_bounds_check@GOTPCREL(%rip)
.Lfunc_end8:
	.size	_RNvCskyhP8xI3kBj_12q25_bitplane4scan, .Lfunc_end8-_RNvCskyhP8xI3kBj_12q25_bitplane4scan
	.cfi_endproc

	.section	.rodata.cst16,"aM",@progbits,16
	.p2align	4, 0x0
.LCPI9_0:
	.quad	0x7fffffffffffffff
	.quad	0x7fffffffffffffff
	.section	.text._RNvCskyhP8xI3kBj_12q25_bitplane8baseline,"ax",@progbits
	.globl	_RNvCskyhP8xI3kBj_12q25_bitplane8baseline
	.prefalign	4, .Lfunc_end9, nop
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
	subq	$280, %rsp
	.cfi_def_cfa_offset 336
	.cfi_offset %rbx, -56
	.cfi_offset %r12, -48
	.cfi_offset %r13, -40
	.cfi_offset %r14, -32
	.cfi_offset %r15, -24
	.cfi_offset %rbp, -16
	movl	$42401, %eax
	cmpq	$24, %rdx
	jb	.LBB9_11
	movq	%rdx, %r15
	movq	%rsi, %rbx
	movl	(%rsi), %edx
	movl	$42402, %eax
	cmpq	$2097152, %rdx
	ja	.LBB9_11
	movl	$42403, %eax
	cmpl	$64, 4(%rbx)
	jne	.LBB9_11
	movl	$42404, %eax
	cmpl	$0, 8(%rbx)
	jne	.LBB9_11
	movl	$42405, %eax
	cmpl	$0, 12(%rbx)
	jne	.LBB9_11
	leaq	(%rdx,%rdx), %r12
	leal	126(%r12), %ebp
	andl	$16777088, %ebp
	addq	$-24, %r15
	movl	$42406, %eax
	subq	%rbp, %r15
	jb	.LBB9_11
	cmpq	%r12, %rbp
	jb	.LBB9_188
	movsd	16(%rbx), %xmm0
	movsd	%xmm0, 272(%rsp)
	je	.LBB9_13
	xorl	%ecx, %ecx
	movq	%r12, %rax
.LBB9_9:
	orw	24(%rbx,%rax), %cx
	addq	$2, %rax
	cmpq	%rax, %rbp
	jne	.LBB9_9
	movl	$42407, %eax
	testw	%cx, %cx
	je	.LBB9_13
.LBB9_11:
	movl	%eax, 4(%rdi)
	movl	$1, (%rdi)
.LBB9_12:
	movq	%rdi, %rax
	addq	$280, %rsp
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
.LBB9_13:
	.cfi_def_cfa_offset 336
	testq	%rdx, %rdx
	movq	%rdx, 112(%rsp)
	movq	%r12, 72(%rsp)
	movq	%rdi, 264(%rsp)
	movq	%r15, 256(%rsp)
	je	.LBB9_25
	callq	*_RNvCs5fGHjzWXRav_7___rustc35___rust_no_alloc_shim_is_unstable_v2@GOTPCREL(%rip)
	movq	%r12, %rdi
	callq	*malloc@GOTPCREL(%rip)
	testq	%rax, %rax
	je	.LBB9_236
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
	jle	.LBB9_17
	movq	%r14, (%rax)
.LBB9_17:
	movq	%r12, 128(%rsp)
	movq	%r13, 136(%rsp)
	movq	$0, 144(%rsp)
	xorl	%r14d, %r14d
	leaq	.Lanon.018525ea3beeec2ca03800942432850e.8(%rip), %rax
	movq	%rax, 16(%rsp)
	movq	_RNvMs4_NtCsgFX3jaOk65H_5alloc7raw_vecINtB5_6RawVechE8grow_oneB7_@GOTPCREL(%rip), %r15
	jmp	.LBB9_19
.LBB9_18:
	movq	136(%rsp), %rax
	movb	%r12b, 1(%rax,%r14)
	addq	$2, %r14
	incq	%r13
	movq	%r13, 144(%rsp)
	cmpq	%r14, 72(%rsp)
	movq	%r13, %r14
	je	.LBB9_26
.LBB9_19:
	cmpq	%r14, %rbp
	je	.LBB9_193
	movzbl	24(%rbx,%r14), %r12d
	cmpq	128(%rsp), %r14
	jne	.LBB9_22
.Ltmp0:
	leaq	128(%rsp), %rdi
	callq	*%r15
.Ltmp1:
.LBB9_22:
	movq	136(%rsp), %rax
	movb	%r12b, (%rax,%r14)
	leaq	1(%r14), %r13
	movq	%r13, 144(%rsp)
	cmpq	%r14, %rbp
	je	.LBB9_194
	movzbl	25(%rbx,%r14), %r12d
	cmpq	128(%rsp), %r13
	jne	.LBB9_18
.Ltmp2:
	leaq	128(%rsp), %rdi
	callq	*%r15
.Ltmp3:
	jmp	.LBB9_18
.LBB9_25:
	movq	%r12, 128(%rsp)
	movq	$1, 136(%rsp)
	movq	$0, 144(%rsp)
.LBB9_26:
	callq	*_RNvCs5fGHjzWXRav_7___rustc35___rust_no_alloc_shim_is_unstable_v2@GOTPCREL(%rip)
	movl	$384, %r14d
	movl	$384, %edi
	callq	*malloc@GOTPCREL(%rip)
	testq	%rax, %rax
	je	.LBB9_234
	movq	%rax, %rbx
	data16
	leaq	_RNvNCNKNvCskyhP8xI3kBj_12q25_bitplane6ALLOCS0s_023___RUST_STD_INTERNAL_VAL@TLSGD(%rip), %rdi
	data16
	data16
	rex64
	callq	__tls_get_addr@PLT
	movq	%rax, 104(%rsp)
	incq	(%rax)
	data16
	leaq	_RNvNCNKNvCskyhP8xI3kBj_12q25_bitplane4LIVE0s_023___RUST_STD_INTERNAL_VAL@TLSGD(%rip), %rdi
	data16
	data16
	rex64
	callq	__tls_get_addr@PLT
	addq	(%rax), %r14
	movq	%rax, 24(%rsp)
	movq	%r14, (%rax)
	data16
	leaq	_RNvNCNKNvCskyhP8xI3kBj_12q25_bitplane4PEAK0s_023___RUST_STD_INTERNAL_VAL@TLSGD(%rip), %rdi
	data16
	data16
	rex64
	callq	__tls_get_addr@PLT
	movq	%rax, 16(%rsp)
	cmpq	(%rax), %r14
	movq	112(%rsp), %r12
	jle	.LBB9_29
	movq	16(%rsp), %rax
	movq	%r14, (%rax)
.LBB9_29:
	movq	$16, 40(%rsp)
	movq	%rbx, 48(%rsp)
	movq	$0, 56(%rsp)
	movl	$16, %ebp
	xorl	%r15d, %r15d
	leaq	40(%rsp), %rbx
	movq	_RNvMs4_NtCsgFX3jaOk65H_5alloc7raw_vecINtB5_6RawVecINtNtB7_3vec3VechEE8grow_oneCs8ZKwes1zzDd_3std@GOTPCREL(%rip), %r14
	jmp	.LBB9_31
.LBB9_37:
.Ltmp7:
	movq	%rbx, %rdi
	callq	*%r14
.Ltmp8:
.LBB9_30:
	movq	48(%rsp), %rax
	leaq	(%r15,%r15,2), %rcx
	movq	%r12, (%rax,%rcx,8)
	movq	%r13, 8(%rax,%rcx,8)
	movq	$0, 16(%rax,%rcx,8)
	incq	%r15
	movq	%r15, 56(%rsp)
	decl	%ebp
	je	.LBB9_38
.LBB9_31:
	testl	%r12d, %r12d
	je	.LBB9_36
	callq	*_RNvCs5fGHjzWXRav_7___rustc35___rust_no_alloc_shim_is_unstable_v2@GOTPCREL(%rip)
	movq	%r12, %rdi
	callq	*malloc@GOTPCREL(%rip)
	testq	%rax, %rax
	je	.LBB9_191
	movq	%rax, %r13
	movq	104(%rsp), %rax
	incq	(%rax)
	movq	24(%rsp), %rcx
	movq	(%rcx), %rax
	addq	%r12, %rax
	movq	%rax, (%rcx)
	movq	16(%rsp), %rcx
	cmpq	(%rcx), %rax
	jle	.LBB9_35
	movq	16(%rsp), %rcx
	movq	%rax, (%rcx)
.LBB9_35:
	movq	56(%rsp), %r15
	cmpq	40(%rsp), %r15
	jne	.LBB9_30
	jmp	.LBB9_37
.LBB9_36:
	movl	$1, %r13d
	cmpq	40(%rsp), %r15
	jne	.LBB9_30
	jmp	.LBB9_37
.LBB9_38:
	testl	%r12d, %r12d
	je	.LBB9_135
	leaq	.Lanon.018525ea3beeec2ca03800942432850e.6(%rip), %rax
	movq	%rax, (%rsp)
	xorl	%ebp, %ebp
	jmp	.LBB9_41
.LBB9_40:
	shrb	$7, %r13b
	movq	368(%rbx), %rax
	movb	%r13b, (%rax,%r14)
	incq	%r14
	movq	%r14, 376(%rbx)
	addq	$2, %rbp
	leaq	(%r12,%r12), %rax
	cmpq	%rbp, %rax
	je	.LBB9_91
.LBB9_41:
	movq	144(%rsp), %rsi
	cmpq	%rsi, %rbp
	jae	.LBB9_207
	leaq	1(%rbp), %rdi
	cmpq	%rsi, %rdi
	jae	.LBB9_206
	cmpq	$0, 56(%rsp)
	je	.LBB9_196
	movq	136(%rsp), %rax
	movzbl	(%rbp,%rax), %r15d
	movzbl	1(%rax,%rbp), %r13d
	movq	48(%rsp), %rbx
	movq	16(%rbx), %r14
	cmpq	(%rbx), %r14
	jne	.LBB9_46
.Ltmp10:
	movq	%rbx, %rdi
	callq	*_RNvMs4_NtCsgFX3jaOk65H_5alloc7raw_vecINtB5_6RawVechE8grow_oneB7_@GOTPCREL(%rip)
.Ltmp11:
.LBB9_46:
	movl	%r15d, %eax
	andb	$1, %al
	movq	8(%rbx), %rcx
	movb	%al, (%rcx,%r14)
	incq	%r14
	movq	%r14, 16(%rbx)
	movq	56(%rsp), %rsi
	cmpq	$9, %rsi
	jb	.LBB9_205
	movq	48(%rsp), %rbx
	movq	208(%rbx), %r14
	cmpq	192(%rbx), %r14
	jne	.LBB9_49
.Ltmp12:
	leaq	192(%rbx), %rdi
	callq	*_RNvMs4_NtCsgFX3jaOk65H_5alloc7raw_vecINtB5_6RawVechE8grow_oneB7_@GOTPCREL(%rip)
.Ltmp13:
.LBB9_49:
	movl	%r13d, %eax
	andb	$1, %al
	movq	200(%rbx), %rcx
	movb	%al, (%rcx,%r14)
	incq	%r14
	movq	%r14, 208(%rbx)
	movq	56(%rsp), %rsi
	cmpq	$2, %rsi
	jb	.LBB9_204
	movq	48(%rsp), %rbx
	movq	40(%rbx), %r14
	cmpq	24(%rbx), %r14
	jne	.LBB9_52
.Ltmp14:
	leaq	24(%rbx), %rdi
	callq	*_RNvMs4_NtCsgFX3jaOk65H_5alloc7raw_vecINtB5_6RawVechE8grow_oneB7_@GOTPCREL(%rip)
.Ltmp15:
.LBB9_52:
	movl	%r15d, %eax
	shrb	%al
	andb	$1, %al
	movq	32(%rbx), %rcx
	movb	%al, (%rcx,%r14)
	incq	%r14
	movq	%r14, 40(%rbx)
	movq	56(%rsp), %rsi
	cmpq	$10, %rsi
	jb	.LBB9_203
	movq	48(%rsp), %rbx
	movq	232(%rbx), %r14
	cmpq	216(%rbx), %r14
	jne	.LBB9_55
.Ltmp16:
	leaq	216(%rbx), %rdi
	callq	*_RNvMs4_NtCsgFX3jaOk65H_5alloc7raw_vecINtB5_6RawVechE8grow_oneB7_@GOTPCREL(%rip)
.Ltmp17:
.LBB9_55:
	movl	%r13d, %eax
	shrb	%al
	andb	$1, %al
	movq	224(%rbx), %rcx
	movb	%al, (%rcx,%r14)
	incq	%r14
	movq	%r14, 232(%rbx)
	movq	56(%rsp), %rsi
	cmpq	$3, %rsi
	jb	.LBB9_202
	movq	48(%rsp), %rbx
	movq	64(%rbx), %r14
	cmpq	48(%rbx), %r14
	jne	.LBB9_58
.Ltmp18:
	leaq	48(%rbx), %rdi
	callq	*_RNvMs4_NtCsgFX3jaOk65H_5alloc7raw_vecINtB5_6RawVechE8grow_oneB7_@GOTPCREL(%rip)
.Ltmp19:
.LBB9_58:
	movl	%r15d, %eax
	shrb	$2, %al
	andb	$1, %al
	movq	56(%rbx), %rcx
	movb	%al, (%rcx,%r14)
	incq	%r14
	movq	%r14, 64(%rbx)
	movq	56(%rsp), %rsi
	cmpq	$11, %rsi
	jb	.LBB9_201
	movq	48(%rsp), %rbx
	movq	256(%rbx), %r14
	cmpq	240(%rbx), %r14
	jne	.LBB9_61
.Ltmp20:
	leaq	240(%rbx), %rdi
	callq	*_RNvMs4_NtCsgFX3jaOk65H_5alloc7raw_vecINtB5_6RawVechE8grow_oneB7_@GOTPCREL(%rip)
.Ltmp21:
.LBB9_61:
	movl	%r13d, %eax
	shrb	$2, %al
	andb	$1, %al
	movq	248(%rbx), %rcx
	movb	%al, (%rcx,%r14)
	incq	%r14
	movq	%r14, 256(%rbx)
	movq	56(%rsp), %rsi
	cmpq	$4, %rsi
	jb	.LBB9_200
	movq	48(%rsp), %rbx
	movq	88(%rbx), %r14
	cmpq	72(%rbx), %r14
	jne	.LBB9_64
.Ltmp22:
	leaq	72(%rbx), %rdi
	callq	*_RNvMs4_NtCsgFX3jaOk65H_5alloc7raw_vecINtB5_6RawVechE8grow_oneB7_@GOTPCREL(%rip)
.Ltmp23:
.LBB9_64:
	movl	%r15d, %eax
	shrb	$3, %al
	andb	$1, %al
	movq	80(%rbx), %rcx
	movb	%al, (%rcx,%r14)
	incq	%r14
	movq	%r14, 88(%rbx)
	movq	56(%rsp), %rsi
	cmpq	$12, %rsi
	jb	.LBB9_199
	movq	48(%rsp), %rbx
	movq	280(%rbx), %r14
	cmpq	264(%rbx), %r14
	jne	.LBB9_67
.Ltmp24:
	leaq	264(%rbx), %rdi
	callq	*_RNvMs4_NtCsgFX3jaOk65H_5alloc7raw_vecINtB5_6RawVechE8grow_oneB7_@GOTPCREL(%rip)
.Ltmp25:
.LBB9_67:
	movl	%r13d, %eax
	shrb	$3, %al
	andb	$1, %al
	movq	272(%rbx), %rcx
	movb	%al, (%rcx,%r14)
	incq	%r14
	movq	%r14, 280(%rbx)
	movq	56(%rsp), %rsi
	cmpq	$5, %rsi
	jb	.LBB9_198
	movq	48(%rsp), %rbx
	movq	112(%rbx), %r14
	cmpq	96(%rbx), %r14
	jne	.LBB9_70
.Ltmp26:
	leaq	96(%rbx), %rdi
	callq	*_RNvMs4_NtCsgFX3jaOk65H_5alloc7raw_vecINtB5_6RawVechE8grow_oneB7_@GOTPCREL(%rip)
.Ltmp27:
.LBB9_70:
	movl	%r15d, %eax
	shrb	$4, %al
	andb	$1, %al
	movq	104(%rbx), %rcx
	movb	%al, (%rcx,%r14)
	incq	%r14
	movq	%r14, 112(%rbx)
	movq	56(%rsp), %rsi
	cmpq	$13, %rsi
	jb	.LBB9_197
	movq	48(%rsp), %rbx
	movq	304(%rbx), %r14
	cmpq	288(%rbx), %r14
	jne	.LBB9_73
.Ltmp28:
	leaq	288(%rbx), %rdi
	callq	*_RNvMs4_NtCsgFX3jaOk65H_5alloc7raw_vecINtB5_6RawVechE8grow_oneB7_@GOTPCREL(%rip)
.Ltmp29:
.LBB9_73:
	movl	%r13d, %eax
	shrb	$4, %al
	andb	$1, %al
	movq	296(%rbx), %rcx
	movb	%al, (%rcx,%r14)
	incq	%r14
	movq	%r14, 304(%rbx)
	movq	56(%rsp), %rsi
	cmpq	$6, %rsi
	jb	.LBB9_216
	movq	48(%rsp), %rbx
	movq	136(%rbx), %r14
	cmpq	120(%rbx), %r14
	jne	.LBB9_76
.Ltmp30:
	leaq	120(%rbx), %rdi
	callq	*_RNvMs4_NtCsgFX3jaOk65H_5alloc7raw_vecINtB5_6RawVechE8grow_oneB7_@GOTPCREL(%rip)
.Ltmp31:
.LBB9_76:
	movl	%r15d, %eax
	shrb	$5, %al
	andb	$1, %al
	movq	128(%rbx), %rcx
	movb	%al, (%rcx,%r14)
	incq	%r14
	movq	%r14, 136(%rbx)
	movq	56(%rsp), %rsi
	cmpq	$14, %rsi
	jb	.LBB9_212
	movq	48(%rsp), %rbx
	movq	328(%rbx), %r14
	cmpq	312(%rbx), %r14
	jne	.LBB9_79
.Ltmp32:
	leaq	312(%rbx), %rdi
	callq	*_RNvMs4_NtCsgFX3jaOk65H_5alloc7raw_vecINtB5_6RawVechE8grow_oneB7_@GOTPCREL(%rip)
.Ltmp33:
.LBB9_79:
	movl	%r13d, %eax
	shrb	$5, %al
	andb	$1, %al
	movq	320(%rbx), %rcx
	movb	%al, (%rcx,%r14)
	incq	%r14
	movq	%r14, 328(%rbx)
	movq	56(%rsp), %rsi
	cmpq	$7, %rsi
	jb	.LBB9_211
	movq	48(%rsp), %rbx
	movq	160(%rbx), %r14
	cmpq	144(%rbx), %r14
	jne	.LBB9_82
.Ltmp34:
	leaq	144(%rbx), %rdi
	callq	*_RNvMs4_NtCsgFX3jaOk65H_5alloc7raw_vecINtB5_6RawVechE8grow_oneB7_@GOTPCREL(%rip)
.Ltmp35:
.LBB9_82:
	movl	%r15d, %eax
	shrb	$6, %al
	andb	$1, %al
	movq	152(%rbx), %rcx
	movb	%al, (%rcx,%r14)
	incq	%r14
	movq	%r14, 160(%rbx)
	movq	56(%rsp), %rsi
	cmpq	$15, %rsi
	jb	.LBB9_210
	movq	48(%rsp), %rbx
	movq	352(%rbx), %r14
	cmpq	336(%rbx), %r14
	jne	.LBB9_85
.Ltmp36:
	leaq	336(%rbx), %rdi
	callq	*_RNvMs4_NtCsgFX3jaOk65H_5alloc7raw_vecINtB5_6RawVechE8grow_oneB7_@GOTPCREL(%rip)
.Ltmp37:
.LBB9_85:
	movl	%r13d, %eax
	shrb	$6, %al
	andb	$1, %al
	movq	344(%rbx), %rcx
	movb	%al, (%rcx,%r14)
	incq	%r14
	movq	%r14, 352(%rbx)
	movq	56(%rsp), %rsi
	cmpq	$8, %rsi
	jb	.LBB9_209
	movq	48(%rsp), %rbx
	movq	184(%rbx), %r14
	cmpq	168(%rbx), %r14
	jne	.LBB9_88
.Ltmp38:
	leaq	168(%rbx), %rdi
	callq	*_RNvMs4_NtCsgFX3jaOk65H_5alloc7raw_vecINtB5_6RawVechE8grow_oneB7_@GOTPCREL(%rip)
.Ltmp39:
.LBB9_88:
	shrb	$7, %r15b
	movq	176(%rbx), %rax
	movb	%r15b, (%rax,%r14)
	incq	%r14
	movq	%r14, 184(%rbx)
	movq	56(%rsp), %rsi
	cmpq	$16, %rsi
	jb	.LBB9_208
	movq	48(%rsp), %rbx
	movq	376(%rbx), %r14
	cmpq	360(%rbx), %r14
	jne	.LBB9_40
.Ltmp40:
	leaq	360(%rbx), %rdi
	callq	*_RNvMs4_NtCsgFX3jaOk65H_5alloc7raw_vecINtB5_6RawVechE8grow_oneB7_@GOTPCREL(%rip)
.Ltmp41:
	jmp	.LBB9_40
.LBB9_91:
	callq	*_RNvCs5fGHjzWXRav_7___rustc35___rust_no_alloc_shim_is_unstable_v2@GOTPCREL(%rip)
	movq	72(%rsp), %rbx
	movq	%rbx, %rdi
	callq	*malloc@GOTPCREL(%rip)
	testq	%rax, %rax
	je	.LBB9_237
	movq	104(%rsp), %rcx
	incq	(%rcx)
	movq	24(%rsp), %rcx
	addq	(%rcx), %rbx
	movq	%rbx, (%rcx)
	movq	16(%rsp), %rcx
	cmpq	(%rcx), %rbx
	jle	.LBB9_94
	movq	16(%rsp), %rcx
	movq	%rbx, (%rcx)
.LBB9_94:
	movq	%r12, 200(%rsp)
	movq	%rax, 208(%rsp)
	movq	$0, 216(%rsp)
	leaq	.Lanon.018525ea3beeec2ca03800942432850e.2(%rip), %rcx
	movq	%rcx, 8(%rsp)
	xorl	%r13d, %r13d
	jmp	.LBB9_96
.LBB9_95:
	addl	%ebx, %ebx
	movzwl	224(%rsp), %ecx
	orl	%ebx, %ecx
	shll	$2, %r12d
	movzwl	%cx, %ecx
	orl	%r12d, %ecx
	movl	68(%rsp), %edx
	shll	$3, %edx
	movzwl	%cx, %ecx
	orl	%edx, %ecx
	movl	88(%rsp), %edx
	shll	$4, %edx
	movzwl	%cx, %ecx
	orl	%edx, %ecx
	movl	92(%rsp), %edx
	shll	$5, %edx
	movzwl	%cx, %ecx
	orl	%edx, %ecx
	movl	80(%rsp), %edx
	shll	$6, %edx
	movzwl	%cx, %ecx
	orl	%edx, %ecx
	movl	84(%rsp), %edx
	shll	$7, %edx
	movzwl	%cx, %ecx
	orl	%edx, %ecx
	movl	120(%rsp), %edx
	shll	$8, %edx
	movzwl	%cx, %ecx
	orl	%edx, %ecx
	shll	$9, %r15d
	orl	%ecx, %r15d
	shll	$10, %ebp
	orl	%r15d, %ebp
	shll	$11, %r14d
	orl	%ebp, %r14d
	movl	36(%rsp), %edx
	shll	$12, %edx
	orl	%r14d, %edx
	movl	96(%rsp), %ecx
	shll	$13, %ecx
	orl	%edx, %ecx
	movl	(%rsp), %edx
	shll	$14, %edx
	orl	%ecx, %edx
	movl	72(%rsp), %ecx
	shll	$15, %ecx
	orl	%edx, %ecx
	movw	%cx, (%rax,%r13,2)
	incq	%r13
	movq	%r13, 216(%rsp)
	movq	112(%rsp), %rcx
	cmpq	%r13, %rcx
	je	.LBB9_131
.LBB9_96:
	movq	56(%rsp), %rdx
	testq	%rdx, %rdx
	je	.LBB9_221
	movq	48(%rsp), %rcx
	movq	16(%rcx), %rsi
	cmpq	%rsi, %r13
	jae	.LBB9_189
	cmpq	$1, %rdx
	je	.LBB9_222
	movq	40(%rcx), %rsi
	cmpq	%rsi, %r13
	jae	.LBB9_189
	cmpq	$2, %rdx
	je	.LBB9_218
	movq	64(%rcx), %rsi
	cmpq	%rsi, %r13
	jae	.LBB9_189
	cmpq	$3, %rdx
	je	.LBB9_219
	movq	88(%rcx), %rsi
	cmpq	%rsi, %r13
	jae	.LBB9_189
	cmpq	$4, %rdx
	je	.LBB9_217
	movq	112(%rcx), %rsi
	cmpq	%rsi, %r13
	jae	.LBB9_189
	cmpq	$5, %rdx
	je	.LBB9_223
	movq	136(%rcx), %rsi
	cmpq	%rsi, %r13
	jae	.LBB9_189
	cmpq	$6, %rdx
	je	.LBB9_224
	movq	160(%rcx), %rsi
	cmpq	%rsi, %r13
	jae	.LBB9_189
	cmpq	$7, %rdx
	je	.LBB9_220
	movq	184(%rcx), %rsi
	cmpq	%rsi, %r13
	jae	.LBB9_189
	cmpq	$8, %rdx
	je	.LBB9_225
	movq	208(%rcx), %rsi
	cmpq	%rsi, %r13
	jae	.LBB9_189
	cmpq	$9, %rdx
	je	.LBB9_226
	movq	232(%rcx), %rsi
	cmpq	%rsi, %r13
	jae	.LBB9_189
	cmpq	$10, %rdx
	je	.LBB9_227
	movq	256(%rcx), %rsi
	cmpq	%rsi, %r13
	jae	.LBB9_189
	cmpq	$11, %rdx
	je	.LBB9_228
	movq	280(%rcx), %rsi
	cmpq	%rsi, %r13
	jae	.LBB9_189
	cmpq	$12, %rdx
	je	.LBB9_229
	movq	304(%rcx), %rsi
	cmpq	%rsi, %r13
	jae	.LBB9_189
	cmpq	$13, %rdx
	je	.LBB9_230
	movq	328(%rcx), %rsi
	cmpq	%rsi, %r13
	jae	.LBB9_189
	cmpq	$14, %rdx
	je	.LBB9_232
	movq	352(%rcx), %rsi
	cmpq	%rsi, %r13
	jae	.LBB9_189
	cmpq	$15, %rdx
	je	.LBB9_231
	movq	376(%rcx), %rsi
	cmpq	%rsi, %r13
	jae	.LBB9_189
	movq	8(%rcx), %rdx
	movzbl	(%rdx,%r13), %edx
	movl	%edx, 224(%rsp)
	movq	32(%rcx), %rdx
	movzbl	(%rdx,%r13), %ebx
	movq	56(%rcx), %rdx
	movzbl	(%rdx,%r13), %r12d
	movq	80(%rcx), %rdx
	movzbl	(%rdx,%r13), %edx
	movl	%edx, 68(%rsp)
	movq	104(%rcx), %rdx
	movzbl	(%rdx,%r13), %edx
	movl	%edx, 88(%rsp)
	movq	128(%rcx), %rdx
	movzbl	(%rdx,%r13), %edx
	movl	%edx, 92(%rsp)
	movq	152(%rcx), %rdx
	movzbl	(%rdx,%r13), %edx
	movl	%edx, 80(%rsp)
	movq	176(%rcx), %rdx
	movzbl	(%rdx,%r13), %edx
	movl	%edx, 84(%rsp)
	movq	200(%rcx), %rdx
	movzbl	(%rdx,%r13), %edx
	movl	%edx, 120(%rsp)
	movq	224(%rcx), %rdx
	movzbl	(%rdx,%r13), %r15d
	movq	248(%rcx), %rdx
	movzbl	(%rdx,%r13), %ebp
	movq	272(%rcx), %rdx
	movzbl	(%rdx,%r13), %r14d
	movq	296(%rcx), %rdx
	movzbl	(%rdx,%r13), %edx
	movl	%edx, 36(%rsp)
	movq	320(%rcx), %rdx
	movzbl	(%rdx,%r13), %edx
	movl	%edx, 96(%rsp)
	movq	344(%rcx), %rdx
	movzbl	(%rdx,%r13), %edx
	movl	%edx, (%rsp)
	movq	368(%rcx), %rcx
	movzbl	(%rcx,%r13), %ecx
	movl	%ecx, 72(%rsp)
	cmpq	200(%rsp), %r13
	jne	.LBB9_95
.Ltmp43:
	leaq	200(%rsp), %rdi
	callq	*_RNvMs4_NtCsgFX3jaOk65H_5alloc7raw_vecINtB5_6RawVectE8grow_oneCskyhP8xI3kBj_12q25_bitplane@GOTPCREL(%rip)
.Ltmp44:
	movq	208(%rsp), %rax
	jmp	.LBB9_95
.LBB9_131:
	leaq	63(%rcx), %r14
	shrq	$6, %r14
	je	.LBB9_136
	leal	(,%r14,8), %eax
	leaq	(%rax,%rax,2), %rbx
	callq	*_RNvCs5fGHjzWXRav_7___rustc35___rust_no_alloc_shim_is_unstable_v2@GOTPCREL(%rip)
	movq	%rbx, %rdi
	callq	*malloc@GOTPCREL(%rip)
	testq	%rax, %rax
	je	.LBB9_238
	movq	104(%rsp), %rcx
	incq	(%rcx)
	movq	24(%rsp), %rcx
	addq	(%rcx), %rbx
	movq	%rbx, (%rcx)
	movq	16(%rsp), %rcx
	cmpq	(%rcx), %rbx
	jle	.LBB9_137
	movq	16(%rsp), %rcx
	movq	%rbx, (%rcx)
	jmp	.LBB9_137
.LBB9_135:
	movq	$0, 200(%rsp)
	movq	$2, 208(%rsp)
	movq	$0, 216(%rsp)
	movl	$8, %eax
	xorl	%r14d, %r14d
	xorl	%r13d, %r13d
	jmp	.LBB9_137
.LBB9_136:
	movl	$8, %eax
	xorl	%r14d, %r14d
.LBB9_137:
	movq	%r14, 176(%rsp)
	movq	%rax, 184(%rsp)
	movq	$0, 192(%rsp)
	callq	*_RNvCs5fGHjzWXRav_7___rustc35___rust_no_alloc_shim_is_unstable_v2@GOTPCREL(%rip)
	movl	$128, %edi
	callq	*malloc@GOTPCREL(%rip)
	testq	%rax, %rax
	je	.LBB9_235
	movq	%rax, %rbx
	movq	104(%rsp), %rax
	incq	(%rax)
	movq	24(%rsp), %rcx
	movq	(%rcx), %rax
	subq	$-128, %rax
	movq	%rax, (%rcx)
	movq	16(%rsp), %rcx
	cmpq	(%rcx), %rax
	jle	.LBB9_140
	movq	16(%rsp), %rcx
	movq	%rax, (%rcx)
.LBB9_140:
	movq	$64, 152(%rsp)
	movq	%rbx, 160(%rsp)
	movq	$0, 168(%rsp)
	movq	208(%rsp), %rax
	movq	%rax, 8(%rsp)
	testq	%r13, %r13
	je	.LBB9_157
	addq	%r13, %r13
	xorl	%r14d, %r14d
	movq	_RNvMs4_NtCsgFX3jaOk65H_5alloc7raw_vecINtB5_6RawVectE8grow_oneCskyhP8xI3kBj_12q25_bitplane@GOTPCREL(%rip), %r15
	xorl	%ebp, %ebp
	jmp	.LBB9_144
.LBB9_142:
	movq	$64, 152(%rsp)
	movq	%rbx, 160(%rsp)
	movq	$0, 168(%rsp)
	xorl	%ebp, %ebp
.LBB9_143:
	addq	$2, %r14
	cmpq	%r14, %r13
	je	.LBB9_153
.LBB9_144:
	movq	8(%rsp), %rax
	movzwl	(%rax,%r14), %r12d
	cmpq	152(%rsp), %rbp
	jne	.LBB9_147
.Ltmp56:
	leaq	152(%rsp), %rdi
	callq	*%r15
.Ltmp57:
	movq	160(%rsp), %rbx
.LBB9_147:
	movw	%r12w, (%rbx,%rbp,2)
	incq	%rbp
	movq	%rbp, 168(%rsp)
	cmpq	$64, %rbp
	jne	.LBB9_143
	movq	152(%rsp), %rbp
	movq	192(%rsp), %r12
	cmpq	176(%rsp), %r12
	jne	.LBB9_150
.Ltmp59:
	leaq	176(%rsp), %rdi
	callq	*_RNvMs4_NtCsgFX3jaOk65H_5alloc7raw_vecINtB5_6RawVecINtNtB7_3vec3VectEE8grow_oneCskyhP8xI3kBj_12q25_bitplane@GOTPCREL(%rip)
.Ltmp60:
.LBB9_150:
	movq	184(%rsp), %rax
	leaq	(%r12,%r12,2), %rcx
	movq	%rbp, (%rax,%rcx,8)
	movq	%rbx, 8(%rax,%rcx,8)
	movq	$64, 16(%rax,%rcx,8)
	incq	%r12
	movq	%r12, 192(%rsp)
	callq	*_RNvCs5fGHjzWXRav_7___rustc35___rust_no_alloc_shim_is_unstable_v2@GOTPCREL(%rip)
	movl	$128, %edi
	callq	*malloc@GOTPCREL(%rip)
	testq	%rax, %rax
	je	.LBB9_233
	movq	%rax, %rbx
	movq	104(%rsp), %rax
	incq	(%rax)
	movq	24(%rsp), %rcx
	movq	(%rcx), %rax
	subq	$-128, %rax
	movq	%rax, (%rcx)
	movq	16(%rsp), %rcx
	cmpq	(%rcx), %rax
	jle	.LBB9_142
	movq	16(%rsp), %rcx
	movq	%rax, (%rcx)
	jmp	.LBB9_142
.LBB9_153:
	testq	%rbp, %rbp
	je	.LBB9_157
	movq	152(%rsp), %r15
	movq	160(%rsp), %rbx
	movq	192(%rsp), %r14
	cmpq	176(%rsp), %r14
	jne	.LBB9_156
.Ltmp62:
	leaq	176(%rsp), %rdi
	callq	*_RNvMs4_NtCsgFX3jaOk65H_5alloc7raw_vecINtB5_6RawVecINtNtB7_3vec3VectEE8grow_oneCskyhP8xI3kBj_12q25_bitplane@GOTPCREL(%rip)
.Ltmp63:
.LBB9_156:
	movq	184(%rsp), %r8
	leaq	(%r14,%r14,2), %rax
	movq	%r15, (%r8,%rax,8)
	movq	%rbx, 8(%r8,%rax,8)
	movq	%rbp, 16(%r8,%rax,8)
	incq	%r14
	xorl	%ecx, %ecx
	jmp	.LBB9_158
.LBB9_157:
	movq	184(%rsp), %r8
	movq	192(%rsp), %r14
	movb	$1, %cl
.LBB9_158:
	testq	%r14, %r14
	movq	%r14, 248(%rsp)
	movq	%r8, 240(%rsp)
	je	.LBB9_166
	movl	%ecx, 236(%rsp)
	leaq	(%r14,%r14,2), %rax
	leaq	(%r8,%rax,8), %rax
	movq	%rax, 104(%rsp)
	movw	$-1, %ax
	movl	%eax, 92(%rsp)
	xorpd	%xmm0, %xmm0
	xorl	%r12d, %r12d
	movapd	.LCPI9_0(%rip), %xmm1
	xorl	%r14d, %r14d
	movl	$0, 88(%rsp)
	movl	$0, 68(%rsp)
	xorl	%edi, %edi
	movl	$0, (%rsp)
	movl	$0, 80(%rsp)
	xorl	%eax, %eax
	movl	$0, 84(%rsp)
	xorl	%edx, %edx
	xorl	%r9d, %r9d
	xorl	%esi, %esi
	movl	$0, 72(%rsp)
	xorpd	%xmm2, %xmm2
	xorl	%ecx, %ecx
	xorl	%r10d, %r10d
	xorl	%r11d, %r11d
	xorl	%ebp, %ebp
	xorl	%ebx, %ebx
	movsd	272(%rsp), %xmm7
	jmp	.LBB9_162
.LBB9_160:
	movl	68(%rsp), %r12d
	movl	(%rsp), %edi
	movl	72(%rsp), %r13d
	movl	%ebp, %r8d
	movl	%r10d, %ebp
.LBB9_161:
	movl	%r13d, 72(%rsp)
	movl	%ebp, %r10d
	movl	%edi, (%rsp)
	movl	%r12d, 68(%rsp)
	movl	%r8d, %ebp
	movl	36(%rsp), %edi
	movq	16(%rsp), %r12
	movq	224(%rsp), %r8
	addq	$24, %r8
	cmpq	104(%rsp), %r8
	je	.LBB9_165
.LBB9_162:
	movq	16(%r8), %r13
	movq	%r13, 96(%rsp)
	testq	%r13, %r13
	movq	%r8, 224(%rsp)
	movl	%edi, 36(%rsp)
	movq	%r12, 16(%rsp)
	je	.LBB9_160
	movq	8(%r8), %r8
	movq	%r8, 120(%rsp)
	movq	96(%rsp), %r8
	addq	%r8, %r8
	movq	%r8, 96(%rsp)
	xorl	%r15d, %r15d
	movapd	%xmm0, %xmm3
	movl	68(%rsp), %r12d
	movl	(%rsp), %edi
	movl	72(%rsp), %r13d
	movl	%ebp, %r8d
	movl	%r10d, %ebp
	.p2align	4
.LBB9_164:
	movl	%r13d, 72(%rsp)
	movl	%ebx, (%rsp)
	movl	%edi, %r13d
	movl	%ebp, %ebx
	movl	%r9d, %ebp
	movq	120(%rsp), %r9
	movzwl	(%r9,%r15), %r10d
	movl	%r10d, %r9d
	andl	$1, %r9d
	movq	%r15, %rdi
	movl	%r14d, %r15d
	movl	%r11d, %r14d
	movl	%esi, %r11d
	movl	%edx, %esi
	movl	%ecx, %edx
	movl	%eax, %ecx
	movl	%r8d, %eax
	movl	%r12d, %r8d
	movq	16(%rsp), %r12
	addl	%r9d, %r12d
	movq	%r12, 16(%rsp)
	movl	%r8d, %r12d
	movl	%eax, %r8d
	movl	%ecx, %eax
	movl	%edx, %ecx
	movl	%esi, %edx
	movl	%r11d, %esi
	movl	%r14d, %r11d
	movl	%r15d, %r14d
	movq	%rdi, %r15
	movl	%ebp, %r9d
	movl	%ebx, %ebp
	movl	(%rsp), %ebx
	movl	%r13d, %edi
	movl	72(%rsp), %r13d
	btl	$1, %r10d
	adcl	$0, %r14d
	btl	$2, %r10d
	adcl	$0, 88(%rsp)
	btl	$3, %r10d
	adcl	$0, %r12d
	btl	$4, %r10d
	adcl	$0, 36(%rsp)
	btl	$5, %r10d
	adcl	$0, %edi
	btl	$6, %r10d
	adcl	$0, 80(%rsp)
	btl	$7, %r10d
	adcl	$0, %eax
	btl	$8, %r10d
	adcl	$0, 84(%rsp)
	btl	$9, %r10d
	adcl	$0, %edx
	btl	$10, %r10d
	adcl	$0, %r9d
	btl	$11, %r10d
	adcl	$0, %esi
	btl	$12, %r10d
	adcl	$0, %r13d
	btl	$13, %r10d
	adcl	$0, %ecx
	btl	$14, %r10d
	adcl	$0, %ebp
	andl	%r10d, 92(%rsp)
	orl	%r10d, %ebx
	xorl	%r10d, %r8d
	cvtsi2sd	%r10d, %xmm4
	shrl	$15, %r10d
	addl	%r10d, %r11d
	mulsd	%xmm7, %xmm4
	addsd	%xmm4, %xmm0
	movapd	%xmm4, %xmm5
	movapd	%xmm3, %xmm6
	subsd	%xmm0, %xmm6
	addsd	%xmm4, %xmm6
	subsd	%xmm0, %xmm4
	addsd	%xmm3, %xmm4
	andpd	%xmm1, %xmm3
	andpd	%xmm1, %xmm5
	cmpnlesd	%xmm3, %xmm5
	andpd	%xmm5, %xmm4
	andnpd	%xmm6, %xmm5
	orpd	%xmm4, %xmm5
	addsd	%xmm5, %xmm2
	addq	$2, %r15
	movapd	%xmm0, %xmm3
	cmpq	%r15, 96(%rsp)
	jne	.LBB9_164
	jmp	.LBB9_161
.LBB9_165:
	addsd	%xmm2, %xmm0
	movl	236(%rsp), %r8d
	movl	92(%rsp), %r13d
	movq	%r12, 16(%rsp)
	movl	88(%rsp), %r12d
	movl	%edi, 36(%rsp)
	movl	%eax, 96(%rsp)
	movl	%edx, 120(%rsp)
	movl	72(%rsp), %eax
	movl	%ebp, %r15d
	movl	%r12d, %ebp
	movl	%ebx, %r12d
	movl	%r14d, %ebx
	movl	%ecx, %edx
	movl	%r8d, %ecx
	movl	%r10d, %edi
	movl	%r13d, %r10d
	movl	68(%rsp), %r13d
	movl	%r11d, %r14d
	movq	16(%rsp), %r11
	jmp	.LBB9_167
.LBB9_166:
	xorpd	%xmm0, %xmm0
	movw	$-1, %r10w
	xorl	%r11d, %r11d
	xorl	%ebx, %ebx
	xorl	%ebp, %ebp
	xorl	%r13d, %r13d
	movl	$0, 36(%rsp)
	movl	$0, (%rsp)
	movl	$0, 80(%rsp)
	movl	$0, 96(%rsp)
	movl	$0, 84(%rsp)
	movl	$0, 120(%rsp)
	xorl	%r9d, %r9d
	xorl	%esi, %esi
	xorl	%eax, %eax
	xorl	%edx, %edx
	xorl	%edi, %edi
	xorl	%r14d, %r14d
	xorl	%r12d, %r12d
	xorl	%r15d, %r15d
.LBB9_167:
	movq	264(%rsp), %r8
	movl	%r11d, 8(%r8)
	movl	%ebx, 12(%r8)
	movl	%ebp, 16(%r8)
	movl	%r13d, 20(%r8)
	movl	36(%rsp), %r11d
	movl	%r11d, 24(%r8)
	movl	(%rsp), %r11d
	movl	%r11d, 28(%r8)
	movl	80(%rsp), %r11d
	movl	%r11d, 32(%r8)
	movl	96(%rsp), %r11d
	movl	%r11d, 36(%r8)
	movl	84(%rsp), %r11d
	movl	%r11d, 40(%r8)
	movl	120(%rsp), %r11d
	movl	%r11d, 44(%r8)
	movl	%r9d, 48(%r8)
	movl	%esi, 52(%r8)
	movl	%eax, 56(%r8)
	movl	%edx, 60(%r8)
	movl	%edi, 64(%r8)
	movl	%r14d, 68(%r8)
	movq	112(%rsp), %rax
	testl	%eax, %eax
	cmovel	%eax, %r10d
	cmovel	%eax, %r12d
	cmovel	%eax, %r15d
	movq	%rax, 72(%r8)
	movsd	%xmm0, 80(%r8)
	movq	256(%rsp), %rax
	movq	%rax, 88(%r8)
	movw	%r10w, 96(%r8)
	movw	%r12w, 98(%r8)
	movw	%r15w, 100(%r8)
	movq	%r8, %rbp
	movl	$0, (%r8)
	testb	%cl, %cl
	je	.LBB9_170
	movq	152(%rsp), %rbx
	testq	%rbx, %rbx
	je	.LBB9_170
	movq	160(%rsp), %rdi
	addq	%rbx, %rbx
	callq	*free@GOTPCREL(%rip)
	movq	24(%rsp), %rax
	subq	%rbx, (%rax)
.LBB9_170:
	movq	248(%rsp), %r12
	testq	%r12, %r12
	movq	240(%rsp), %r13
	je	.LBB9_175
	leaq	8(%r13), %rbx
	movq	free@GOTPCREL(%rip), %r14
	jmp	.LBB9_173
.LBB9_172:
	addq	$24, %rbx
	decq	%r12
	je	.LBB9_175
.LBB9_173:
	movq	-8(%rbx), %r15
	testq	%r15, %r15
	je	.LBB9_172
	movq	(%rbx), %rdi
	addq	%r15, %r15
	callq	*%r14
	movq	24(%rsp), %rax
	subq	%r15, (%rax)
	jmp	.LBB9_172
.LBB9_175:
	movq	176(%rsp), %rax
	testq	%rax, %rax
	je	.LBB9_177
	shlq	$3, %rax
	leaq	(%rax,%rax,2), %rbx
	movq	%r13, %rdi
	callq	*free@GOTPCREL(%rip)
	movq	24(%rsp), %rax
	subq	%rbx, (%rax)
.LBB9_177:
	movq	200(%rsp), %rbx
	testq	%rbx, %rbx
	je	.LBB9_179
	addq	%rbx, %rbx
	movq	8(%rsp), %rdi
	callq	*free@GOTPCREL(%rip)
	movq	24(%rsp), %rax
	subq	%rbx, (%rax)
.LBB9_179:
	movq	48(%rsp), %rbx
	movq	56(%rsp), %r14
	testq	%r14, %r14
	je	.LBB9_184
	leaq	8(%rbx), %r15
	movq	free@GOTPCREL(%rip), %r12
	jmp	.LBB9_182
.LBB9_181:
	addq	$24, %r15
	decq	%r14
	je	.LBB9_184
.LBB9_182:
	movq	-8(%r15), %r13
	testq	%r13, %r13
	je	.LBB9_181
	movq	(%r15), %rdi
	callq	*%r12
	movq	24(%rsp), %rax
	subq	%r13, (%rax)
	jmp	.LBB9_181
.LBB9_184:
	movq	40(%rsp), %rax
	testq	%rax, %rax
	je	.LBB9_186
	shlq	$3, %rax
	leaq	(%rax,%rax,2), %r14
	movq	%rbx, %rdi
	callq	*free@GOTPCREL(%rip)
	movq	24(%rsp), %rax
	subq	%r14, (%rax)
.LBB9_186:
	movq	128(%rsp), %rbx
	testq	%rbx, %rbx
	movq	%rbp, %rdi
	je	.LBB9_12
	movq	%rdi, %r14
	movq	136(%rsp), %rdi
	callq	*free@GOTPCREL(%rip)
	movq	%r14, %rdi
	movq	24(%rsp), %rax
	subq	%rbx, (%rax)
	jmp	.LBB9_12
.LBB9_188:
	leaq	.Lanon.018525ea3beeec2ca03800942432850e.1(%rip), %rcx
	movq	%r12, %rdi
	movq	%rbp, %rsi
	movq	%rbp, %rdx
	callq	*_RNvNtNtCskADBYZwJmSU_4core5slice5index16slice_index_fail@GOTPCREL(%rip)
.LBB9_189:
	leaq	.Lanon.018525ea3beeec2ca03800942432850e.3(%rip), %rax
	movq	%rax, 8(%rsp)
.LBB9_190:
.Ltmp48:
	movq	%r13, %rdi
	movq	8(%rsp), %rdx
	callq	*_RNvNtCskADBYZwJmSU_4core9panicking18panic_bounds_check@GOTPCREL(%rip)
.Ltmp49:
	jmp	.LBB9_239
.LBB9_191:
	movl	$1, %edi
.LBB9_192:
.Ltmp51:
	movq	112(%rsp), %rsi
	callq	*_RNvNtCsgFX3jaOk65H_5alloc7raw_vec12handle_error@GOTPCREL(%rip)
.Ltmp52:
	jmp	.LBB9_239
.LBB9_193:
	movq	%r14, %r13
	jmp	.LBB9_195
.LBB9_194:
	leaq	.Lanon.018525ea3beeec2ca03800942432850e.9(%rip), %rax
	movq	%rax, 16(%rsp)
.LBB9_195:
.Ltmp5:
	movq	%r13, %rdi
	movq	%rbp, %rsi
	movq	16(%rsp), %rdx
	callq	*_RNvNtCskADBYZwJmSU_4core9panicking18panic_bounds_check@GOTPCREL(%rip)
.Ltmp6:
	jmp	.LBB9_239
.LBB9_196:
	xorl	%edi, %edi
	xorl	%esi, %esi
	jmp	.LBB9_215
.LBB9_197:
	movl	$12, %edi
	jmp	.LBB9_213
.LBB9_198:
	movl	$4, %edi
	jmp	.LBB9_215
.LBB9_199:
	movl	$11, %edi
	jmp	.LBB9_213
.LBB9_200:
	movl	$3, %edi
	jmp	.LBB9_215
.LBB9_201:
	movl	$10, %edi
	jmp	.LBB9_213
.LBB9_202:
	movl	$2, %edi
	jmp	.LBB9_215
.LBB9_203:
	movl	$9, %edi
	jmp	.LBB9_213
.LBB9_204:
	movl	$1, %edi
	jmp	.LBB9_215
.LBB9_205:
	movl	$8, %edi
	jmp	.LBB9_213
.LBB9_206:
	leaq	.Lanon.018525ea3beeec2ca03800942432850e.5(%rip), %rax
	jmp	.LBB9_214
.LBB9_207:
	movq	%rbp, %rdi
	leaq	.Lanon.018525ea3beeec2ca03800942432850e.4(%rip), %rax
	jmp	.LBB9_214
.LBB9_208:
	movl	$15, %edi
	jmp	.LBB9_213
.LBB9_209:
	movl	$7, %edi
	jmp	.LBB9_215
.LBB9_210:
	movl	$14, %edi
	jmp	.LBB9_213
.LBB9_211:
	movl	$6, %edi
	jmp	.LBB9_215
.LBB9_212:
	movl	$13, %edi
.LBB9_213:
	leaq	.Lanon.018525ea3beeec2ca03800942432850e.7(%rip), %rax
.LBB9_214:
	movq	%rax, (%rsp)
.LBB9_215:
.Ltmp53:
	movq	(%rsp), %rdx
	callq	*_RNvNtCskADBYZwJmSU_4core9panicking18panic_bounds_check@GOTPCREL(%rip)
.Ltmp54:
	jmp	.LBB9_239
.LBB9_216:
	movl	$5, %edi
	jmp	.LBB9_215
.LBB9_217:
	movl	$4, %r13d
	movl	$4, %esi
	jmp	.LBB9_190
.LBB9_218:
	movl	$2, %r13d
	movl	$2, %esi
	jmp	.LBB9_190
.LBB9_219:
	movl	$3, %r13d
	movl	$3, %esi
	jmp	.LBB9_190
.LBB9_220:
	movl	$7, %r13d
	movl	$7, %esi
	jmp	.LBB9_190
.LBB9_221:
	xorl	%r13d, %r13d
	xorl	%esi, %esi
	jmp	.LBB9_190
.LBB9_222:
	movl	$1, %r13d
	movl	$1, %esi
	jmp	.LBB9_190
.LBB9_223:
	movl	$5, %r13d
	movl	$5, %esi
	jmp	.LBB9_190
.LBB9_224:
	movl	$6, %r13d
	movl	$6, %esi
	jmp	.LBB9_190
.LBB9_225:
	movl	$8, %r13d
	movl	$8, %esi
	jmp	.LBB9_190
.LBB9_226:
	movl	$9, %r13d
	movl	$9, %esi
	jmp	.LBB9_190
.LBB9_227:
	movl	$10, %r13d
	movl	$10, %esi
	jmp	.LBB9_190
.LBB9_228:
	movl	$11, %r13d
	movl	$11, %esi
	jmp	.LBB9_190
.LBB9_229:
	movl	$12, %r13d
	movl	$12, %esi
	jmp	.LBB9_190
.LBB9_230:
	movl	$13, %r13d
	movl	$13, %esi
	jmp	.LBB9_190
.LBB9_231:
	movl	$15, %r13d
	movl	$15, %esi
	jmp	.LBB9_190
.LBB9_232:
	movl	$14, %r13d
	movl	$14, %esi
	jmp	.LBB9_190
.LBB9_233:
.Ltmp65:
	movl	$2, %edi
	movl	$128, %esi
	callq	*_RNvNtCsgFX3jaOk65H_5alloc7raw_vec12handle_error@GOTPCREL(%rip)
.Ltmp66:
	jmp	.LBB9_239
.LBB9_234:
.Ltmp71:
	movl	$8, %edi
	movl	$384, %esi
	callq	*_RNvNtCsgFX3jaOk65H_5alloc7raw_vec12handle_error@GOTPCREL(%rip)
.Ltmp72:
	jmp	.LBB9_239
.LBB9_235:
.Ltmp68:
	movl	$2, %edi
	movl	$128, %esi
	callq	*_RNvNtCsgFX3jaOk65H_5alloc7raw_vec12handle_error@GOTPCREL(%rip)
.Ltmp69:
	jmp	.LBB9_239
.LBB9_236:
	movl	$1, %edi
	movq	%r12, %rsi
	callq	*_RNvNtCsgFX3jaOk65H_5alloc7raw_vec12handle_error@GOTPCREL(%rip)
.LBB9_237:
	movl	$2, %edi
	movq	%rbx, 112(%rsp)
	jmp	.LBB9_192
.LBB9_238:
.Ltmp46:
	movl	$8, %edi
	movq	%rbx, %rsi
	callq	*_RNvNtCsgFX3jaOk65H_5alloc7raw_vec12handle_error@GOTPCREL(%rip)
.Ltmp47:
.LBB9_239:
	ud2
.LBB9_240:
.Ltmp64:
	movq	%rax, %r14
	testq	%r15, %r15
	je	.LBB9_250
	addq	%r15, %r15
	movq	%rbx, %rdi
	callq	*free@GOTPCREL(%rip)
	movq	24(%rsp), %rax
	subq	%r15, (%rax)
	jmp	.LBB9_250
.LBB9_242:
.Ltmp70:
	jmp	.LBB9_249
.LBB9_243:
.Ltmp61:
	movq	%rax, %r14
	testq	%rbp, %rbp
	je	.LBB9_250
	addq	%rbp, %rbp
	movq	%rbx, %rdi
	callq	*free@GOTPCREL(%rip)
	movq	24(%rsp), %rax
	subq	%rbp, (%rax)
	jmp	.LBB9_250
.LBB9_245:
.Ltmp45:
	jmp	.LBB9_259
.LBB9_246:
.Ltmp58:
	movq	%rax, %r14
	movq	152(%rsp), %rbx
	testq	%rbx, %rbx
	je	.LBB9_250
	movq	160(%rsp), %rdi
	addq	%rbx, %rbx
	callq	*free@GOTPCREL(%rip)
	movq	24(%rsp), %rax
	subq	%rbx, (%rax)
	jmp	.LBB9_250
.LBB9_248:
.Ltmp67:
.LBB9_249:
	movq	%rax, %r14
.LBB9_250:
	leaq	176(%rsp), %rdi
	callq	_RINvNtCskADBYZwJmSU_4core3ptr9drop_glueINtNtCsgFX3jaOk65H_5alloc3vec3VecIBC_tEEECskyhP8xI3kBj_12q25_bitplane
	jmp	.LBB9_260
.LBB9_251:
.Ltmp9:
	movq	%rax, %r14
	testl	%r12d, %r12d
	je	.LBB9_262
	movq	%r13, %rdi
	callq	*free@GOTPCREL(%rip)
	movq	24(%rsp), %rax
	movq	112(%rsp), %rcx
	subq	%rcx, (%rax)
	jmp	.LBB9_262
.LBB9_253:
.Ltmp4:
	jmp	.LBB9_255
.LBB9_254:
.Ltmp73:
.LBB9_255:
	movq	%rax, %r14
	jmp	.LBB9_263
.LBB9_256:
.Ltmp42:
	movq	%rax, %r14
	jmp	.LBB9_262
.LBB9_257:
.Ltmp55:
	movq	%rax, %r14
	jmp	.LBB9_262
.LBB9_258:
.Ltmp50:
.LBB9_259:
	movq	%rax, %r14
.LBB9_260:
	movq	200(%rsp), %rbx
	testq	%rbx, %rbx
	je	.LBB9_262
	movq	208(%rsp), %rdi
	addq	%rbx, %rbx
	callq	*free@GOTPCREL(%rip)
	movq	24(%rsp), %rax
	subq	%rbx, (%rax)
.LBB9_262:
	leaq	40(%rsp), %rdi
	callq	_RINvNtCskADBYZwJmSU_4core3ptr9drop_glueINtNtCsgFX3jaOk65H_5alloc3vec3VecIBC_hEEECskyhP8xI3kBj_12q25_bitplane
.LBB9_263:
	movq	128(%rsp), %rbx
	testq	%rbx, %rbx
	je	.LBB9_265
	movq	136(%rsp), %rdi
	callq	*free@GOTPCREL(%rip)
	data16
	leaq	_RNvNCNKNvCskyhP8xI3kBj_12q25_bitplane4LIVE0s_023___RUST_STD_INTERNAL_VAL@TLSGD(%rip), %rdi
	data16
	data16
	rex64
	callq	__tls_get_addr@PLT
	subq	%rbx, (%rax)
.LBB9_265:
	movq	%r14, %rdi
	callq	_Unwind_Resume@PLT
.Lfunc_end9:
	.size	_RNvCskyhP8xI3kBj_12q25_bitplane8baseline, .Lfunc_end9-_RNvCskyhP8xI3kBj_12q25_bitplane8baseline
	.cfi_endproc
	.section	.gcc_except_table._RNvCskyhP8xI3kBj_12q25_bitplane8baseline,"a",@progbits
	.p2align	2, 0x0
GCC_except_table9:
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
	.uleb128 .Lfunc_end9-.Ltmp47
	.byte	0
	.byte	0
.Lcst_end0:
	.p2align	2, 0x0

	.section	.text.unlikely._RNvMs4_NtCsgFX3jaOk65H_5alloc7raw_vecINtB5_6RawVecINtNtB7_3vec3VectEE8grow_oneCskyhP8xI3kBj_12q25_bitplane,"ax",@progbits
	.globl	_RNvMs4_NtCsgFX3jaOk65H_5alloc7raw_vecINtB5_6RawVecINtNtB7_3vec3VectEE8grow_oneCskyhP8xI3kBj_12q25_bitplane
	.prefalign	4, .Lfunc_end10, nop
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
	jne	.LBB10_2
	popq	%rax
	.cfi_def_cfa_offset 8
	retq
.LBB10_2:
	.cfi_def_cfa_offset 16
	movq	%rax, %rdi
	movq	%rdx, %rsi
	callq	*_RNvNtCsgFX3jaOk65H_5alloc7raw_vec12handle_error@GOTPCREL(%rip)
.Lfunc_end10:
	.size	_RNvMs4_NtCsgFX3jaOk65H_5alloc7raw_vecINtB5_6RawVecINtNtB7_3vec3VectEE8grow_oneCskyhP8xI3kBj_12q25_bitplane, .Lfunc_end10-_RNvMs4_NtCsgFX3jaOk65H_5alloc7raw_vecINtB5_6RawVecINtNtB7_3vec3VectEE8grow_oneCskyhP8xI3kBj_12q25_bitplane
	.cfi_endproc

	.section	.text.unlikely._RNvMs4_NtCsgFX3jaOk65H_5alloc7raw_vecINtB5_6RawVectE8grow_oneCskyhP8xI3kBj_12q25_bitplane,"ax",@progbits
	.globl	_RNvMs4_NtCsgFX3jaOk65H_5alloc7raw_vecINtB5_6RawVectE8grow_oneCskyhP8xI3kBj_12q25_bitplane
	.prefalign	4, .Lfunc_end11, nop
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
	jne	.LBB11_2
	popq	%rax
	.cfi_def_cfa_offset 8
	retq
.LBB11_2:
	.cfi_def_cfa_offset 16
	movq	%rax, %rdi
	movq	%rdx, %rsi
	callq	*_RNvNtCsgFX3jaOk65H_5alloc7raw_vec12handle_error@GOTPCREL(%rip)
.Lfunc_end11:
	.size	_RNvMs4_NtCsgFX3jaOk65H_5alloc7raw_vecINtB5_6RawVectE8grow_oneCskyhP8xI3kBj_12q25_bitplane, .Lfunc_end11-_RNvMs4_NtCsgFX3jaOk65H_5alloc7raw_vecINtB5_6RawVectE8grow_oneCskyhP8xI3kBj_12q25_bitplane
	.cfi_endproc

	.section	.text.unlikely._RNvMs5_NtCsgFX3jaOk65H_5alloc7raw_vecNtB5_11RawVecInner11finish_growCskyhP8xI3kBj_12q25_bitplane,"ax",@progbits
	.prefalign	4, .Lfunc_end12, nop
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
	je	.LBB12_2
	movl	$8, %eax
	xorl	%r14d, %r14d
	jmp	.LBB12_19
.LBB12_2:
	testq	%rsi, %rsi
	je	.LBB12_8
	movq	%r9, %r13
	imulq	%rsi, %r13
	movq	%r8, %rdi
	cmpq	%r14, %r15
	jbe	.LBB12_5
	movq	%r15, %rsi
	movq	%r13, %rdx
	movq	%r14, %rcx
	callq	*_RNvNtNtCs8ZKwes1zzDd_3std3sys5alloc16realloc_fallback@GOTPCREL(%rip)
	movq	%rax, %r12
	testq	%rax, %rax
	jne	.LBB12_7
	jmp	.LBB12_20
.LBB12_8:
	testq	%r14, %r14
	je	.LBB12_9
	callq	*_RNvCs5fGHjzWXRav_7___rustc35___rust_no_alloc_shim_is_unstable_v2@GOTPCREL(%rip)
	cmpq	%r14, %r15
	jbe	.LBB12_13
	movq	$0, (%rsp)
	movq	%rsp, %rdi
	movl	$8, %esi
	movq	%r14, %rdx
	callq	*posix_memalign@GOTPCREL(%rip)
	testl	%eax, %eax
	jne	.LBB12_20
	movq	(%rsp), %r12
	jmp	.LBB12_14
.LBB12_5:
	movq	%r14, %rsi
	callq	*realloc@GOTPCREL(%rip)
	movq	%rax, %r12
	testq	%rax, %rax
	je	.LBB12_20
.LBB12_7:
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
	jg	.LBB12_17
	jmp	.LBB12_18
.LBB12_9:
	movq	%r15, %r12
	jmp	.LBB12_18
.LBB12_13:
	movq	%r14, %rdi
	callq	*malloc@GOTPCREL(%rip)
	movq	%rax, %r12
.LBB12_14:
	testq	%r12, %r12
	je	.LBB12_20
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
	jle	.LBB12_18
.LBB12_17:
	movq	%r15, (%rax)
.LBB12_18:
	movq	%r12, 8(%rbx)
	movl	$16, %eax
	xorl	%ebp, %ebp
	jmp	.LBB12_19
.LBB12_20:
	movq	%r15, 8(%rbx)
	movl	$16, %eax
.LBB12_19:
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
.Lfunc_end12:
	.size	_RNvMs5_NtCsgFX3jaOk65H_5alloc7raw_vecNtB5_11RawVecInner11finish_growCskyhP8xI3kBj_12q25_bitplane, .Lfunc_end12-_RNvMs5_NtCsgFX3jaOk65H_5alloc7raw_vecNtB5_11RawVecInner11finish_growCskyhP8xI3kBj_12q25_bitplane
	.cfi_endproc

	.section	.text.unlikely._RNvMs5_NtCsgFX3jaOk65H_5alloc7raw_vecNtB5_11RawVecInner14grow_amortizedCskyhP8xI3kBj_12q25_bitplane,"ax",@progbits
	.prefalign	4, .Lfunc_end13, nop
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
	je	.LBB13_2
	movq	8(%rsp), %rax
	movq	16(%rsp), %rdx
	addq	$24, %rsp
	.cfi_def_cfa_offset 24
	popq	%rbx
	.cfi_def_cfa_offset 16
	popq	%r14
	.cfi_def_cfa_offset 8
	retq
.LBB13_2:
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
.Lfunc_end13:
	.size	_RNvMs5_NtCsgFX3jaOk65H_5alloc7raw_vecNtB5_11RawVecInner14grow_amortizedCskyhP8xI3kBj_12q25_bitplane, .Lfunc_end13-_RNvMs5_NtCsgFX3jaOk65H_5alloc7raw_vecNtB5_11RawVecInner14grow_amortizedCskyhP8xI3kBj_12q25_bitplane
	.cfi_endproc

	.section	.text._RNvXCskyhP8xI3kBj_12q25_bitplaneNtB2_7TrackerNtNtNtCskADBYZwJmSU_4core5alloc6global11GlobalAlloc5alloc,"ax",@progbits
	.globl	_RNvXCskyhP8xI3kBj_12q25_bitplaneNtB2_7TrackerNtNtNtCskADBYZwJmSU_4core5alloc6global11GlobalAlloc5alloc
	.prefalign	4, .Lfunc_end14, nop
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
	je	.LBB14_5
	movq	%rbx, %rdi
	callq	*malloc@GOTPCREL(%rip)
	testq	%rax, %rax
	jne	.LBB14_2
	jmp	.LBB14_6
.LBB14_5:
	movq	$0, (%rsp)
	cmpq	$9, %rsi
	movl	$8, %eax
	cmovaeq	%rsi, %rax
	movq	%rsp, %rdi
	movq	%rax, %rsi
	movq	%rbx, %rdx
	callq	*posix_memalign@GOTPCREL(%rip)
	testl	%eax, %eax
	je	.LBB14_7
.LBB14_6:
	xorl	%eax, %eax
	addq	$8, %rsp
	.cfi_def_cfa_offset 24
	popq	%rbx
	.cfi_def_cfa_offset 16
	popq	%r14
	.cfi_def_cfa_offset 8
	retq
.LBB14_7:
	.cfi_def_cfa_offset 32
	movq	(%rsp), %rax
	testq	%rax, %rax
	je	.LBB14_6
.LBB14_2:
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
	jle	.LBB14_4
	movq	%rbx, (%rax)
.LBB14_4:
	movq	%r14, %rax
	addq	$8, %rsp
	.cfi_def_cfa_offset 24
	popq	%rbx
	.cfi_def_cfa_offset 16
	popq	%r14
	.cfi_def_cfa_offset 8
	retq
.Lfunc_end14:
	.size	_RNvXCskyhP8xI3kBj_12q25_bitplaneNtB2_7TrackerNtNtNtCskADBYZwJmSU_4core5alloc6global11GlobalAlloc5alloc, .Lfunc_end14-_RNvXCskyhP8xI3kBj_12q25_bitplaneNtB2_7TrackerNtNtNtCskADBYZwJmSU_4core5alloc6global11GlobalAlloc5alloc
	.cfi_endproc

	.section	.text._RNvXCskyhP8xI3kBj_12q25_bitplaneNtB2_7TrackerNtNtNtCskADBYZwJmSU_4core5alloc6global11GlobalAlloc7dealloc,"ax",@progbits
	.globl	_RNvXCskyhP8xI3kBj_12q25_bitplaneNtB2_7TrackerNtNtNtCskADBYZwJmSU_4core5alloc6global11GlobalAlloc7dealloc
	.prefalign	4, .Lfunc_end15, nop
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
.Lfunc_end15:
	.size	_RNvXCskyhP8xI3kBj_12q25_bitplaneNtB2_7TrackerNtNtNtCskADBYZwJmSU_4core5alloc6global11GlobalAlloc7dealloc, .Lfunc_end15-_RNvXCskyhP8xI3kBj_12q25_bitplaneNtB2_7TrackerNtNtNtCskADBYZwJmSU_4core5alloc6global11GlobalAlloc7dealloc
	.cfi_endproc

	.section	.text._RNvXCskyhP8xI3kBj_12q25_bitplaneNtB2_7TrackerNtNtNtCskADBYZwJmSU_4core5alloc6global11GlobalAlloc7realloc,"ax",@progbits
	.globl	_RNvXCskyhP8xI3kBj_12q25_bitplaneNtB2_7TrackerNtNtNtCskADBYZwJmSU_4core5alloc6global11GlobalAlloc7realloc
	.prefalign	4, .Lfunc_end16, nop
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
	je	.LBB16_1
	movq	%r8, %rsi
	callq	*realloc@GOTPCREL(%rip)
	testq	%rax, %rax
	jne	.LBB16_4
.LBB16_6:
	addq	$8, %rsp
	.cfi_def_cfa_offset 24
	popq	%rbx
	.cfi_def_cfa_offset 16
	popq	%r14
	.cfi_def_cfa_offset 8
	retq
.LBB16_1:
	.cfi_def_cfa_offset 32
	movq	%rdx, %rsi
	movq	%rcx, %rdx
	movq	%r8, %rcx
	callq	*_RNvNtNtCs8ZKwes1zzDd_3std3sys5alloc16realloc_fallback@GOTPCREL(%rip)
	testq	%rax, %rax
	je	.LBB16_6
.LBB16_4:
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
	jle	.LBB16_6
	movq	%rbx, (%rcx)
	addq	$8, %rsp
	.cfi_def_cfa_offset 24
	popq	%rbx
	.cfi_def_cfa_offset 16
	popq	%r14
	.cfi_def_cfa_offset 8
	retq
.Lfunc_end16:
	.size	_RNvXCskyhP8xI3kBj_12q25_bitplaneNtB2_7TrackerNtNtNtCskADBYZwJmSU_4core5alloc6global11GlobalAlloc7realloc, .Lfunc_end16-_RNvXCskyhP8xI3kBj_12q25_bitplaneNtB2_7TrackerNtNtNtCskADBYZwJmSU_4core5alloc6global11GlobalAlloc7realloc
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
