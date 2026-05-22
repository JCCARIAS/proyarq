.model small

extrn astX:word
extrn astY:word
extrn puntos:word

.code

public DibAst

DibAst proc

    ; =====================================
    ; CAMBIO DE COLOR
    ; =====================================

    mov ax,puntos

    mov bl,6
    div bl

    ; residuo en AH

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

    ; =====================================
    ; FILA 1
    ; =====================================

    mov cx,astX
    add cx,4

    mov dx,astY

    int 10h

    mov cx,astX
    add cx,5

    int 10h

    mov cx,astX
    add cx,6

    int 10h

    ; =====================================
    ; FILA 2
    ; =====================================

    mov si,2

fila2:

    mov cx,astX
    add cx,si

    mov dx,astY
    add dx,1

    int 10h

    inc si
    cmp si,9
    jne fila2

    ; =====================================
    ; CENTRO GRANDE
    ; =====================================

    mov si,0

fila3:

    mov di,0

fila4:

    mov cx,astX
    add cx,di

    mov dx,astY
    add dx,si
    add dx,2

    int 10h

    inc di
    cmp di,12
    jne fila4

    inc si
    cmp si,6
    jne fila3

    ; =====================================
    ; FILA ABAJO
    ; =====================================

    mov si,2

fila5:

    mov cx,astX
    add cx,si

    mov dx,astY
    add dx,8

    int 10h

    inc si
    cmp si,9
    jne fila5

    ; =====================================
    ; ULTIMA FILA
    ; =====================================

    mov cx,astX
    add cx,4

    mov dx,astY
    add dx,9

    int 10h

    mov cx,astX
    add cx,5

    int 10h

    mov cx,astX
    add cx,6

    int 10h

    ret

DibAst endp

end