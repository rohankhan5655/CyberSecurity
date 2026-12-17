
.intel_syntax noprefix
.global _start

.section .data
path:
    .asciz "file.txt"

.section .bss
buffer:
    .skip 1024

.section .text
_start:
   #open syscall
    mov rax, 2
    lea rdi, [rip+path]
    xor rsi, rsi
    xor rdx, rdx
    syscall

   #return FD
    mov r12, rax
    

read_loop:

    #read syscall
    mov rax, 0
    mov rdi, r12
    lea rsi, [rip+buffer]
    mov rdx, 1024
    syscall

    #return rdx
    mov r9, rax
     test rax, rax
    jle close_file

    #write syscall
    mov rax, 1
    mov rdi, 1
    lea rsi, [rip+buffer]
    mov rdx, r9
    syscall
    
   jmp read_loop  
  
close_file:
    #close file syscall
    mov rax, 3
    mov rdi, r12
    syscall
   
   #exit program syscall
    mov rax, 60
    xor rdi, rdi
    syscall
