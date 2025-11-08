
; You may customize this and other start-up templates; 
; The location of this template is c:\emu8086\inc\0_com_template.txt

org 100h

.data
f dw ?
c dw 260d

.code
mov ax,@data
mov ds,ax
main proc
    mov ax,c
    mov bx,9
    mul bx
    mov bx,5
    div bx
    add ax,32
    sub ax, 1
    mov f,ax
    main endp
end main

ret




