; x86-64 Linux syscall helpers for the static site generator.
; System V AMD64 ABI.

BITS 64
DEFAULT REL

section .note.GNU-stack noalloc noexec nowrite progbits

section .text

global sys_mkdir
global sys_write_file
global sys_exit

; long sys_mkdir(const char *path, long mode)
sys_mkdir:
    mov rax, 83
    syscall
    ret

; long sys_write_file(const char *path, const char *buf, long len)
; Creates or truncates path, writes buf, closes the fd.
sys_write_file:
    push rbx
    push r12
    push r13
    mov r12, rsi            ; buf
    mov r13, rdx            ; len

    mov rax, 2              ; open
    mov rsi, 577            ; O_WRONLY | O_CREAT | O_TRUNC
    mov rdx, 420            ; 0644
    syscall
    test rax, rax
    js .fail
    mov rbx, rax            ; fd

    mov rax, 1              ; write
    mov rdi, rbx
    mov rsi, r12
    mov rdx, r13
    syscall
    mov r12, rax            ; save write result

    mov rax, 3              ; close
    mov rdi, rbx
    syscall

    mov rax, r12
    pop r13
    pop r12
    pop rbx
    ret

.fail:
    pop r13
    pop r12
    pop rbx
    ret

; void sys_exit(long code)
sys_exit:
    mov rax, 60
    syscall
