# Guia para Gerar APK

## Método 1: EAS Build (Recomendado - Mais Fácil)

### Passo 1: Instalar EAS CLI

```powershell
npm install -g eas-cli
```

### Passo 2: Fazer Login

```powershell
eas login
```

Se não tiver conta Expo, crie em: https://expo.dev/signup

### Passo 3: Configurar o Projeto

```powershell
eas build:configure
```

### Passo 4: Gerar APK

```powershell
# Para APK de desenvolvimento (mais rápido)
eas build --platform android --profile preview

# Para APK de produção
eas build --platform android --profile production
```

O build será feito na nuvem. Quando concluir, você receberá um link para baixar o APK.

---

## Método 2: Build Local (Avançado)

### Passo 1: Instalar Android Studio

1. Baixe em: https://developer.android.com/studio
2. Instale o Android SDK
3. Configure as variáveis de ambiente

### Passo 2: Configurar Gradle

Crie o arquivo `gradle.properties`:

```properties
android.useAndroidX=true
android.enableJetifier=true
```

### Passo 3: Gerar Keystore (Primeira vez)

```powershell
keytool -genkeypair -v -storetype PKCS12 -keystore app-inventario.keystore -alias app-inventario -keyalg RSA -keysize 2048 -validity 10000
```

**Guarde a senha com segurança!**

### Passo 4: Build com Expo

```powershell
# Instalar dependências
npm install

# Build local
expo build:android -t apk --local
```

---

## Método 3: React Native CLI (Mais Controle)

### Passo 1: Ejetar do Expo

```powershell
expo eject
```

### Passo 2: Build com Gradle

```powershell
cd android
.\gradlew assembleRelease
```

O APK estará em: `android\app\build\outputs\apk\release\app-release.apk`

---

## Configurações Importantes

### 1. Atualizar Versão

Em `app.json`:

```json
{
  "expo": {
    "version": "1.0.0",
    "android": {
      "versionCode": 1
    }
  }
}
```

**Sempre incremente esses números para novas versões!**

### 2. Ícone e Splash Screen

Adicione os arquivos:
- `assets/icon.png` (1024x1024)
- `assets/splash.png` (1242x2436)
- `assets/adaptive-icon.png` (1024x1024)

### 3. Permissões

Já configuradas em `app.json`:
- Câmera
- Armazenamento

---

## Teste do APK

### No Computador (Emulador)

```powershell
# Instalar no emulador
adb install app-release.apk
```

### No Celular Real

1. Ative "Fontes desconhecidas" nas configurações
2. Transfira o APK para o celular
3. Abra e instale
4. Teste todas as funcionalidades

---

## Checklist Antes de Gerar APK

- [ ] Configurar chave da Google Vision API
- [ ] Atualizar versão em `app.json`
- [ ] Testar todas as funcionalidades
- [ ] Adicionar ícones (icon.png, splash.png)
- [ ] Verificar permissões
- [ ] Remover console.logs (opcional)
- [ ] Otimizar imagens e assets
- [ ] Testar em diferentes dispositivos

---

## Tamanho do APK

**Estimativa:**
- APK básico: ~50-60 MB
- Com otimizações: ~40-50 MB
- AAB (App Bundle): ~30-40 MB

### Reduzir Tamanho

```powershell
# Usar App Bundle (menor)
eas build --platform android --profile production
```

---

## Distribuição

### 1. Google Play Store

1. Crie conta de desenvolvedor: https://play.google.com/console
2. Taxa única: $25 USD
3. Upload do APK ou AAB
4. Preencha informações da loja
5. Aguarde revisão (1-3 dias)

### 2. Distribuição Direta

- Envie o APK por email, WhatsApp, etc.
- Hospede em servidor próprio
- Use plataformas como AppCenter

### 3. Lojas Alternativas

- Amazon AppStore
- Samsung Galaxy Store
- Huawei AppGallery

---

## Troubleshooting

### "Gradle build failed"

```powershell
cd android
.\gradlew clean
cd ..
npm install
```

### "Signing key error"

Recrie o keystore ou verifique a senha.

### "Build timeout"

Use build local ou upgrade plano EAS.

### APK não instala

- Verifique compatibilidade Android (mínimo 5.0)
- Desinstale versão anterior
- Limpe cache do dispositivo

---

## Build de Produção - Passo a Passo Completo

### 1. Preparar

```powershell
# Limpar cache
expo start -c

# Verificar erros
npm run check
```

### 2. Configurar API Key

Edite `src/services/VisionService.js` com sua chave válida.

### 3. Atualizar Versão

```json
{
  "version": "1.0.0",
  "android": {
    "versionCode": 1
  }
}
```

### 4. Build

```powershell
eas build --platform android --profile production
```

### 5. Aguardar

O build leva cerca de 10-20 minutos. Você receberá um email com o link.

### 6. Baixar e Testar

```powershell
# Baixe o APK
# Teste em pelo menos 2 dispositivos diferentes
```

### 7. Distribuir

- Google Play Store (recomendado)
- Ou distribuição direta

---

## Comandos Rápidos

```powershell
# Verificar setup
npm run check

# Build desenvolvimento
eas build -p android --profile preview

# Build produção
eas build -p android --profile production

# Ver builds anteriores
eas build:list

# Baixar build específico
eas build:download --id [BUILD_ID]
```

---

## Suporte

Problemas ao gerar APK? Verifique:

1. Node.js atualizado (16+)
2. Expo CLI instalado
3. Conta Expo criada
4. Internet estável
5. Espaço em disco (mínimo 2GB)

---

**Desenvolvido por Mateus Triunfo**  
© 2024-2025 - Todos os direitos reservados
