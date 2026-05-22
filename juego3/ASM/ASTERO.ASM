.model small

extrn astX:word
extrn astY:word
extrn puntos:word

.code

public DibAst

DibAst proc

    ; =====================================
    ; COLOR SEGUN PUNTOS
    ; =====================================

    mov ax,puntos

    mov bl,6
    div bl

    cmp ah,0
    je rojo

    cmp ah,1
    je verde

    cmp ah,2
    je amarillo

    cmp ah,3
    je azul

    cmp ah,4
    je gris

    jmp morado

rojo:
    mov al,12
    jmp dibujar

verde:
    mov al,10
    jmp dibujar

amarillo:
    mov al,14
    jmp dibujar

azul:
    mov al,9
    jmp dibujar

gris:
    mov al,8
    jmp dibujar

morado:
    mov al,13

dibujar:

    mov ah,0Ch

    ; =========================
    ; ASTEROIDE REDONDO
    ; =========================

    mov si,0

fila:

    mov di,0

columna:

    mov cx,astX
    add cx,di

    mov dx,astY
    add dx,si

    int 10h

    inc di
    cmp di,8
    jne columna

    inc si
    cmp si,8
    jne fila

    ret

DibAst endp

end