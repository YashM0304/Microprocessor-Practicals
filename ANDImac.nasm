%macro write 2
		mov edx,len
	 	mov esi,msg
	 	mov edi,1
	 	mov eax,1
	 	syscall
%endmacro
                    
       %macro read 2            
                    mov edx,4
	 	mov esi,num1
	 	mov edi,0
	 	mov eax,0
	 	syscall
	 %endmacro




section .data
msg db 'Enter a number : ',0AH
len equ $-msg
msg1 db 'The given number is : ',0AH
len1 equ $-msg1

section .bss
num1 resb 4
section .text

global _start
	 _start:
	 write len,msg
	 read 4,num1
	 write len1,msg1
	 read 4,num1
	 
mov rax,60
syscall
