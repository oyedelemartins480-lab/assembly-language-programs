# Sum an array with a loop. x86-64 Linux, AT&T syntax.
    .data
nums:   .quad 3, 9, 4, 12, 7
fmt:    .asciz "sum = %ld\n"
    .text
    .globl main
main:
    sub     $8, %rsp
    xor     %rax, %rax          # total
    xor     %rcx, %rcx          # index
    lea     nums(%rip), %rdx
loop:
    add     (%rdx,%rcx,8), %rax
    inc     %rcx
    cmp     $5, %rcx
    jl      loop
    mov     %rax, %rsi
    lea     fmt(%rip), %rdi
    xor     %eax, %eax
    call    printf@PLT
    add     $8, %rsp
    xor     %eax, %eax
    ret
    .section .note.GNU-stack,"",@progbits
