# 🚀 COMANDOS PARA GERAR SEU APK

## ⚡ Opção 1: Build Rápido (Recomendado)

Execute estes comandos no PowerShell:

```powershell
# 1. Entrar na pasta do projeto
cd c:\d\app.ivent

# 2. Fazer login no Expo (crie conta se não tiver)
eas login

# 3. Gerar APK de desenvolvimento (mais rápido)
npm run build:android
```

**Tempo estimado: 10-15 minutos**

O build será feito na nuvem Expo. Quando terminar, você receberá um link para baixar o APK.

---

## 🎯 Opção 2: Build de Produção

Para versão final otimizada:

```powershell
# Build de produção (otimizado)
npm run build:production
```

**Tempo estimado: 15-20 minutos**

---

## 📋 Passo a Passo Detalhado

### 1. Criar Conta Expo (se não tiver)

1. Acesse: https://expo.dev/signup
2. Crie sua conta gratuita
3. Confirme o email

### 2. Fazer Login

```powershell
eas login
```

Digite seu email e senha do Expo.

### 3. Iniciar Build

```powershell
# APK para testes
npm run build:android

# OU para produção
npm run build:production
```

### 4. Aguardar

O terminal mostrará:
- Link para acompanhar o build
- Progresso em tempo real
- Quando terminar, link para download

### 5. Baixar APK

Quando o build terminar:
- Clique no link fornecido
- Baixe o arquivo .apk
- Transfira para seu celular Android

### 6. Instalar no Celular

1. No celular, ative "Fontes desconhecidas":
   - Configurações → Segurança → Fontes desconhecidas
2. Abra o arquivo APK
3. Toque em "Instalar"
4. Pronto! 🎉

---

## ❗ Importante Antes de Gerar

### 1. Configurar API do Google Vision

Edite o arquivo: `src/services/VisionService.js`

```javascript
this.apiKey = 'SUA_CHAVE_API_AQUI';
```

Substitua pela sua chave real da Google Cloud Vision API.

**Sem a chave configurada, o scanner não funcionará!**

### 2. Adicionar Ícones (Opcional mas Recomendado)

Adicione estes arquivos na pasta `assets/`:
- `icon.png` (1024x1024 pixels)
- `splash.png` (1242x2436 pixels)
- `adaptive-icon.png` (1024x1024 pixels)

Se não adicionar, o Expo usará ícones padrão.

---

## 🔧 Troubleshooting

### "eas: command not found"

```powershell
npm install -g eas-cli
```

### "Not logged in"

```powershell
eas login
```

### Build falhou

1. Verifique sua internet
2. Tente novamente: `npm run build:android`
3. Se persistir, use build local (veja GERAR_APK.md)

### "No Expo account"

Crie em: https://expo.dev/signup (é grátis!)

---

## 📱 Testando o APK

### No Emulador Android

```powershell
# Iniciar emulador
emulator -avd Pixel_5_API_30

# Instalar APK
adb install caminho\para\seu\app.apk
```

### No Celular Real

1. Ative "Depuração USB" no celular
2. Conecte no computador
3. Execute:

```powershell
adb install app-release.apk
```

---

## 🎨 Personalização Antes do Build

### Mudar Nome do App

Edite `app.json`:

```json
{
  "expo": {
    "name": "Seu Nome Aqui"
  }
}
```

### Mudar Ícone e Cores

Substitua os arquivos em `assets/`:
- `icon.png` - Ícone do app
- `splash.png` - Tela de abertura

---

## 💰 Custos

### Build na Nuvem (Expo EAS)
- **Gratuito**: Plano gratuito permite builds limitados
- **Pago**: $29/mês para builds ilimitados

### Build Local
- **100% Gratuito**: Mas requer Android Studio instalado

---

## 📦 Distribuição

### 1. Google Play Store

1. Conta de desenvolvedor: $25 (taxa única)
2. Upload do APK
3. Aprovação em 1-3 dias
4. Disponível na loja

### 2. Distribuição Direta

- Envie o APK por WhatsApp, email
- Compartilhe via Google Drive, Dropbox
- Publique em seu site

### 3. Teste Interno

- Compartilhe link do build Expo
- Usuários instalam via Expo Go
- Sem precisar gerar APK

---

## 🎯 Resumo Executivo

**Para gerar seu APK AGORA:**

```powershell
# Passo 1
cd c:\d\app.ivent

# Passo 2
eas login

# Passo 3
npm run build:android

# Passo 4 - Aguardar link do APK
```

**Tempo total: 15 minutos**

---

## 📞 Suporte

Problemas? Verifique:
1. Internet estável
2. Conta Expo criada e confirmada
3. EAS CLI instalado: `eas --version`
4. Node.js atualizado: `node --version`

---

**Desenvolvido por Mateus Triunfo**  
© 2024-2025 - Todos os direitos reservados

**IMPORTANTE**: Este software é de propriedade exclusiva de Mateus Triunfo.  
Apenas o autor tem direitos de comercialização.
