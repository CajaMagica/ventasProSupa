@echo off
echo ========================================
echo   Mi Arte Bolivia - Servidor Local
echo ========================================
echo.
echo Iniciando servidor en http://localhost:8080
echo.
echo Abre en tu navegador:
echo   Sitio publico: http://localhost:8080/index.html
echo   Admin panel:   http://localhost:8080/admin.html
echo.
echo Presiona Ctrl+C para detener el servidor.
echo.

REM Intenta con Python 3 primero
python -m http.server 8080 2>nul
if %errorlevel% neq 0 (
    REM Si no funciona, intenta con Python 2
    python -m SimpleHTTPServer 8080 2>nul
    if %errorlevel% neq 0 (
        echo ERROR: Python no esta instalado.
        echo Descargalo en https://python.org
        echo.
        pause
    )
)
