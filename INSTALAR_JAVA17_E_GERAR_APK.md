# 🚀 Como Instalar Java 17 e Gerar o APK

## ❌ Problema Atual
Você tem **Java 25** instalado, mas o React Native 0.76.5 (SDK 54) precisa de **Java 17**.

---

## ✅ Solução: Instalar Java 17

### **Opção 1: Usando Winget (Recomendado)**
```powershell
winget install Microsoft.OpenJDK.17
```

### **Opção 2: Download Manual**
1. Acesse: https://learn.microsoft.com/pt-br/java/openjdk/download#openjdk-17
2. Baixe o instalador MSI para Windows x64
3. Execute o instalador
4. Reinicie o terminal

---

## 🔧 Configurar JAVA_HOME

Após instalar o Java 17, configure a variável de ambiente:

```powershell
# Definir JAVA_HOME para Java 17
$env:JAVA_HOME = "C:\Program Files\Microsoft\jdk-17.0.13.11-hotspot"
$env:PATH = "$env:JAVA_HOME\bin;$env:PATH"

# Verificar se está correto
java -version
# Deve mostrar: openjdk version "17.0.x"
```

---

## 📱 Gerar o APK

Depois de instalar o Java 17:

```powershell
# 1. Navegar para a pasta android
cd C:\d\app.ivent\android

# 2. Executar o build do Gradle
.\gradlew.bat assembleRelease

# 3. Aguardar 5-10 minutos até ver: BUILD SUCCESSFUL

# 4. O APK estará em:
# android\app\build\outputs\apk\release\app-release.apk
```

---

## 🎯 Passo a Passo Completo

### **1. Instalar Java 17**
```powershell
winget install Microsoft.OpenJDK.17
```

### **2. Fechar e Reabrir o PowerShell**

### **3. Verificar a versão**
```powershell
java -version
```

### **4. Se ainda mostrar Java 25, definir manualmente:**
```powershell
$env:JAVA_HOME = "C:\Program Files\Microsoft\jdk-17.0.13.11-hotspot"
$env:PATH = "$env:JAVA_HOME\bin;$env:PATH"
```

### **5. Gerar o APK**
```powershell
cd C:\d\app.ivent\android
.\gradlew.bat assembleRelease
```

---

## 📦 Localização do APK Final

Após o build ser concluído com sucesso, o APK estará em:

```
C:\d\app.ivent\android\app\build\outputs\apk\release\app-release.apk
```

---

## 🆘 Problemas Comuns

### **Erro: "Unsupported class file major version 69"**
- Você ainda está usando Java 25
- Solução: Feche todos os terminais, reinstale Java 17 e abra novo terminal

### **Erro: "gradlew.bat não encontrado"**
- Você não está na pasta `android`
- Solução: `cd C:\d\app.ivent\android`

### **Build demora muito**
- Normal! O primeiro build leva 5-10 minutos
- Não interrompa com Ctrl+C

---

## 📝 Atualização Realizada

✅ **Projeto atualizado para Expo SDK 54!**

- Expo SDK: 51.0.0 → **54.0.0**
- React Native: 0.74.0 → **0.76.5**
- React: 18.2.0 → **18.3.1**
- React Navigation: v6 → **v7**
- Todas as bibliotecas compatíveis com SDK 54

---

## 🎉 Após Gerar o APK

1. Copie o arquivo `app-release.apk` para seu celular
2. Ative "Fontes Desconhecidas" nas configurações do Android
3. Instale o APK
4. Abra o app **Inventário Inteligente**

---

**Desenvolvido por Mateus Triunfo © 2024-2025**
