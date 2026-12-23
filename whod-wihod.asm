; int main(int argc, char **argv)
; argv[1] — целевой хеш (hex), дальше — слова для перебора
global main
extern crack_hash
extern printf
extern strtoul

section .data
fmt_hit:  db "FOUND: %s (index %d)", 10, 0
fmt_miss: db "NOT FOUND", 10, 0

section .text
main:
    push ebp
    mov  ebp, esp

    mov  eax, [ebp+12]      ; argv
    push 0                  ; base=0 (авто)
    push 0                  ; endptr=NULL
    push dword [eax+4]      ; argv[1] — строка с хешем
    call strtoul
    add  esp, 12
    mov  ebx, eax           ; ebx = target

    ; вызов crack_hash(target, &argv[2], argc-2)
    mov  eax, [ebp+8]       ; argc
    sub  eax, 2             ; count
    push eax
    mov  eax, [ebp+12]
    add  eax, 8             ; &argv[2]
    push eax
    push ebx
    call crack_hash
    add  esp, 12

    cmp  eax, -1
    je   .miss

    ; printf(fmt_hit, argv[2+idx], idx)
    mov  ecx, eax           ; idx
    mov  edx, [ebp+12]
    mov  edx, [edx+ecx*4+8] ; argv[2+idx]
    push ecx
    push edx
    push fmt_hit
    call printf
    add  esp, 12
    jmp  .done

.miss:
    push fmt_miss
    call printf
    add  esp, 4

.done:
    xor  eax, eax
    pop  ebp
    ret