
; You may customize this and other start-up templates; 
; The location of this template is c:\emu8086\inc\0_com_template.txt
;how to show user input and output

org 100h

; add your code here 
.data
string db 'my name is sabbir$'
 
.code
main proc   
    ;input section
    mov ah,01
    int 21h        
            
    mov bl,al
    
    ;new line
    mov ah,02
    mov dl,13
    int 21h
    
    ;carriage return
    mov ah,02
    mov dl,10
    int 21h
    
    ;output section        
    mov ah,02  
    mov dl,bl
    int 21h  
    
     ;new line
    mov ah,02
    mov dl,13
    int 21h
    
    ;carriage return
    mov ah,02
    mov dl,10
    int 21h
    
    mov ah,09
    lea dx,string
    int 21h
ret




