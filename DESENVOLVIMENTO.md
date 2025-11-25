# Guia de Desenvolvimento

## Comandos Úteis

### Desenvolvimento

```bash
# Iniciar servidor de desenvolvimento
npm start

# Iniciar no Android
npm run android

# Iniciar no iOS
npm run ios

# Iniciar no web
npm run web

# Limpar cache
expo start -c
```

### Build

```bash
# Build Android (APK)
expo build:android -t apk

# Build Android (Bundle)
expo build:android -t app-bundle

# Build iOS
expo build:ios

# Build para publicação
eas build --platform android
eas build --platform ios
```

## Estrutura de Código

### Adicionar Nova Funcionalidade

1. Criar componente/tela em `src/screens/`
2. Adicionar rota em `App.js`
3. Implementar lógica de negócio em `src/services/`
4. Testar no dispositivo

### Modificar Serviços

#### StorageService.js
Gerencia armazenamento local (AsyncStorage)

```javascript
// Adicionar novo método
async getStatistics() {
  const inventory = await this.loadInventory();
  return {
    total: inventory.length,
    categories: [...new Set(inventory.map(i => i.category))]
  };
}
```

#### VisionService.js
Integração com IA para análise de imagens

```javascript
// Personalizar extração de dados
extractProductInfo(visionData) {
  // Seu código personalizado aqui
}
```

#### ExcelService.js
Importação/exportação de Excel

```javascript
// Adicionar nova coluna na exportação
exportToExcel(inventory) {
  const exportData = inventory.map(item => ({
    'Nova Coluna': item.newField,
    // ... outras colunas
  }));
}
```

## Personalização

### Alterar Cores do Tema

Em cada arquivo de screen, modifique os `styles`:

```javascript
const styles = StyleSheet.create({
  // Cores primárias
  primaryColor: '#6200ee',
  secondaryColor: '#03dac6',
});
```

### Adicionar Novo Campo no Inventário

1. Atualizar `ManualEntryScreen.js`:
```javascript
const [formData, setFormData] = useState({
  // ... campos existentes
  novocampo: '',
});
```

2. Adicionar input:
```javascript
<TextInput
  label="Novo Campo"
  value={formData.novocamp}
  onChangeText={(value) => handleInputChange('novocampo', value)}
/>
```

3. Atualizar `InventoryScreen.js` para exibir o novo campo

### Alterar Layout da Tela Inicial

Edite `src/screens/HomeScreen.js`:

```javascript
const menuItems = [
  // Adicione novos itens aqui
  {
    title: 'Nova Funcionalidade',
    description: 'Descrição',
    icon: 'nome-do-icone',
    color: '#cor-hex',
    onPress: () => navigation.navigate('NovaTela'),
  },
];
```

## Ícones Disponíveis

O app usa **Material Community Icons**: https://materialdesignicons.com/

Exemplos:
- `barcode-scan`
- `package-variant`
- `warehouse`
- `file-excel`
- `camera`
- `clipboard-list`

## Debugging

### Console Logs

```javascript
console.log('Debug:', variavel);
```

### React Native Debugger

1. Instalar: https://github.com/jhen0409/react-native-debugger
2. No app, pressionar `Ctrl+M` (Android) ou `Cmd+D` (iOS)
3. Selecionar "Debug"

### Expo Dev Tools

```bash
npm start
```

Acesse: http://localhost:19002

## Testes

### Testar Scanner sem IA

Comentar a chamada da API em `ScannerScreen.js`:

```javascript
// const visionData = await VisionService.analyzeImage(photo.uri);
const visionData = {
  texts: ['TESTE', '123456'],
  labels: [{description: 'Product', score: 0.9}],
  barcode: '123456789'
};
```

### Testar Importação Excel

Arquivo de exemplo em: `exemplo-inventario.xlsx`

## Performance

### Otimizar Carregamento de Imagens

```javascript
import { Image } from 'react-native';

<Image
  source={{ uri: imageUri }}
  resizeMode="contain"
  style={{ width: 200, height: 200 }}
/>
```

### Reduzir Tamanho do Build

1. Remover console.logs:
```bash
npm install --save-dev babel-plugin-transform-remove-console
```

2. Em `babel.config.js`:
```javascript
plugins: ['transform-remove-console']
```

## Problemas Comuns

### Erro: "Module not found"
```bash
rm -rf node_modules
npm install
expo start -c
```

### Erro: "Unable to resolve module"
```bash
npx expo install --fix
```

### Câmera não funciona
- Verificar permissões no `app.json`
- Testar em dispositivo físico (não funciona em alguns emuladores)

### Excel não importa
- Verificar formato do arquivo (.xlsx ou .xls)
- Confirmar que tem as colunas corretas

## Publicação

### Android (Google Play)

1. Gerar APK:
```bash
expo build:android -t apk
```

2. Baixar APK quando pronto
3. Criar conta Google Play Developer
4. Upload do APK na console

### iOS (App Store)

1. Gerar IPA:
```bash
expo build:ios
```

2. Baixar IPA quando pronto
3. Upload via Application Loader (Xcode)

### EAS Build (Recomendado)

```bash
npm install -g eas-cli
eas login
eas build:configure
eas build --platform android
eas build --platform ios
```

## Contribuição

1. Fork o projeto
2. Crie uma branch: `git checkout -b feature/nova-funcionalidade`
3. Commit: `git commit -m 'Adiciona nova funcionalidade'`
4. Push: `git push origin feature/nova-funcionalidade`
5. Abra um Pull Request

## Recursos

- [Expo Docs](https://docs.expo.dev/)
- [React Native Docs](https://reactnative.dev/)
- [React Navigation](https://reactnavigation.org/)
- [React Native Paper](https://callstack.github.io/react-native-paper/)

---

Dúvidas? Abra uma issue no GitHub!
