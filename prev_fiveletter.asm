org 0100h
.data 
x db "Enter a character:$"
a db ?

.code
main proc 
       mov ax,@data 
       mov ds,ax
       
       mov ah,09      ;print message
       lea dx,x
       int 21h
       
       
        mov ah,01   ;input a character
        int 21h
        mov bl,al   
        
        
        mov ah,02     ;newline 
        mov dl,10
        int 21h
        mov dl,13
        int 21h
        
        mov al,bl
        mov cx,0
        cmp al,'A'
        jl exit
        cmp al,'Z'
        jg step2
        
        add al,32
        mov a,al
        jmp step1
        
        step1:  
              cmp cx,5
              jge newline
              cmp al,'z'
              je first1
              cmp al,'Z'
              je first1
              mov bl,al
              inc bl
              cmp bl,'z'
              je next1
              cmp bl,'Z'
              je next1
              inc al
              mov ah,02
              mov dl,al
              int 21h
              inc cx
              jmp step1
              
         step2:
              cmp al,'a'
              jl exit
              cmp al,'z'
              jg exit
              sub ah,32
              mov a,al
              jmp step1
              
         next1:
              inc al
              inc cx
              mov ah,02
              mov dl,al
              int 21h
              sub al,26
              jmp step1
              
         first1:
              sub al,26
              jmp step1
              
         newline:
              mov ah,02
              mov dl,10
              int 21h
              mov dl,13
              int 21h
              mov al,a
              mov cx,0
              jmp prev_letter
              
              
         prev_letter:
              cmp cx,5
              jge exit
              cmp al,'a'
              je start
              cmp al,'A'
              je start
              mov bl,al
              dec bl
              cmp bl,a
              je next2
              cmp bl,'A'
              je next2
              dec al
              
              mov ah,02
              mov dl,al
              int 21h
              inc cx
              jmp prev_letter
              
          start:
              add al,26
              jmp prev_letter
              
              
           next2:
              dec al
              inc cx
              mov ah,02
              mov dl,al
              int 21h
              add al,26
              jmp prev_letter
              
              
           exit:
              mov ah,4ch
              int 21h
              
              
           main endp
           end main
           ret
        