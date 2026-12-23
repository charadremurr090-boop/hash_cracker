; uint32_t hash_one(const char *s)
global hash_one

section .text
hash_one:
    push ebp
    mov  ebp, esp
    push esi

    mov  esi, [ebp+8]       ; параметр: указатель на строку
    mov  eax, 0             ; h = 0

.loop:
    movzx ecx, byte [esi]   ; c = *s
    test ecx, ecx
    jz   .done
    imul eax, eax, 31       ; h = h*31 + c
    add  eax, ecx
    inc  esi
    jmp  .loop

.done:
    pop  esi
    pop  ebp
    ret