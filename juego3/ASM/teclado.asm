.MODEL SMALL

PUBLIC TECLADO

.CODE

LEER_TECLADO PROC FAR
    ; Espera a que se presione una tecla
    MOV AH, 01H    ; Verifica si hay una tecla disponible
    INT 16H        ; Si no hay, regresa
    JZ NO_TECLA     ; Si no hay tecla, salta

    MOV AH, 00H    ; Leer la tecla presionada
    INT 16H        ; AH ahora contiene la tecla presionada

NO_TECLA:
    RET

LEER_TECLADO ENDP

END