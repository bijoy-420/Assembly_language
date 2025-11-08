
; You may customize this and other start-up templates; 
; The location of this template is c:\emu8086\inc\0_com_template.txt



;Fahrenheit to Celcius
org 100h

.data
f dw 1000d
c dw ?

.code
mov ax,@data
mov ds,ax
main proc
    mov ax,f
    sub ax,32
    mov bx,5
    mul bx
    mov bx,9
    div bx
    add ax,1
    mov c,ax
    main endp
end main
ret
     




