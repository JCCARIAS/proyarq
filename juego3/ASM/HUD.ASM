.model small

extrn vidas:byte
extrn puntos:word
extrn fuel:byte

.data

txtUMG db 'UMG ',0
txtPts db ' Puntos: ',0
txtFuel db ' Fuel: ',0

.code

public DibHUD

; =========================================
; PRINT CHAR
; =========================================

PrintChar proc

    mov ah,0Eh
    mov bh,0
    mov bl,15
    int 10h

    ret

PrintChar endp

; =========================================
; PRINT TXT
; =========================================

PrintTxt proc

sig:

    mov al,[si]

    cmp al,0
    je salirTxt

    call PrintChar

    inc si

    jmp sig

salirTxt:

    ret

PrintTxt endp

; =========================================
; PRINT NUM
; =========================================

PrintNum proc

    mov bx,10
    xor cx,cx

dividir:

    xor dx,dx

    div bx

    push dx

    inc cx

    cmp ax,0
    jne dividir

mostrar:

    pop dx

    add dl,48

    mov al,dl

    call PrintChar

    loop mostrar

    ret

PrintNum endp

; =========================================
; HUD
; =========================================

DibHUD proc

    mov ah,02h
    mov bh,0
    mov dh,24
    mov dl,1
    int 10h

    mov si,offset txtUMG
    call PrintTxt

    mov al,' '
    call PrintChar

    ; vidas

    mov al,vidas
    add al,48
    call PrintChar

    ; puntos

    mov si,offset txtPts
    call PrintTxt

    mov ax,puntos
    call PrintNum

    ; fuel

    mov si,offset txtFuel
    call PrintTxt

    xor ax,ax
    mov al,fuel

    call PrintNum

    ret

DibHUD endp

end