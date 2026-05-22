.MODEL SMALL

PUBLIC MOVER_BALA
PUBLIC DIBUJAR_BALA

EXTRN balaX:WORD
EXTRN balaY:WORD
EXTRN balaActiva:BYTE

.CODE

; ======================================
; MOVER BALA
; ======================================
MOVER_BALA PROC FAR

    CMP balaActiva,1
    JNE FIN

    SUB balaY,5

    CMP balaY,0
    JG FIN

    MOV balaActiva,0

FIN:
    RET

MOVER_BALA ENDP

; ======================================
; DIBUJAR BALA (modo 13h)
; ======================================
DIBUJAR_BALA PROC FAR

    CMP balaActiva,1
    JNE FIN2

    MOV CX,balaX
    MOV DX,balaY

    MOV AL,15
    MOV AH,0CH
    INT 10H

FIN2:
    RET

DIBUJAR_BALA ENDP

END