
; You may customize this and other start-up templates; 
; The location of this template is c:\emu8086\inc\0_com_template.txt

org 100h

.data
.code
main proc
     mov ah,01
     int 21h
    
     mov bl,al
     
     ;Print New line
     
     mov ah,02
     mov dl,10
     int 21h
     
     mov dl,13
     int 21h
    
     cmp bl,97
     jge small_to_Big
    
        
     Big_to_small:
     
        add bl,32
        
        mov ah,02
        mov dl,bl
        int 21h
        jmp exit 

    
     small_to_Big:  
        sub bl,32
        
        mov ah,02
        mov dl,bl
        int 21h
        
     exit:
        mov ah,4ch
        int 21h   
    
    main endp  



ret




