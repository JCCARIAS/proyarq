.MODEL SMALL

PUBLIC playerX, playerY
PUBLIC score, vidas, fuel
PUBLIC astX, astY, ast2X, ast2Y
PUBLIC velocidad
PUBLIC balaX, balaY, balaActiva
PUBLIC impacto

.DATA

playerX DW 150
playerY DW 150

score DW 0
vidas DB 3
fuel DB 100

velocidad DB 1

balaX DW 0
balaY DW 0
balaActiva DB 0

astX DW 50
astY DW 0

ast2X DW 200
ast2Y DW 0

impacto DB 0

END