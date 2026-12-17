.intel_syntax noprefix

.global atoi

atoi:

   xor eax,eax

loop_start:
    movzx edx, byte ptr [rdi]
    test edx,edx
    jz loop_end
    sub edx, 0x30
    imul eax,10
    add eax,edx
    add rdi,1
    jmp loop_start

loop_end:
ret
