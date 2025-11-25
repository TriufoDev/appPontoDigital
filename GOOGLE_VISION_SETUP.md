# Guia de Configuração da Google Cloud Vision API

## Passo a Passo para Obter a API Key Gratuita

### 1. Criar Conta Google Cloud

1. Acesse: https://console.cloud.google.com/
2. Faça login com sua conta Google
3. Aceite os termos de serviço

### 2. Criar um Novo Projeto

1. No topo da página, clique no seletor de projetos
2. Clique em "Novo Projeto"
3. Dê um nome (ex: "Inventario-App")
4. Clique em "Criar"

### 3. Ativar a Vision API

1. No menu lateral, vá em "APIs e Serviços" > "Biblioteca"
2. Busque por "Cloud Vision API"
3. Clique em "Cloud Vision API"
4. Clique no botão "ATIVAR"

### 4. Criar Credenciais (API Key)

1. No menu lateral, vá em "APIs e Serviços" > "Credenciais"
2. Clique em "Criar Credenciais"
3. Selecione "Chave de API"
4. Sua chave será gerada automaticamente
5. **COPIE A CHAVE** - você precisará dela

### 5. (Opcional) Restringir a API Key

Para segurança adicional:

1. Clique no ícone de lápis ao lado da chave criada
2. Em "Restrições de aplicativo", selecione uma opção:
   - "Aplicativos Android" (recomendado para produção)
   - "Endereços IP" (para desenvolvimento)
3. Em "Restrições de API", selecione "Cloud Vision API"
4. Clique em "Salvar"

### 6. Configurar no App

1. Abra o arquivo: `src/services/VisionService.js`
2. Encontre a linha: `this.apiKey = 'SUA_CHAVE_API_AQUI';`
3. Substitua pela sua chave:

```javascript
this.apiKey = 'AIzaSyD1234567890abcdefghijklmnopqrstuv';
```

### 7. Verificar Limites Gratuitos

A Google Cloud Vision API oferece:

- ✅ **1.000 unidades gratuitas por mês**
- ✅ Cada chamada de análise = 1 unidade
- ✅ Renovação automática todo mês

Para verificar seu uso:
1. Acesse "APIs e Serviços" > "Painel"
2. Selecione "Cloud Vision API"
3. Veja o gráfico de uso

### 8. Configurar Faturamento (Opcional)

Mesmo para uso gratuito, é necessário configurar:

1. Vá em "Faturamento"
2. Clique em "Vincular uma conta de faturamento"
3. Preencha os dados (não será cobrado dentro do limite gratuito)
4. **IMPORTANTE**: Configure alertas de orçamento para evitar cobranças inesperadas

#### Configurar Alerta de Orçamento:

1. Em "Faturamento" > "Orçamentos e alertas"
2. Clique em "Criar Orçamento"
3. Configure o limite (ex: R$ 10,00)
4. Adicione seu e-mail para receber alertas

## Alternativas Gratuitas (Sem API Key)

Se preferir não usar Google Cloud, existem alternativas:

### 1. ML Kit (Gratuito e Offline)

```bash
npm install @react-native-ml-kit/text-recognition
```

### 2. Tesseract OCR (Open Source)

```bash
npm install react-native-tesseract-ocr
```

### 3. Vision Camera + ML Kit

```bash
npm install react-native-vision-camera
npm install vision-camera-text-recognition
```

## Troubleshooting

### Erro: "API key not valid"
- Verifique se a API está ativada no projeto
- Confirme que copiou a chave corretamente
- Aguarde alguns minutos (pode levar até 5 min para ativar)

### Erro: "Quota exceeded"
- Você ultrapassou o limite de 1000 requisições/mês
- Aguarde o próximo mês ou ative faturamento

### Erro: "Permission denied"
- Configure uma conta de faturamento (mesmo para uso gratuito)
- Verifique as restrições da API Key

## Segurança

⚠️ **IMPORTANTE**: Nunca compartilhe sua API Key publicamente!

- Não faça commit da chave no Git
- Use variáveis de ambiente em produção
- Configure restrições na API Key
- Monitore o uso regularmente

## Suporte

Documentação oficial:
- https://cloud.google.com/vision/docs
- https://cloud.google.com/vision/pricing

---

Desenvolvido para o App Inventário Inteligente
