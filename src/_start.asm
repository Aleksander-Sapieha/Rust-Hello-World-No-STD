global _start
extern main

section .text

_start:
    mov rdi, [rsp]          ; argc
    lea rsi, [rsp + 8]      ; argv

    ; Align stack before calling C
    and rsp, -16

    call main

    ; Exit with main's return value
    mov rdi, rax
    mov rax, 60             ; SYS_exit
    syscall

section .note.GNU-stack noalloc noexec nowrite progbits