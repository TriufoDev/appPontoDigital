# FAQ - Perguntas Frequentes

## 📱 Instalação e Configuração

### Como instalar o app?

```bash
npm install
npm start
```

Depois, escaneie o QR Code com o app Expo Go no seu celular.

### Preciso pagar para usar a IA?

Não! A Google Cloud Vision API oferece **1000 requisições gratuitas por mês**. Para a maioria dos casos, isso é mais que suficiente.

### Posso usar sem a IA?

Sim! O app funciona perfeitamente com entrada manual e importação de Excel. A IA é opcional para o scanner automático.

### Como funciona offline?

- ✅ **Entrada manual**: Funciona 100% offline
- ✅ **Ver inventário**: Funciona offline
- ✅ **Importar Excel**: Funciona offline
- ❌ **Scanner com IA**: Requer internet

Todos os dados são salvos localmente no dispositivo.

## 📸 Scanner e IA

### O scanner não identifica o produto corretamente

Dicas para melhorar:
1. Tire a foto com boa iluminação
2. Mantenha o produto centralizado
3. Evite reflexos e sombras
4. Foque em textos e códigos de barras
5. Se necessário, edite manualmente após o scan

### Posso usar outros serviços de IA?

Sim! O código está preparado para fácil substituição. Alternativas gratuitas:
- **ML Kit** (Google): Offline e gratuito
- **Tesseract OCR**: Open source e gratuito
- **Azure Computer Vision**: Tem plano gratuito

### O scanner funciona com qualquer produto?

Funciona melhor com produtos que têm:
- ✅ Texto visível
- ✅ Códigos de barras
- ✅ Logos ou marcas
- ✅ Embalagens com informações

## 📊 Excel e Importação

### Qual formato de Excel aceita?

- ✅ `.xlsx` (Excel 2007+)
- ✅ `.xls` (Excel antigo)
- ✅ Exportados do Google Sheets
- ✅ LibreOffice Calc

### Quais colunas devo usar?

Colunas reconhecidas automaticamente:
- Código / Code / SKU
- Nome / Produto / Descrição
- Código de Barras / Barcode / EAN
- Quantidade / Qtd
- Categoria / Tipo
- Unidade / Un
- Preço / Valor
- Localização / Local
- Observações / Obs

💡 Use o arquivo `exemplo-inventario.csv` como modelo.

### E se minha planilha tiver colunas diferentes?

O app tenta reconhecer automaticamente nomes similares. Se não funcionar:
1. Renomeie as colunas para os nomes padrão
2. Ou edite `src/services/ExcelService.js` para mapear seus nomes

### Posso importar milhares de itens de uma vez?

Sim! O app suporta importações grandes, mas pode demorar alguns segundos para processar.

## 💾 Armazenamento e Dados

### Onde os dados são salvos?

Os dados são salvos localmente no seu dispositivo usando AsyncStorage. Não são enviados para nenhum servidor.

### Vou perder meus dados se desinstalar o app?

Sim. Os dados são locais. Antes de desinstalar, exporte para Excel.

### Como fazer backup?

1. Vá em "Ver Inventário"
2. Toque no menu (três pontos)
3. Selecione "Exportar Excel"
4. Salve o arquivo em local seguro (Google Drive, Dropbox, etc.)

### Posso sincronizar entre dispositivos?

Atualmente não, mas você pode:
1. Exportar Excel do dispositivo A
2. Importar Excel no dispositivo B

Sincronização em nuvem é uma funcionalidade futura planejada.

## 🔧 Problemas Técnicos

### "Erro ao processar imagem"

Possíveis causas:
1. **Sem internet**: Scanner precisa de conexão
2. **API não configurada**: Configure a chave em `VisionService.js`
3. **Limite excedido**: Você usou as 1000 requisições do mês

### "Não foi possível ler o Excel"

Verifique:
1. Arquivo é .xlsx ou .xls?
2. Arquivo não está corrompido?
3. Tem pelo menos uma coluna reconhecível?

### "Câmera não funciona"

1. Dê permissão de câmera ao app
2. Teste em dispositivo real (emulador pode não ter câmera)
3. Reinicie o app
4. Verifique se outra app está usando a câmera

### App não abre no celular

1. Computador e celular na mesma rede Wi-Fi?
2. Expo Go instalado e atualizado?
3. Tente: `npm start -- --tunnel`

## 🎯 Funcionalidades

### Como editar um item?

1. Vá em "Ver Inventário"
2. Toque no ícone de lápis no item
3. Edite os campos
4. Salve

### Como excluir vários itens de uma vez?

Atualmente é item por item. Para limpar tudo:
1. "Ver Inventário"
2. Menu (três pontos)
3. "Limpar Tudo"

### Posso adicionar fotos aos produtos?

Esta funcionalidade está planejada para versões futuras. Por enquanto, use o campo "Observações" para descrever.

### Como gerar relatórios?

1. Exporte para Excel
2. Abra no computador
3. Use recursos do Excel para análises e gráficos

## 🚀 Melhorias e Personalização

### Posso mudar as cores do app?

Sim! Edite os arquivos em `src/screens/` e modifique os `StyleSheet`.

### Como adicionar novos campos?

1. Edite `ManualEntryScreen.js` para adicionar inputs
2. Atualize `InventoryScreen.js` para exibir
3. Modifique `ExcelService.js` se quiser importar/exportar

Veja `DESENVOLVIMENTO.md` para detalhes.

### Posso vender este app?

Sim, o código é aberto. Você pode:
- Usar comercialmente
- Modificar como quiser
- Vender ou distribuir

Apenas mantenha os créditos originais.

## 📞 Suporte

### Onde reportar bugs?

Abra uma issue no GitHub com:
- Descrição do problema
- Passos para reproduzir
- Screenshots se possível
- Versão do app e sistema operacional

### Como sugerir novas funcionalidades?

Abra uma issue no GitHub com a tag "feature request".

### Preciso de ajuda para customizar

Veja a documentação:
- `README.md`: Visão geral
- `DESENVOLVIMENTO.md`: Guia técnico
- `GOOGLE_VISION_SETUP.md`: Configurar IA

Ainda com dúvidas? Abra uma issue no GitHub!

## 🎓 Aprendizado

### Sou iniciante, consigo usar?

Sim! Basta seguir o `INICIO_RAPIDO.md`. Não precisa ser programador para usar o app.

### Quero aprender a desenvolver apps assim

Recursos recomendados:
- [React Native Docs](https://reactnative.dev/)
- [Expo Docs](https://docs.expo.dev/)
- [React Navigation](https://reactnavigation.org/)
- YouTube: Procure por "React Native Tutorial"

### Posso contribuir com o projeto?

Sim! Pull requests são bem-vindos. Veja `DESENVOLVIMENTO.md` para começar.

---

**Não encontrou sua dúvida? Abra uma issue no GitHub!** 🚀
