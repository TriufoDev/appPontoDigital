# Inventário Inteligente com IA

App mobile de inventário com integração de Inteligência Artificial gratuita para distribuidoras.

## 🚀 Funcionalidades

- ✅ **Scanner com IA**: Use a câmera do celular para escanear produtos e identificá-los automaticamente
- ✅ **Importação de Excel**: Carregue múltiplos itens de uma vez através de planilhas
- ✅ **Entrada Manual**: Digite informações de produtos manualmente
- ✅ **Gerenciamento Completo**: Visualize, edite e exclua itens do inventário
- ✅ **Exportação**: Exporte o inventário completo para Excel
- ✅ **Armazenamento Local**: Dados salvos no dispositivo, funciona offline
- ✅ **Detecção Automática**: IA identifica nome, código de barras, categoria e mais

## 🤖 Inteligência Artificial Gratuita

O app utiliza a **Google Cloud Vision API**, que oferece:
- ✅ **1000 requisições gratuitas por mês**
- ✅ Reconhecimento de texto (OCR)
- ✅ Detecção de códigos de barras
- ✅ Identificação de logos e produtos
- ✅ Categorização automática

## 📋 Pré-requisitos

- Node.js 16+ instalado
- Expo CLI instalado: `npm install -g expo-cli`
- Conta Google Cloud (para API gratuita)
- Dispositivo Android/iOS ou emulador

## 🔧 Instalação

### 1. Instalar dependências

```bash
npm install
```

### 2. Configurar API do Google Vision

1. Acesse [Google Cloud Console](https://console.cloud.google.com/)
2. Crie um novo projeto
3. Ative a Cloud Vision API
4. Crie credenciais (API Key)
5. Copie sua chave e cole em `src/services/VisionService.js`:

```javascript
this.apiKey = 'SUA_CHAVE_API_AQUI';
```

### 3. Executar o app

```bash
# Iniciar no modo desenvolvimento
npm start

# Ou executar diretamente no Android
npm run android

# Ou executar no iOS
npm run ios
```

### 4. Escanear QR Code

- Instale o app **Expo Go** no seu celular (Android/iOS)
- Escaneie o QR Code que aparecer no terminal
- O app será carregado no seu dispositivo

## 📱 Como Usar

### Scanner de Produtos

1. Na tela inicial, toque em "Escanear Produto"
2. Aponte a câmera para o produto ou código de barras
3. Toque em "Capturar"
4. A IA processará a imagem e extrairá informações
5. Confirme ou edite os dados e salve

### Importar Excel

1. Prepare sua planilha Excel com as colunas:
   - Código
   - Nome
   - Código de Barras
   - Quantidade
   - Categoria
   - Unidade
   - Preço
   - Localização
   - Observações

2. Na tela inicial, toque em "Importar Excel"
3. Selecione o arquivo
4. Visualize o preview dos dados
5. Confirme a importação

### Entrada Manual

1. Toque em "Entrada Manual"
2. Preencha os campos do produto
3. Salve no inventário

### Ver Inventário

1. Toque em "Ver Inventário"
2. Busque produtos usando a barra de pesquisa
3. Edite ou exclua itens conforme necessário
4. Exporte para Excel usando o menu de ações

## 📊 Estrutura do Projeto

```
app.ivent/
├── src/
│   ├── screens/
│   │   ├── HomeScreen.js           # Tela inicial
│   │   ├── ScannerScreen.js        # Scanner com câmera
│   │   ├── InventoryScreen.js      # Lista de inventário
│   │   ├── ManualEntryScreen.js    # Entrada manual
│   │   └── ImportExcelScreen.js    # Importação Excel
│   └── services/
│       ├── VisionService.js        # Integração com IA
│       ├── StorageService.js       # Armazenamento local
│       └── ExcelService.js         # Manipulação Excel
├── App.js                          # Componente principal
├── app.json                        # Configuração Expo
└── package.json                    # Dependências
```

## 🎨 Tecnologias Utilizadas

- **React Native**: Framework mobile
- **Expo**: Plataforma de desenvolvimento
- **React Navigation**: Navegação entre telas
- **React Native Paper**: Componentes UI Material Design
- **Google Cloud Vision API**: Inteligência Artificial (gratuita)
- **AsyncStorage**: Armazenamento local
- **XLSX**: Manipulação de arquivos Excel
- **Expo Camera**: Acesso à câmera do dispositivo

## 🆓 Alternativas Gratuitas de IA

Se preferir não usar Google Vision, você pode implementar:

1. **ML Kit (Google)**: Gratuito e offline
2. **Tesseract OCR**: Totalmente gratuito e open source
3. **React Native Vision Camera + ML Kit**: Solução offline completa

## 📝 Formato da Planilha Excel

Exemplo de estrutura para importação:

| Código | Nome | Código de Barras | Quantidade | Categoria | Unidade | Preço | Localização | Observações |
|--------|------|------------------|------------|-----------|---------|-------|-------------|-------------|
| PROD001 | Parafuso M6 | 7891234567890 | 100 | Ferragens | un | 0.50 | Prateleira A1 | Lote 2024 |
| PROD002 | Tinta Branca | 7891234567891 | 20 | Tintas | L | 45.90 | Depósito B | 18L |

## 🔒 Privacidade

- Todos os dados são armazenados localmente no dispositivo
- Apenas as imagens capturadas são enviadas para a API do Google Vision
- Nenhum dado pessoal é coletado ou compartilhado

## 🚀 Deploy / Build

### Gerar APK (Android)

```bash
expo build:android
```

### Gerar IPA (iOS)

```bash
expo build:ios
```

## 📞 Suporte

Para dúvidas ou problemas:
1. Verifique se todas as dependências foram instaladas
2. Confirme que a chave da API do Google Vision está configurada
3. Teste as permissões de câmera no dispositivo

## 📄 Licença

© 2024-2025 Mateus Triunfo. Todos os direitos reservados.

Este software é proprietário. Apenas o autor (Mateus Triunfo) tem direitos de comercialização.
Uso não autorizado, cópia ou distribuição são proibidos.

## 🎯 Próximas Funcionalidades

- [ ] Sincronização em nuvem
- [ ] Relatórios e gráficos
- [ ] Alertas de estoque baixo
- [ ] Código de barras scanner nativo
- [ ] Suporte a múltiplos usuários
- [ ] Histórico de movimentações
- [ ] Integração com sistemas ERP

---

**Desenvolvido por Mateus Triunfo** ❤️  
React Native + IA Gratuita  
© 2024-2025 - Todos os direitos reservados
