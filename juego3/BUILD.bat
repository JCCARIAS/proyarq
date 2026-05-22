@echo off

cd asm

..\tasm main.asm
..\tasm video.asm
..\tasm data.asm
..\tasm nave.asm
..\tasm astero.asm
..\tasm bala.asm
..\tasm gameovr.asm

..\tlink main.obj+video.obj+data.obj+nave.obj+astero.obj+bala.obj+gameovr.obj

cd ..

pause