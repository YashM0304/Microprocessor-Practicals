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
msg1 db "Block before execution : ",0Ah
len1 equ $-msg1
msg2 db "Source Block : ",0Ah
len2 equ $-msg2
msg3 db "Destination Block : ",0Ah
len3 equ $-msg3
msg4 db "Block after execution : ",0Ah
len4 equ $-msg4
srblk db 00h,00h,00h,00h,00h
cnt equ 5
desblk db 01h,02h,03h,04h,05h
spacechar db ' '

section .bss
num2 resb 4

section .text
global _start
          _start:
                write msg1,len1
                write msg2,len2
                mov r8,srblk
                mov rcx,0
                mov rcx,cnt
                
                l3: push rcx
                     mov bl,[r8]
                     call display
                     write spacechar,1
                     inc r8
                     pop rcx
                     loop l3
                write msg3,len3
                mov r9,desblk
                mov rcx,0
                mov rcx,cnt
                
                l4: push rcx
                     mov bl,[r9]
                     call display
                     write spacechar,1
                     inc r9
                     pop rcx
                     loop l4
                
                l5: push rcx
                     mov bl,[r8]
                     call display
                     write spacechar,1
                     inc r8
                     pop rcx
                     loop l5
                write msg3,len3
                mov r8,srblk
                mov r9,desblk
                mov cl,cnt
                
                l6: mov al,[r8]
                     mov [r9],al
                     inc r8
                     inc r9
                     dec cl
                     loop l6
                mov r9,desblk
                mov rcx,0
                mov rcx,cnt
                
                l7: push rcx
                     mov bl,[r9]
                     call display
                     write spacechar,1
                     inc r9
                     pop rcx
                     loop l7
                     
                 exit
                 
                 
display:
        mov ecx,02
        mov edi,num2
        l1: rol bl,4
             mov al,bl
             and al,09h
             jbe l2
             add al,07h
        l2: add al,30h
             mov [edi],al
             inc edi
             dec ecx
             jnz l1
        write num2,02
        ret
                
                
                
                
                
                
                
                
