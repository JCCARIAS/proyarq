.model small

extrn navX:word
extrn navY:word

.code

public DibNave

DibNave proc

    mov ah,0Ch

    ; =====================================
    ; CABINA AZUL
    ; =====================================

    mov al,11

    mov si,0

cabina1:

    mov cx,navX
    add cx,10
    add cx,si

    mov dx,navY
    add dx,1

    int 10h

    inc si
    cmp si,4
    jne cabina1

    ; =====================================
    ; PUNTA
    ; =====================================

    mov cx,navX
    add cx,12

    mov dx,navY

    int 10h

    ; =====================================
    ; CUERPO BLANCO
    ; =====================================

    mov al,15

    mov si,0

fila1:

    mov di,0

fila2:

    mov cx,navX
    add cx,5
    add cx,di

    mov dx,navY
    add dx,si
    add dx,2

    int 10h

    inc di
    cmp di,16
    jne fila2

    inc si
    cmp si,10
    jne fila1

    ; =====================================
    ; ALA IZQUIERDA
    ; =====================================

    mov si,0

alaI:

    mov cx,navX
    add cx,si

    mov dx,navY
    add dx,7
    add dx,si

    int 10h

    inc si
    cmp si,8
    jne alaI

    ; =====================================
    ; ALA DERECHA
    ; =====================================

    mov si,0

alaD:

    mov cx,navX
    add cx,24
    sub cx,si

    mov dx,navY
    add dx,7
    add dx,si

    int 10h

    inc si
    cmp si,8
    jne alaD

    ; =====================================
    ; MOTORES ROJOS
    ; =====================================

    mov al,4

    mov cx,navX
    add cx,8

    mov dx,navY
    add dx,12

    int 10h

    mov cx,navX
    add cx,16

    int 10h

    ; =====================================
    ; FUEGO MOTORES
    ; =====================================

    mov al,14

    mov cx,navX
    add cx,8

    mov dx,navY
    add dx,13

    int 10h

    mov cx,navX
    add cx,16

    int 10h

    ret

DibNave endp

end