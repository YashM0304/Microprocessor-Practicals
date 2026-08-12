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
	 	mov edx,len
	 	mov esi,msg
	 	mov edi,1
	 	mov eax,1
	 	syscall
	 	
	 	mov edx,4
	 	mov esi,num1
	 	mov edi,0
	 	mov eax,0
	 	syscall
	 	
	 	mov edx,len1
	 	mov esi,msg1
	 	mov edi,1
	 	mov eax,1
	 	syscall
	 	
	 	mov edx,4
	 	mov esi,num1
	 	mov edi,1
	 	mov eax,1
	 	syscall
	 	
	 	
	 	
mov rax,60
syscall
	 	
