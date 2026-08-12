section .data
msg db 'Displaying 9 Stars', 0AH
len equ $-msg
s2 times 9 db '*'
section .text
	global _start
		_start:
			mov edx,len
			mov esi,msg
			mov edi,1
			mov eax,1
			syscall
			mov edx,9
			mov esi,s2
			mov edi,1
			mov eax,1
			syscall
mov eax,60
syscall
