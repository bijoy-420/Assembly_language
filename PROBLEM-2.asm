ORG 0100h
.DATA
MSG3 DB 'LARGEST : $'
X DW 4 
Y DW 8

.CODE
MAIN PROC
    MOV AX , @DATA
    MOV DS , AX 
    
    MOV AX , X
    MOV BX , Y
    MOV CX,AX 
    
    CMP CX,BX 
    JG NEXT 
    MOV CX,BX     
    
    NEXT:  
    
    ;MSG3
    MOV AH,9
    LEA DX,MSG3
    INT 21H 
    
    ;OUTPUT
    MOV AH,2
    MOV DL,CL
    ADD DL,'0'
    INT 21H

    MAIN ENDP  
END MAIN   
RET         








