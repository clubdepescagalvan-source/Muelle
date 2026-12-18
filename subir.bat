@echo off
:bucle
echo ---------------------------------------------------------
echo [INFO] Iniciando viaje automatico a internet...
echo ---------------------------------------------------------

"C:\Program Files\Git\cmd\git.exe" status >nul 2>&1
if %errorlevel% neq 0 (
    echo [AVISO] Error detectado en Git. Reparando automaticamente...
    del /f /q .git\index >nul 2>&1
    del /f /q .git\refs\heads\main >nul 2>&1
    "C:\Program Files\Git\cmd\git.exe" fetch origin
    "C:\Program Files\Git\cmd\git.exe" reset --soft origin/main
)

"C:\Program Files\Git\cmd\git.exe" add .
"C:\Program Files\Git\cmd\git.exe" commit -m "Muelle en vivo"
"C:\Program Files\Git\cmd\git.exe" push -f origin main
echo ---------------------------------------------------------
echo [OK] Foto subida. Durmiendo por 5 minutos...
echo ---------------------------------------------------------
timeout /t 300 /nobreak
goto bucle