ORG 0100h
.DATA
MSG1 DB 'Enter a number: $'
MSG2 DB 'Number is zero. $'
MSG3 DB 'Number is grater than zero$'
;MSG4 DB 'LARGEST : $'
X DB ?


.CODE
MAIN PROC
    MOV AX , @DATA
    MOV DS , AX
    

    
    ;MSG1
    MOV AH,9
    LEA DX,MSG1
    INT 21H
    
    ; INPUT
    MOV AH,1
    INT 21H
    MOV X,AL
    SUB AL,'0'
    MOV CL,AL
    JZ NEXT 
    ;NEWLINE
    MOV AH,2
    MOV DL,10D
    INT 21H
    MOV DL,13D
    INT 21H
    
    ;MSG1
    MOV AH,9
    LEA DX,MSG3
    INT 21H 
    JMP EXIT
    
    
    
NEXT: 
    
    
    ;NEWLINE
    MOV AH,2
    MOV DL,10D
    INT 21H
    MOV DL,13D
    INT 21H
    
    ;MSG1
    MOV AH,9
    LEA DX,MSG2
    INT 21H 
    
EXIT:    
    


    MAIN ENDP  
END MAIN   
RET         












