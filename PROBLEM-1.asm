ORG 0100h
.DATA


.CODE
MAIN PROC
    MOV AX , @DATA
    MOV DS , AX
    MOV AH,2
    MOV DL,0
    MOV CX,256
    
PRINT_LOOP:
    INT 21H
    INC DL
    MOV BX,CX
    JNZ PRINT_LOOP



    MAIN ENDP  
END MAIN   
RET         





