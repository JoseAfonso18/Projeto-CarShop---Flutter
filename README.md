# Car Shop - Sistema de Controle de Estoque

## 📱 Sobre o Projeto

**Car Shop** é um sistema de controle de estoque desenvolvido para lojas de veículos, criado como parte da disciplina de Desenvolvimento Mobile com Dart e Flutter. O aplicativo oferece uma interface moderna e intuitiva para gerenciar o inventário de veículos, incluindo funcionalidades de cadastro, consulta, edição e controle de estoque.

## 🎯 Objetivos

- **Controle de Estoque**: Gerenciar quantidade e status dos veículos em estoque
- **Interface Moderna**: Design responsivo e intuitivo seguindo as melhores práticas de UX/UI
- **Navegação Fluida**: Sistema de rotas e navegação entre telas implementado
- **Gerenciamento de Estado**: Uso do Provider para gerenciar o estado da aplicação
- **Dados Mockados**: Sistema funcional com dados de exemplo para demonstração

## 🚀 Funcionalidades Implementadas

### ✅ Etapa 1 - Estrutura Inicial e Layout Base

- [x] **Configuração Inicial**: Projeto Flutter configurado com dependências necessárias
- [x] **Navegação e Rotas**: Sistema de navegação entre 3 telas principais
- [x] **Estrutura de Layouts**: Telas com layout básico usando widgets fundamentais
- [x] **Tela Principal (Home)**: Dashboard com lista de veículos e estatísticas
- [x] **Tela de Detalhes**: Visualização completa das informações do veículo
- [x] **Tela de Configurações**: Preferências e configurações do sistema
- [x] **Navegação Inferior**: Bottom navigation bar para alternar entre telas

### 🔄 Funcionalidades para Próximas Etapas

- [ ] **Cadastro de Veículos**: Formulário para adicionar novos veículos
- [ ] **Edição de Veículos**: Modificar informações existentes
- [ ] **Controle de Estoque**: Ajustar quantidades e status
- [ ] **Persistência de Dados**: Integração com banco de dados local
- [ ] **APIs Externas**: Consumo de APIs para dados reais
- [ ] **Notificações**: Alertas sobre estoque baixo
- [ ] **Relatórios**: Exportação de dados e relatórios

## 🏗️ Arquitetura do Projeto

```
lib/
├── main.dart                 # Ponto de entrada da aplicação
├── models/                   # Modelos de dados
│   └── vehicle.dart         # Modelo do veículo
├── providers/                # Gerenciamento de estado
│   └── vehicle_provider.dart # Provider para veículos
├── screens/                  # Telas da aplicação
│   ├── home_screen.dart     # Tela principal
│   ├── vehicle_details_screen.dart # Detalhes do veículo
│   └── settings_screen.dart # Configurações
├── widgets/                  # Widgets reutilizáveis
│   ├── vehicle_card.dart    # Card do veículo
│   └── stats_card.dart      # Card de estatísticas
└── utils/                    # Utilitários e helpers
```

## 🛠️ Tecnologias Utilizadas

- **Flutter**: Framework de desenvolvimento mobile
- **Dart**: Linguagem de programação
- **Provider**: Gerenciamento de estado
- **Material Design**: Sistema de design do Google
- **HTTP**: Para futuras integrações com APIs
- **Shared Preferences**: Para persistência local

## 📱 Telas Implementadas

### 1. **Tela Principal (Home)**
- Dashboard com estatísticas do estoque
- Lista de veículos com cards informativos
- Barra de pesquisa funcional
- Botão para adicionar novos veículos
- Indicadores visuais de status do estoque

### 2. **Tela de Detalhes do Veículo**
- Informações completas do veículo
- Imagem em destaque
- Dados técnicos e comerciais
- Ações para editar e excluir
- Controle de estoque

### 3. **Tela de Configurações**
- Preferências do usuário
- Configurações do sistema
- Informações sobre o aplicativo
- Opções de backup e exportação

## 🎨 Design e UX

- **Material Design 3**: Interface moderna e consistente
- **Cores**: Paleta baseada em azul para transmitir confiança
- **Tipografia**: Roboto para melhor legibilidade
- **Cards**: Layout em cards para melhor organização visual
- **Responsividade**: Adaptação para diferentes tamanhos de tela
- **Ícones**: Uso consistente de ícones Material Design

## 📊 Dados de Exemplo

O sistema inclui dados mockados para demonstração:
- Toyota Corolla 2023
- Honda Civic 2023
- Volkswagen Golf 2023
- Ford Focus 2023

Cada veículo possui informações completas incluindo preço, quantidade em estoque, descrição e imagem.

## 🚀 Como Executar

1. **Clone o repositório**:
   ```bash
   git clone [URL_DO_REPOSITORIO]
   cd car_shop
   ```

2. **Instale as dependências**:
   ```bash
   flutter pub get
   ```

3. **Execute o aplicativo**:
   ```bash
   flutter run
   ```

## 📋 Pré-requisitos

- Flutter SDK 3.8.1 ou superior
- Dart SDK
- Android Studio / VS Code
- Emulador Android ou dispositivo físico

## 🔧 Dependências

```yaml
dependencies:
  flutter:
    sdk: flutter
  cupertino_icons: ^1.0.8
  http: ^1.1.0
  provider: ^6.1.1
  shared_preferences: ^2.2.2
  intl: ^0.19.0
```

## 📝 Notas de Desenvolvimento

- **Estado**: Gerenciado com Provider para simplicidade e eficiência
- **Navegação**: Implementada com MaterialPageRoute e BottomNavigationBar
- **Widgets**: Componentes reutilizáveis para manutenibilidade
- **Responsividade**: Layout adaptativo para diferentes dispositivos
- **Acessibilidade**: Uso de tooltips e labels descritivos

## 🎓 Disciplina

**Desenvolvimento Mobile com Dart e Flutter**  
**Professor**: [Nome do Professor]  
**Período**: 6º Período  
**Semestre**: 2025.2

## 👥 Desenvolvedores

- José Afonso Machado da Cruz
- Luis Gustavo Romanichen Domingues
- Gustavo Ferreira dos Santos

## 📅 Cronograma

- **Entrega Parcial 1**: 22/08/2025 ✅
- **Entrega Parcial 2**: [Data] 🔄
- **Apresentação Final**: [Data] 📋


**Car Shop** - Controle de Estoque para Lojas de Veículos 🚗
