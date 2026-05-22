.MODEL SMALL

PUBLIC MOVER_NAVE
PUBLIC DIBUJAR_NAVE

EXTRN playerX:WORD
EXTRN playerY:WORD

.CODE

; =========================
; MOVER NAVE (TECLADO)
; AH viene desde LEER_TECLADO
; =========================
MOVER_NAVE PROC FAR

    CMP AH,4BH      ; izquierda
    JNE RIGHT
    CMP playerX,0
    JLE FIN
    SUB playerX,2
    JMP FIN

RIGHT:
    CMP AH,4DH     ; derecha
    JNE UP
    CMP playerX,300
    JGE FIN
    ADD playerX,2
    JMP FIN

UP:
    CMP AH,48H
    JNE DOWN
    CMP playerY,0
    JLE FIN
    SUB playerY,2
    JMP FIN

DOWN:
    CMP AH,50H
    JNE FIN
    CMP playerY,180
    JGE FIN
    ADD playerY,2

FIN:
    RET

MOVER_NAVE ENDP

; =========================
; DIBUJAR NAVE
; =========================
DIBUJAR_NAVE PROC FAR

    MOV CX,playerX
    MOV DX,playerY

    MOV AL,10
    MOV AH,0CH
    INT 10H

    RET

DIBUJAR_NAVE ENDP

END