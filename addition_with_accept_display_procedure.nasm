%macro write 2
	mov edx,%1
	mov esi,%2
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
msg db 'Sum = ' ,0AH
len equ $-msg 
msg1 db '  ' ,0AH
len1 equ $-msg1
msg2 db 'Enter first number : ' ,0AH
len2 equ $-msg2
msg3 db 'Enter second number : ' ,0AH
len3 equ $-msg3
section .bss
sum resb 4
num1 resb 2
num2 resb 4

section .text
	global  _start
		_start:
			write len2,msg2		
	        	read 2,num1
	        	call accept
	        	mov al,[bl]
	        	
	        	write len3,msg3
			read 2,num1
			call accept
			mov al,[bl]
			
			add eax,ebx; add destination,source
			mov [sum],eax
					
			write len,msg
					
			write 4,sum
			write len1,msg1
					
mov rax,60
syscall
accept: mov bx,0
	mov ecx,2
	mov esi,num1
L1: 	shl bl,4
	mov al,[esi]
	cmp al,39h
	jbe L2
	sub al,07h
L2:	sub al,30h
	add bl,al
	inc esi
	dec esx
	jnz L1
	ret
disp:	mov bl,[sum]
	mov ecx,2
	mov edi,num2
L5:	rol bl,4
	mov al,bl
	and al,0Fh
	cmp al,09h
	jbe L4
	add al,07h
L4:	add al,30h
	mov [edi],al
	inc edi
	dec ecx
	jnz l5
	write 2,num2
	ret
	
	
					
					
				
