import React from 'react';
import { Platform } from 'react-native';
import { NavigationContainer } from '@react-navigation/native';
import { createStackNavigator } from '@react-navigation/stack';
import { Provider as PaperProvider } from 'react-native-paper';
import { StatusBar } from 'expo-status-bar';

// Importar telas
import HomeScreen from './src/screens/HomeScreen';
import ScannerScreen from './src/screens/ScannerScreen';
import ScannerScreenWeb from './src/screens/ScannerScreenWeb';
import InventoryScreen from './src/screens/InventoryScreen';
import ManualEntryScreen from './src/screens/ManualEntryScreen';
import ImportExcelScreen from './src/screens/ImportExcelScreen';

// Selecionar componente de scanner baseado na plataforma
const ScannerComponent = Platform.OS === 'web' ? ScannerScreenWeb : ScannerScreen;

const Stack = createStackNavigator();

export default function App() {
  return (
    <PaperProvider>
      <NavigationContainer>
        <StatusBar style="auto" />
        <Stack.Navigator
          initialRouteName="Home"
          screenOptions={{
            headerStyle: {
              backgroundColor: '#6200ee',
            },
            headerTintColor: '#fff',
            headerTitleStyle: {
              fontWeight: 'bold',
            },
          }}
        >
          <Stack.Screen 
            name="Home" 
            component={HomeScreen} 
            options={{ title: 'Inventário Inteligente' }}
          />
          <Stack.Screen 
            name="Scanner" 
            component={ScannerComponent} 
            options={{ title: 'Escanear Produto' }}
          />
          <Stack.Screen 
            name="Inventory" 
            component={InventoryScreen} 
            options={{ title: 'Lista de Inventário' }}
          />
          <Stack.Screen 
            name="ManualEntry" 
            component={ManualEntryScreen} 
            options={{ title: 'Entrada Manual' }}
          />
          <Stack.Screen 
            name="ImportExcel" 
            component={ImportExcelScreen} 
            options={{ title: 'Importar Excel' }}
          />
        </Stack.Navigator>
      </NavigationContainer>
    </PaperProvider>
  );
}
