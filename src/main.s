.section .text
.global print
.global exit
.global brk
.global sbrk
.global s_sbrk

print:
	mov %rsi, %rdx  # String length to rdx ( rsi > rdx )
	mov %rdi, %rsi  # String address to rsi ( rdi > rsi )
	mov $1, %rdi    # File descriptor (1/stdout) to rdi ( 1 > rdi )
	mov $1, %rax    # Syscall number > rax
	syscall         # Call
	ret

exit:
	movq $60, %rax  # Syscall number > rax
	syscall         # rdi is exit code (rdi set by c call)
	ret

brk:                     # brk will just return the current break on fail and never has arguments passed so no need for error checks
	movq $12, %rax       # brk syscall instruction code
	movq $0, %rdi        # No increment returns current break
	syscall              # Call function getting break position
	ret                  # Return the break

sbrk:
	push %rbx            # Get temporary register > tmp 0 (rbx)
	push %rbp            # Get temporary register > tmp 1 (rbp)
	mov %rdi, %rbx       # Save increment > tmp 0 (rbx)
	call brk             # Get old break > rax
	mov %rax, %rbp       # Save old break > tmp 1 (rbp)
	mov %rax, %rdi       # Old break > rdi
	add %rbx, %rdi       # New break = Old + increment > rdi
	mov %rdi, %rbx       # Save new break > tmp 0 (rbx)
	mov $12, %rax        # brk syscall num > rax
	syscall              # Update break position
	cmp %rbx, %rax       # Compare break to requested break
	jne .sbrk_fail       # Jump to failure if they are not equal
	mov %rbp, %rax       # Return old break
	jmp .sbrk_end        # Skip over failure code
.sbrk_fail:
	mov $-1, %rax        # Return failure
.sbrk_end:
	pop %rbp             # Free tmp 1 (rbp)
	pop %rbx             # Free tmp 0 (rbx)
	ret                  # Return the old break or failure

s_sbrk:
	push %rbx            # Get temporary register > tmp 0 (rbx)
	push %rbp            # Get temporary register > tmp 1 (rbp)
	mov %rdi, %rbx       # Save decrement > tmp 0 (rbx)
	call brk             # Get break > rax
	mov %rax, %rdi       # Break > rdi
	sub %rbx, %rdi       # Calculate new break, Break - Decrement > rdi
	mov %rdi, %rbp       # Save calculated break > tmp 1 (rbp)
	mov $12, %rax        # brk syscall num > rax
	syscall              # Update break position
	cmp %rbp, %rax       # Compare expected and resulting break
	je .s_sbrk_end       # If they are equal jump to the end
.s_sbrk_fail:
	mov $-1, %rax        # Return failure
.s_sbrk_end:
	pop %rbp             # Free tmp 1 (rbp)
	pop %rbx             # Free tmp 0 (rbx)
	ret                  # Return the new break or failure