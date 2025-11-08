
; You may customize this and other start-up templates; 
; The location of this template is c:\emu8086\inc\0_com_template.txt

org 100h

; add your code here 
.data

.code

;input a single character

mov ah,01
int 21h

mov bl,al
mov cx,5

;new line

mov ah,02
mov dl,10
int 21h

mov dl,13
int 21h

cmp bl,91
jge small_to_big
add bl,33

big_to_small:
      
       
       mov ah,02
       
       mov dl,bl
       int 21h
       inc bl 
       loop big_to_small
       jmp exit
       
small_to_big:
       sub bl,31
   big:
       mov ah,02
       
       mov dl,bl
       int 21h 
       inc bl
       loop big
exit:
       mov ah,4ch
       int 21h

ret




