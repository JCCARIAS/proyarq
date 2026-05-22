.MODEL SMALL

EXTRN vidas:BYTE
EXTRN score:WORD

PUBLIC DIBUJAR_HUD

.CODE

DIBUJAR_HUD PROC FAR

    ; =========================
    ; VIDAS (UMG)
    ; =========================

    MOV AH,02H
    MOV BH,0
    MOV DH,24
    MOV DL,0
    INT 10H

    CMP vidas,3
    JE UMG

    CMP vidas,2
    JE UM

    CMP vidas,1
    JE U

    JMP GAMEOVER

UMG:
    MOV AL,'U'
    MOV AH,0EH
    INT 10H
    MOV AL,'M'
    INT 10H
    MOV AL,'G'
    INT 10H
    JMP SHOW_SCORE

UM:
    MOV AL,'U'
    INT 10H
    MOV AL,'M'
    INT 10H
    JMP SHOW_SCORE

U:
    MOV AL,'U'
    INT 10H
    JMP SHOW_SCORE

GAMEOVER:
    RET

; =========================
; SCORE (ARREGLADO)
; =========================

SHOW_SCORE:

    MOV AH,02H
    MOV DH,24
    MOV DL,30
    INT 10H

    MOV AX,score

    ; convertir simple (0-9)
    CMP AX,9
    JBE OK

    MOV AL,'9'
    JMP PRINT

OK:
    ADD AL,30H

PRINT:
    MOV AH,0EH
    INT 10H

    RET

DIBUJAR_HUD ENDP

END