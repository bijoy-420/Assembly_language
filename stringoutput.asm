
; You may customize this and other start-up templates; 
; The location of this template is c:\emu8086\inc\0_com_template.txt

org 100h

; add your code here
                    
.data
 str db 'Hey! How are you $'
  
 
.code
main proc
       mov ax,@data
       mov ds,ax
       mov cx,5 
       
       
       loop1: 
       lea dx,str
       ;string output
       mov ah,09        
       int 21h
       
       ;new line
       
       mov ah,02
       mov dl,10
       int 21h
       
       mov dl,13
       int 21h
       loop loop1
      
       
       
ret




