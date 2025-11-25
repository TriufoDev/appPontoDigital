# 🚀 Início Rápido - 5 Minutos

## Opção 1: Testar Rapidamente (Sem IA)

Para testar o app imediatamente sem configurar a IA:

```bash
# 1. Instalar dependências
npm install

# 2. Iniciar o app
npm start
```

O app funcionará normalmente, mas o scanner de IA retornará dados de exemplo até você configurar a API.

## Opção 2: Com IA Completa (Recomendado)

### Passo 1: Instalar (2 min)

```bash
npm install
```

### Passo 2: Configurar Google Vision API (3 min)

1. Acesse: https://console.cloud.google.com/
2. Crie um projeto
3. Ative "Cloud Vision API"
4. Crie uma "API Key"
5. Cole a chave em `src/services/VisionService.js`:

```javascript
this.apiKey = 'SUA_CHAVE_AQUI';
```

📖 Guia completo: `GOOGLE_VISION_SETUP.md`

### Passo 3: Executar (30 seg)

```bash
npm start
```

### Passo 4: No Celular (30 seg)

1. Instale o app **Expo Go** (Android/iOS)
2. Escaneie o QR Code que apareceu no terminal
3. Pronto! 🎉

## ✨ Funcionalidades Principais

### 1. Scanner com IA 📸
- Abra o app
- Toque em "Escanear Produto"
- Aponte para um produto
- Capture e salve automaticamente

### 2. Importar Excel 📊
- Prepare uma planilha (use `exemplo-inventario.csv` como base)
- Toque em "Importar Excel"
- Selecione o arquivo
- Confirme a importação

### 3. Entrada Manual ⌨️
- Toque em "Entrada Manual"
- Preencha os dados
- Salve no inventário

### 4. Ver Inventário 📋
- Toque em "Ver Inventário"
- Visualize todos os itens
- Busque, edite ou exclua
- Exporte para Excel

## 🆓 100% Gratuito

- ✅ Google Vision API: 1000 requisições/mês grátis
- ✅ Sem limites de armazenamento local
- ✅ Todas as funcionalidades incluídas

## 📱 Requisitos

- Node.js 16+
- Celular Android ou iOS
- App Expo Go (gratuito na loja)

## 🆘 Problemas?

### Erro ao instalar dependências
```bash
rm -rf node_modules
npm install
```

### QR Code não aparece
```bash
npm start -- --tunnel
```

### Câmera não funciona
- Permita acesso à câmera nas configurações
- Teste em dispositivo real (emulador pode não suportar)

### Excel não importa
- Verifique se o arquivo é .xlsx ou .xls
- Use o arquivo `exemplo-inventario.csv` como referência

## 📚 Documentação Completa

- `README.md` - Visão geral completa
- `GOOGLE_VISION_SETUP.md` - Configurar IA passo a passo
- `DESENVOLVIMENTO.md` - Personalizar o app

## 🎯 Teste Rápido

Sem instalar nada no celular, teste no navegador:

```bash
npm run web
```

⚠️ Nota: A câmera não funcionará no navegador, mas você pode testar as outras funcionalidades.

## 📞 Suporte

Problemas? Verifique:
1. Node.js instalado e atualizado
2. Internet conectada
3. Expo Go instalado no celular
4. Celular e computador na mesma rede

---

**Desenvolvido com ❤️ para facilitar seu inventário!**

Tempo total de setup: ~5 minutos ⏱️
