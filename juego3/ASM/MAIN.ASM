.model small
.stack 100h

; =========================================
; EXTERNOS
; =========================================

extrn Limpiar:proc
extrn DibNave:proc
extrn DibAst:proc
extrn DibBala:proc
extrn DibHUD:proc
extrn GameOver:proc

extrn navX:word
extrn navY:word
extrn astX:word
extrn astY:word
extrn balX:word
extrn balY:word
extrn balAct:byte
extrn puntos:word
extrn vidas:byte
extrn fuel:byte

.code

start:

    mov ax,@data
    mov ds,ax

    ; =====================================
    ; MODO GRAFICO
    ; =====================================

    mov ax,0013h
    int 10h

; =====================================
; LOOP PRINCIPAL
; =====================================

mainLoop:

    call Limpiar

    ; =====================================
    ; DIBUJAR
    ; =====================================

    call DibAst
    call DibBala
    call DibNave
    call DibHUD

    ; =====================================
    ; FUEL
    ; =====================================

    dec fuel

    cmp fuel,0
    jne moverAst

    call GameOver

; =====================================
; MOVER ASTEROIDE
; =====================================

moverAst:

    add astY,1

    ; movimiento erratico

    mov ax,astY
    mov bl,2
    div bl

    cmp ah,0
    je derechaAst

    dec astX
    jmp seguirAst

derechaAst:

    inc astX

seguirAst:

    cmp astY,170
    jle moverBala

    mov astY,10

    dec vidas

    cmp vidas,0
    jne moverBala

    call GameOver

; =====================================
; MOVER BALA
; =====================================

moverBala:

    cmp balAct,1
    jne colision

    sub balY,4

    cmp balY,0
    jg colision

    mov balAct,0

; =====================================
; COLISION
; =====================================

colision:

    cmp balAct,1
    jne teclado

    mov ax,balX

    cmp ax,astX
    jl teclado

    mov bx,astX
    add bx,12

    cmp ax,bx
    jg teclado

    mov ax,balY

    cmp ax,astY
    jl teclado

    mov bx,astY
    add bx,12

    cmp ax,bx
    jg teclado

    ; impacto

    mov balAct,0
    mov astY,10

    inc puntos

    ; recargar fuel

    add fuel,5

    cmp fuel,100
    jle teclado

    mov fuel,100

; =====================================
; TECLADO
; =====================================

teclado:

    mov ah,01h
    int 16h

    jz continuar

    mov ah,00h
    int 16h

    ; izquierda

    cmp ah,4Bh
    jne derecha

    sub navX,5

    cmp navX,0
    jge derecha

    mov navX,0

derecha:

    ; derecha

    cmp ah,4Dh
    jne espacio

    add navX,5

    cmp navX,300
    jle espacio

    mov navX,300

espacio:

    ; disparo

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

    ; ESC

    cmp al,27
    jne continuar

    mov ax,0003h
    int 10h

    mov ax,4C00h
    int 21h

continuar:

    ; delay

    mov cx,10000

delay:

    loop delay

    jmp mainLoop

end start