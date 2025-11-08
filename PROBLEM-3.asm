ORG 0100h
.DATA
MSG1 DB 'Enter first number: $'
MSG2 DB 'Enter second number: $'
MSG3 DB 'Enter third number: $'
MSG4 DB 'Largest : $'
X DB ?
Y DB ?
Z DB ?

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
    
    ; INPUT
    MOV AH,1
    INT 21H
    MOV Y,AL 
    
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
    
    ; INPUT
    MOV AH,1
    INT 21H
    MOV Z,AL
      
     ;CALCULATE MAXIMUM 
    
    MOV AL,X
    MOV BL,Y
    MOV CL,AL
    
    CMP BL,CL 
    JG NEXT1
    JMP NEXT2: 
    
     
    
    
NEXT1:
   MOV CL ,BL
   
NEXT2:
   MOV AL,Z
   CMP CL,AL
   JG NEXT
   MOV CL,AL
   
    
    
     
     
     
    
    NEXT: 
     ;NEWLINE
    MOV AH,2
    MOV DL,10D
    INT 21H
    MOV DL,13D
    INT 21H
    
    ;MSG3
    MOV AH,9
    LEA DX,MSG4
    INT 21H 
    ;OUTPUT
    MOV AH,2
    MOV DL,CL
    INT 21H



    MAIN ENDP  
END MAIN   
RET         







