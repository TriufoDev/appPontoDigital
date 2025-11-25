# Build Local - Sem Conta Expo

## Para gerar APK sem criar conta Expo:

### Passo 1: Instalar Android Studio
1. Baixe: https://developer.android.com/studio
2. Instale e configure o Android SDK

### Passo 2: Ejetar do Expo
```powershell
cd c:\d\app.ivent
npx expo prebuild --platform android
```

### Passo 3: Gerar APK
```powershell
cd android
.\gradlew assembleRelease
```

O APK estará em: `android\app\build\outputs\apk\release\app-release.apk`

---

## Alternativa Mais Rápida:

Use o Expo Go para testar sem gerar APK:
```powershell
npm start
```

Escaneie o QR Code com o app Expo Go no celular.
