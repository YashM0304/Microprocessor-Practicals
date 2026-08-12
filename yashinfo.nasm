section .data
msg1 db 'Hello I am Yash Malpathak',0AH
len1 equ $-msg1
msg2 db 'I study S.E. Computer Engg. at R.H. Sapat College OF Engineering ',0AH
len2 equ $-msg2
msg3 db 'Division B ',0AH
len3 equ $-msg3
msg4 db 'Roll Number : 55 ',0AH
len4 equ $-msg4

section .bss
section .text
global _start
	_start:
		mov edx,len1
		mov esi,msg1
		mov edi,1
		mov eax,1
		syscall
		
		mov edx,len2
		mov esi,msg2
		mov edi,1
		mov eax,1
		syscall
		
		mov edx,len3
		mov esi,msg3
		mov edi,1
		mov eax,1
		syscall
		
		mov edx,len4
		mov esi,msg4 
		mov edi,1
		mov eax,1
		syscall
		
mov rax ,60
syscall

