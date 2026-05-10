@echo off

for /f "tokens=1-3 delims=/" %%a in ("%date%") do (
    set dia=%%a
    set mes=%%b
    set ano=%%c
)

set /a senha=(dia * mes) + ano

echo SENHA DO DIA: %senha% !!!
pause
