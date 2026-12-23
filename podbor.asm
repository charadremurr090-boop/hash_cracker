; int crack_hash(uint32_t target, char **words, int count)
; возврат: индекс найденного слова или -1
global crack_hash
extern hash_one

section .text
crack_hash:
    push ebp
    mov  ebp, esp
    push esi
    push edi
    push ebx

    mov  ebx, [ebp+8]       ; target
    mov  esi, [ebp+12]      ; words (массив указателей)
    mov  edi, [ebp+16]      ; count
    xor  ecx, ecx           ; i = 0

.loop:
    cmp  ecx, edi           ; i < count?
    jge  .not_found

    push ecx                ; сохранить i
    push dword [esi+ecx*4]  ; words[i] — база+индекс*4
    call hash_one
    add  esp, 4
    pop  ecx

    cmp  eax, ebx           ; hash == target?
    je   .found

    inc  ecx
    jmp  .loop

.found:
    mov  eax, ecx           ; вернуть индекс
    jmp  .exit

.not_found:
    mov  eax, -1

.exit:
    pop  ebx
    pop  edi
    pop  esi
    pop  ebp
    ret