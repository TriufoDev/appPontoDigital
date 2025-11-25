# 🌐 Versão Web do Inventário Inteligente

## ✅ Arquivos Web Criados

- ✅ `web/index.html` - Página principal HTML
- ✅ `web/manifest.json` - Manifesto PWA
- ✅ `src/screens/ScannerScreenWeb.js` - Scanner adaptado para web
- ✅ `App.js` - Atualizado com suporte a web

## 📦 Dependências Instaladas

```json
{
  "react-dom": "18.3.1",
  "react-native-web": "~0.19.13",
  "babel-preset-expo": "latest",
  "expo-status-bar": "latest",
  "expo-sharing": "latest"
}
```

## 🚀 Como Executar

### Opção 1: Servidor de Desenvolvimento
```powershell
npm start
# Pressione 'w' para abrir no navegador
```

### Opção 2: Build de Produção (caso funcione)
```powershell
npm run build:web
```

## 🐛 Problemas Conhecidos

O Metro Bundler está falhando ao iniciar no modo web. Possíveis soluções:

### Solução 1: Usar Expo Go no Navegador
```powershell
npm start
# Abra http://localhost:8081 no navegador
# Pressione 'w' quando o menu aparecer
```

### Solução 2: Verificar Node.js
O Node.js 24 pode ter incompatibilidades. Considere usar Node.js 18 LTS:
```powershell
nvm install 18
nvm use 18
```

### Solução 3: Reinstalar Dependências
```powershell
Remove-Item node_modules -Recurse -Force
Remove-Item package-lock.json
npm install
```

## 📱 Funcionalidades Web vs Mobile

| Funcionalidade | Mobile | Web |
|---|---|---|
| Scanner de Câmera | ✅ Câmera nativa | ⚠️ Upload de imagem |
| Entrada Manual | ✅ | ✅ |
| Importar Excel | ✅ | ✅ |
| Lista de Inventário | ✅ | ✅ |
| Exportar Excel | ✅ | ✅ |
| Armazenamento Local | ✅ AsyncStorage | ✅ LocalStorage |
| IA (Google Vision) | ✅ | ✅ |

## 🔧 Adaptações Feitas

### 1. Scanner Web
- Substituído `expo-camera` por `expo-image-picker`
- Usuário seleciona imagem em vez de tirar foto
- Mesma análise com IA após seleção

### 2. Plataform Detection
```javascript
const ScannerComponent = Platform.OS === 'web' 
  ? ScannerScreenWeb 
  : ScannerScreen;
```

### 3. PWA Support
- Manifest.json para instalação como app
- Service Worker ready
- Mobile-first responsive design

## 🌐 Hospedagem

Após gerar o build, hospede em:
- **Vercel**: `vercel --prod`
- **Netlify**: Arraste pasta `dist` 
- **GitHub Pages**: Push para branch gh-pages
- **Firebase Hosting**: `firebase deploy`

## 📝 Próximos Passos

1. Corrigir inicialização do Metro Bundler
2. Testar build de produção
3. Otimizar para PWA
4. Adicionar service worker
5. Deploy em produção

---

**Desenvolvido por Mateus Triunfo © 2024-2025**
