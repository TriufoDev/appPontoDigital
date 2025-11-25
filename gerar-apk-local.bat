@echo off
echo ============================================
echo  Gerando APK - Inventario Inteligente
echo  Desenvolvido por Mateus Triunfo
echo ============================================
echo.

:: Configurar Java 17
set JAVA_HOME=C:\Program Files\Java\jdk-17
set PATH=%JAVA_HOME%\bin;%PATH%

echo [1/5] Verificando Java 17...
java -version
if %ERRORLEVEL% NEQ 0 (
    echo ERRO: Java 17 nao encontrado!
    echo Instale o Java 17 e tente novamente.
    pause
    exit /b 1
)
echo.

echo [2/5] Limpando builds anteriores...
cd android
if exist app\build\outputs\apk\release (
    rd /s /q app\build\outputs\apk\release
)
echo.

echo [3/5] Limpando cache do Gradle...
call gradlew.bat clean
echo.

echo [4/5] Gerando APK (pode levar 5-10 minutos)...
echo Por favor, aguarde sem interromper...
echo.
call gradlew.bat assembleRelease
if %ERRORLEVEL% NEQ 0 (
    echo.
    echo ERRO: Build falhou!
    echo Verifique os erros acima.
    pause
    exit /b 1
)
echo.

echo [5/5] Verificando APK gerado...
if exist app\build\outputs\apk\release\app-release.apk (
    echo.
    echo ============================================
    echo  APK GERADO COM SUCESSO!
    echo ============================================
    echo.
    echo Local: android\app\build\outputs\apk\release\app-release.apk
    echo.
    echo Copie o arquivo para seu celular Android e instale.
    echo.
    start explorer app\build\outputs\apk\release
) else (
    echo.
    echo ERRO: APK nao foi gerado!
    pause
    exit /b 1
)

cd..
pause
