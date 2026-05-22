.model small

extrn balX:word
extrn balY:word
extrn balAct:byte

.code

public DibBala

DibBala proc

    cmp balAct,1
    jne fin

    mov ah,0Ch

    ; =====================================
    ; LASER VERDE
    ; =====================================

    mov al,10

    mov si,0

laser1:

    mov cx,balX

    mov dx,balY
    sub dx,si

    int 10h

    mov cx,balX
    inc cx

    int 10h

    inc si
    cmp si,10
    jne laser1

fin:

    ret

DibBala endp

end