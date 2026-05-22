.MODEL SMALL

PUBLIC MOVER_ASTEROIDES
PUBLIC DETECTAR_COLISIONES
PUBLIC DIBUJAR_ASTEROIDES

EXTRN astX:WORD, astY:WORD
EXTRN ast2X:WORD, ast2Y:WORD
EXTRN velocidad:BYTE
EXTRN score:WORD

EXTRN playerX:WORD, playerY:WORD
EXTRN balaX:WORD, balaY:WORD, balaActiva:BYTE
EXTRN vidas:BYTE
EXTRN impacto:BYTE

.CODE

; =========================
; MOVER ASTEROIDES
; =========================
MOVER_ASTEROIDES PROC FAR

    ; ASTEROIDE 1
    MOV AL, velocidad
    XOR AH, AH
    ADD astY, AX

    INC astX
    CMP astX, 310
    JLE A1
    MOV astX, 0
A1:

    CMP astY, 200
    JLE CHECK_A2
    MOV astY, 0
    MOV astX, 50

CHECK_A2:

    ; ASTEROIDE 2 (solo si score >= 150)
    MOV AX, score
    CMP AX, 150
    JL FIN_MOVE

    MOV AL, velocidad
    XOR AH, AH
    ADD ast2Y, AX

    DEC ast2X
    CMP ast2X, 0
    JGE A2_OK
    MOV ast2X, 300
A2_OK:

    CMP ast2Y, 200
    JLE FIN_MOVE
    MOV ast2Y, 0

FIN_MOVE:

    ; Dificultad progresiva
    MOV AX, score
    CMP AX, 30
    JB OK_SPEED
    MOV velocidad, 2

    CMP AX, 150
    JB OK_SPEED
    MOV velocidad, 3

OK_SPEED:
    RET

MOVER_ASTEROIDES ENDP

; =========================
; DIBUJAR ASTEROIDES
; =========================
DIBUJAR_ASTEROIDES PROC FAR

    ; Dibujo del primer asteroide
    MOV CX, astX
    MOV DX, astY
    MOV AL, 12
    MOV AH, 0CH
    INT 10H

    ; Dibujo del segundo asteroide (si score >= 150)
    MOV AX, score
    CMP AX, 150
    JL FIN_DRAW

    MOV CX, ast2X
    MOV DX, ast2Y
    MOV AL, 12
    MOV AH, 0CH
    INT 10H

FIN_DRAW:
    RET

DIBUJAR_ASTEROIDES ENDP

; =========================
; COLISIONES (SIN BUG DE VIDAS)
; =========================
DETECTAR_COLISIONES PROC FAR

    ; Cooldown para evitar múltiples daños
    CMP impacto, 0
    JNE COOLDOWN
    JMP CHECK_ALL

COOLDOWN:
    DEC impacto
    RET

CHECK_ALL:

    ; BALA VS ASTEROIDE 1
    CMP balaActiva, 1
    JNE NAVE

    MOV AX, balaX
    CMP AX, astX
    JL NAVE
    MOV BX, astX
    ADD BX, 10
    CMP AX, BX
    JG NAVE

    MOV AX, balaY
    CMP AX, astY
    JL NAVE
    MOV BX, astY
    ADD BX, 10
    CMP AX, BX
    JG NAVE

    ; Impacto de bala
    MOV balaActiva, 0
    MOV astY, 0
    MOV astX, 50
    INC score
    RET

NAVE:

    ; NAVE VS ASTEROIDE 1
    MOV AX, playerX
    ADD AX, 20
    CMP AX, astX
    JL AST2

    MOV AX, astX
    ADD AX, 10
    CMP playerX, AX
    JG AST2

    MOV AX, playerY
    ADD AX, 20
    CMP AX, astY
    JL AST2

    MOV AX, astY
    ADD AX, 10
    CMP playerY, AX
    JG AST2

    ; Solo se pierde una vida por impacto
    DEC vidas
    MOV impacto, 5
    MOV astY, 0
    MOV astX, 50

AST2:

    ; Asteroide 2 (desde 150 puntos)
    MOV AX, score
    CMP AX, 150
    JL FIN_COL

    MOV AX, playerX
    ADD AX, 20
    CMP AX, ast2X
    JL FIN_COL

    MOV AX, ast2X
    ADD AX, 10
    CMP playerX, AX
    JG FIN_COL

    MOV AX, playerY
    ADD AX, 20
    CMP AX, ast2Y
    JL FIN_COL

    MOV AX, ast2Y
    ADD AX, 10
    CMP playerY, AX
    JG FIN_COL

    DEC vidas
    MOV impacto, 5
    MOV ast2Y, 0

FIN_COL:
    RET

DETECTAR_COLISIONES ENDP

END