%macro write 2

		mov edx,%1
		mov esi,%2
		mov edi,1
		mov eax,1
		syscall
%endmacro


%macro exit 0
	mov rax,60
	syscall
%endmacro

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
		write len1,msg1
		write len2,msg2
		write len3,msg3
		write len4,msg4

exit

