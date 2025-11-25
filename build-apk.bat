@echo off
echo ================================================================================
echo GERADOR DE APK - INVENTARIO INTELIGENTE
echo Desenvolvido por Mateus Triunfo
echo Copyright 2024-2025 - Todos os direitos reservados
echo ================================================================================
echo.

echo [1/4] Verificando instalacao do EAS CLI...
where eas >nul 2>&1
if %errorlevel% neq 0 (
    echo EAS CLI nao encontrado. Instalando...
    call npm install -g eas-cli
) else (
    echo EAS CLI encontrado!
)

echo.
echo [2/4] Verificando login no Expo...
eas whoami >nul 2>&1
if %errorlevel% neq 0 (
    echo Voce precisa fazer login no Expo.
    echo.
    eas login
) else (
    echo Login confirmado!
)

echo.
echo [3/4] Escolha o tipo de build:
echo 1 - Build de Desenvolvimento (mais rapido, para testes)
echo 2 - Build de Producao (otimizado, para publicacao)
echo.

set /p choice="Digite 1 ou 2: "

if "%choice%"=="1" (
    echo.
    echo [4/4] Iniciando build de DESENVOLVIMENTO...
    echo Isso levara aproximadamente 10-15 minutos.
    echo.
    call npm run build:android
) else if "%choice%"=="2" (
    echo.
    echo [4/4] Iniciando build de PRODUCAO...
    echo Isso levara aproximadamente 15-20 minutos.
    echo.
    call npm run build:production
) else (
    echo Opcao invalida!
    pause
    exit /b 1
)

echo.
echo ================================================================================
echo Build iniciado!
echo.
echo Acompanhe o progresso no link que aparecera acima.
echo Quando terminar, voce recebera um link para baixar o APK.
echo.
echo IMPORTANTE: Nao feche este terminal ate o build terminar!
echo ================================================================================
echo.
pause
