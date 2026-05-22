.model small

extrn navX:word
extrn balX:word
extrn balY:word
extrn balAct:byte
extrn navY:word

.code

public LeeTecla

LeeTecla proc

    mov ah,01h
    int 16h

    jz salir

    mov ah,00h
    int 16h

    ; izquierda

    cmp ah,4Bh
    jne derecha

    sub navX,5

derecha:

    ; derecha

    cmp ah,4Dh
    jne disparo

    add navX,5

disparo:

    ; espacio

    cmp al,32
    jne salir

    cmp balAct,1
    je salir

    mov ax,navX
    add ax,10
    mov balX,ax

    mov ax,navY
    mov balY,ax

    mov balAct,1

salir:

    ret

LeeTecla endp

end