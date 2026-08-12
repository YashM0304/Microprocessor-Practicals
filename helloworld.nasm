section .data
msg db 'Hello World',0AH
len equ $-msg

section .bss
section .text
global _start
	_start:
		mov edx,len; len->edx
		mov esi,msg; msg->edx
		mov edi,1; sys->output
		mov eax,1; sys->write
		syscall
mov rax ,60
syscall

