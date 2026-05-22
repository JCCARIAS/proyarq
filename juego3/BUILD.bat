@echo off

cls

echo ============================
echo COMPILANDO PROYECTO
echo ============================

cd asm

..\tasm data.asm
..\tasm main.asm
..\tasm video.asm
..\tasm nave.asm
..\tasm astero.asm
..\tasm bala.asm
..\tasm hud.asm
..\tasm gameovr.asm
..\tasm tecla.asm

cd ..

tlink asm\data.obj+asm\main.obj+asm\video.obj+asm\nave.obj+asm\astero.obj+asm\bala.obj+asm\hud.obj+asm\gameovr.obj+asm\tecla.obj

echo ============================
echo COMPILACION FINALIZADA
echo ============================

pause