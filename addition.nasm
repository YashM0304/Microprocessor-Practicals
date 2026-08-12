%macro write 2
	mov edx,%1
	mov esi,%2
	mov edi,1
	mov eax,1
	syscall
%endmacro

section .data
msg db 'Sum = ' ,0AH
len equ $-msg 
msg1 db '  ' ,0AH
len1 equ $-msg1
section .bss
sum resb 4

section .text
	global  _start
				_start:
					
					mov eax,'2'
					mov ebx,'1'
					add eax,ebx; add destination,source
					mov [sum],eax
					
					write len,msg
					
					write 4,sum
					write len1,msg1
					
mov rax,60
syscall

					
					
				
