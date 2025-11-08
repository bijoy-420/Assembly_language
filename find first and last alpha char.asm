
; You may customize this and other start-up templates; 
; The location of this template is c:\emu8086\inc\0_com_template.txt

org 100h

; add your code here
.data
str db 'stUDeNTs$' 
 
.code
main proc
       mov ax,@data
       mov ds,ax
       
       mov si,offset str
       
       mov ah,09
       int 21h 
       
       cmp [si],'$'
       je exit
       
       cmp [si],97
       jge small
       jmp first_big 
       
       
       small:
              inc si
              cmp [si],'$'
              je exit
              cmp [si],97
              jge small
              jmp first_big 
       
       
       first_big:
                mov dl,[si]
                mov ah,02
                int 21h
                jmp last_big
       
       
       last_big:
              inc si
              cmp [si],'$'
              je exit
              cmp [si],97
              jge last_big
              mov bl,[si]
              jmp last_big
       
       exit:  
              mov dl,bl
              mov ah, 02
              int 21h
              mov ah,4ch
              int 21h
       
       
        main endp
end main
       


ret




