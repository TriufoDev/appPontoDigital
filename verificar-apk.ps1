# Script para verificar se o APK foi gerado

$apkPath = "C:\d\app.ivent\android\app\build\outputs\apk\release\app-release.apk"

Write-Host "`n🔍 Verificando geração do APK..." -ForegroundColor Cyan

if (Test-Path $apkPath) {
    $apk = Get-Item $apkPath
    Write-Host "`n✅ APK GERADO COM SUCESSO!" -ForegroundColor Green
    Write-Host "`n📦 Localização: $apkPath" -ForegroundColor Yellow
    Write-Host "📏 Tamanho: $([math]::Round($apk.Length / 1MB, 2)) MB" -ForegroundColor Yellow
    Write-Host "📅 Data: $($apk.LastWriteTime)" -ForegroundColor Yellow
    Write-Host "`n✅ Você pode instalar este APK no seu celular Android!" -ForegroundColor Green
} else {
    Write-Host "`n⏳ APK ainda não foi gerado." -ForegroundColor Yellow
    Write-Host "O build ainda está em andamento. Aguarde alguns minutos." -ForegroundColor Yellow
    Write-Host "`nPara verificar novamente, execute: .\verificar-apk.ps1" -ForegroundColor Cyan
}

Write-Host ""
