# Reverse a string in place, then print it.
    .data
text:   .asciz "assembly"
    .text
    .globl main
main:
    sub     $8, %rsp
    lea     text(%rip), %rsi    # left end
    mov     %rsi, %rdi
find_end:
    cmpb    $0, (%rdi)
    je      swap
    inc     %rdi
    jmp     find_end
swap:
    dec     %rdi                # right end
    cmp     %rdi, %rsi
    jae     done
    mov     (%rsi), %al
    mov     (%rdi), %cl
    mov     %cl, (%rsi)
    mov     %al, (%rdi)
    inc     %rsi
    jmp     swap
done:
    lea     text(%rip), %rdi
    call    puts@PLT
    add     $8, %rsp
    xor     %eax, %eax
    ret
    .section .note.GNU-stack,"",@progbits
