@echo off
echo ========================================
echo GERADOR DE APK - Inventario Inteligente
echo Desenvolvido por Mateus Triunfo
echo ========================================
echo.

echo [PASSO 1] Verificando Node.js...
node --version
if errorlevel 1 (
    echo ERRO: Node.js nao encontrado!
    pause
    exit /b 1
)

echo.
echo [PASSO 2] Instalando dependencias...
call npm install
if errorlevel 1 (
    echo ERRO: Falha ao instalar dependencias!
    pause
    exit /b 1
)

echo.
echo [PASSO 3] Verificando login no Expo...
call eas whoami
if errorlevel 1 (
    echo Fazendo login...
    call eas login
)

echo.
echo [PASSO 4] Iniciando build do APK...
echo Isso pode levar 15-20 minutos.
echo.
call eas build --platform android --profile production

echo.
echo ========================================
echo Build concluido!
echo Verifique o link acima para baixar o APK.
echo ========================================
pause
