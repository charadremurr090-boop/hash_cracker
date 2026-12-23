global _start

section .text
_start:
    mov  eax, 1          ; write
    mov  edi, 1          ; stdout
    lea  rsi, [rel msg]  ; адрес строки
    mov  edx, 13         ; длина
    syscall

    mov  eax, 60         ; exit
    xor  edi, edi
    syscall

msg: db "Hello, world", 10