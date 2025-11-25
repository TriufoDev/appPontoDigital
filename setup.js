#!/usr/bin/env node

/**
 * Script de inicialização do projeto
 * Verifica dependências e configurações necessárias
 */

const fs = require('fs');
const path = require('path');

console.log('🚀 Iniciando verificação do projeto...\n');

// Verificar se node_modules existe
if (!fs.existsSync('node_modules')) {
  console.log('❌ Pasta node_modules não encontrada');
  console.log('📦 Execute: npm install\n');
  process.exit(1);
}

console.log('✅ Dependências instaladas');

// Verificar arquivo .env
if (!fs.existsSync('.env')) {
  console.log('⚠️  Arquivo .env não encontrado');
  console.log('💡 Copie .env.example para .env e configure suas credenciais');
  console.log('   cp .env.example .env\n');
} else {
  console.log('✅ Arquivo .env encontrado');
}

// Verificar configuração da API
const visionServicePath = path.join(__dirname, 'src', 'services', 'VisionService.js');
if (fs.existsSync(visionServicePath)) {
  const content = fs.readFileSync(visionServicePath, 'utf8');
  
  if (content.includes('SUA_CHAVE_API_AQUI')) {
    console.log('⚠️  Google Vision API não configurada');
    console.log('📝 Configure sua chave em: src/services/VisionService.js');
    console.log('📚 Veja o guia: GOOGLE_VISION_SETUP.md\n');
  } else {
    console.log('✅ Google Vision API configurada');
  }
}

// Verificar Expo CLI
const { execSync } = require('child_process');
try {
  execSync('expo --version', { stdio: 'ignore' });
  console.log('✅ Expo CLI instalado');
} catch (error) {
  console.log('⚠️  Expo CLI não encontrado');
  console.log('📦 Instale com: npm install -g expo-cli\n');
}

console.log('\n✨ Verificação concluída!');
console.log('\n📱 Para iniciar o app:');
console.log('   npm start');
console.log('\n📖 Documentação:');
console.log('   README.md - Visão geral');
console.log('   GOOGLE_VISION_SETUP.md - Configurar IA');
console.log('   DESENVOLVIMENTO.md - Guia de desenvolvimento');
console.log('\n🎯 Próximos passos:');
console.log('   1. Configure a Google Vision API (se ainda não fez)');
console.log('   2. Execute: npm start');
console.log('   3. Escaneie o QR Code com o app Expo Go');
console.log('   4. Comece a usar!\n');
