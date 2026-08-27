	.globl	_start
	.type	_start, %function

	.globl	wait_in_thumb_mode
	.type	wait_in_thumb_mode, %function

	.arm

_start:
	mov	r0, #0
	mov	r1, #0
	mov	r2, #0
	mov	r3, #0
	mov	r4, #0
	mov	r5, #0
	mov	r6, #0
	mov	r7, #0
	mov	r8, #0
	mov	r9, #0
	mov	r10, #0
	mov	r11, #0
	mov	r12, #0
	mov	r13, #0

	ldr     sp, .Lsp_initial_value
	ldr     r3, .Lwait_in_thumb_mode
	bx      r3

.Lsp_initial_value:
        .word   sp_initial_value
.Lwait_in_thumb_mode:
        .word   wait_in_thumb_mode

	.thumb

wait_in_thumb_mode:
	b       wait_in_thumb_mode
