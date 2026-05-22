.model small

.code

; =========================================
; EXPORTAR PROCEDIMIENTOS
; =========================================

public Limpiar
public Pixel

; =========================================
; LIMPIAR PANTALLA
; =========================================

Limpiar proc

    mov ax,0A000h
    mov es,ax

    xor di,di

    mov cx,64000

    mov al,0

rep stosb

    ret

Limpiar endp

; =========================================
; DIBUJAR PIXEL
; =========================================

; ENTRADA:
; CX = X
; DX = Y
; AL = COLOR

Pixel proc

    mov ah,0Ch

    int 10h

    ret

Pixel endp

end