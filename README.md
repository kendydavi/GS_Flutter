# 🚀 Space Mission GS — Gerenciador de Missões Espaciais

> **Global Solution 2025 · FIAP · Indústria Espacial**

Aplicação Flutter para gerenciamento de missões espaciais, com autenticação Firebase, CRUD em tempo real via Firestore e consulta à API pública da SpaceX.

---

## Descrição da Solução

O **Space Mission GS** permite que usuários autenticados cadastrem, monitorem e gerenciem missões espaciais personalizadas. Além do CRUD próprio, o app consome a **SpaceX REST API (v4)** para exibir lançamentos reais — próximos e passados — com suporte a favoritos persistidos localmente via SharedPreferences.

### Proposta da Aplicação

Com o crescimento da indústria espacial privada, equipes de engenharia precisam de ferramentas ágeis para rastrear missões. Este app oferece:

- **Gestão de missões próprias**: cadastro com nome, foguete, data, status e descrição
- **Acompanhamento de lançamentos SpaceX**: dados reais da API, com filtro entre próximos e passados
- **Sistema de favoritos**: marca lançamentos de interesse persistidos offline
- **Autenticação segura**: cada usuário acessa apenas suas próprias missões

---

## Arquitetura

O projeto segue **MVVM** com as seguintes camadas:

```
lib/
├── core/                        # Configurações globais
│   ├── app_theme.dart           # Tema dark space
│   ├── dependency_injections.dart  # GetIt DI container
│   └── firebase_options.dart    # Config Firebase (gerada pelo FlutterFire CLI)
│
├── domain/
│   └── models/
│       ├── mission_model.dart   # Modelo de missão (Firestore)
│       └── launch_model.dart    # Modelo de lançamento (SpaceX API)
│
├── data/
│   ├── services/                # Acesso a dados externos
│   │   ├── auth_firebase_service.dart
│   │   ├── mission_firestore_service.dart
│   │   ├── launch_api_service.dart      # HTTP → SpaceX API
│   │   └── preferences_service.dart     # SharedPreferences
│   └── repositories/            # Abstração para ViewModels
│       ├── auth_repository.dart
│       ├── mission_repository.dart
│       ├── launch_repository.dart
│       └── preferences_repository.dart
│
├── presentation/
│   ├── view_models/             # ChangeNotifier ViewModels
│   │   ├── login_view_model.dart
│   │   ├── registration_view_model.dart
│   │   ├── home_view_model.dart
│   │   └── launches_view_model.dart
│   ├── widgets/                 # Componentes reutilizáveis
│   │   ├── mission_card.dart
│   │   ├── launch_card.dart
│   │   ├── status_badge.dart
│   │   ├── app_text_field.dart
│   │   ├── app_button.dart
│   │   └── loading_overlay.dart
│   ├── splash_screen.dart       # Tela inicial (verifica auth)
│   ├── login_screen.dart
│   ├── registration_screen.dart
│   ├── home_screen.dart         # Lista missões + tabs SpaceX
│   ├── mission_detail_screen.dart
│   ├── add_mission_screen.dart  # Criar / editar missão
│   └── launches_screen.dart     # Lançamentos SpaceX
│
└── main.dart
```

---

## Tecnologias e Dependências

| Pacote | Uso |
|--------|-----|
| `provider` | Gerenciamento de estado (ChangeNotifier) |
| `get_it` | Injeção de dependência |
| `firebase_auth` | Autenticação de usuários |
| `cloud_firestore` | Banco de dados em tempo real |
| `shared_preferences` | Persistência local (favoritos) |
| `http` | Consumo da SpaceX REST API |
| `intl` | Formatação de datas (pt-BR) |
| `flutter_localizations` | Localização em português |

**API Externa:** [SpaceX API v4](https://api.spacexdata.com/v4) — gratuita, sem autenticação

---

## Como Executar

### Pré-requisitos
- Flutter SDK ≥ 3.3.0
- Conta no [Firebase Console](https://console.firebase.google.com)
- FlutterFire CLI: `dart pub global activate flutterfire_cli`

### Configuração Firebase

1. Crie um projeto no Firebase Console
2. Ative **Authentication** → Email/Senha
3. Ative **Firestore Database** (modo de produção ou teste)
4. No terminal, na raiz do projeto:
   ```bash
   flutterfire configure
   ```
   Isso sobrescreverá `lib/core/firebase_options.dart` com suas credenciais reais.

5. Adicione o arquivo `android/app/google-services.json` (baixe do Firebase Console)

### Regras Firestore recomendadas
```
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    match /users/{userId}/missions/{missionId} {
      allow read, write: if request.auth != null && request.auth.uid == userId;
    }
  }
}
```

### Executar
```bash
flutter pub get
flutter run
```

---

## Funcionalidades

- [x] Login e cadastro com Firebase Authentication
- [x] CRUD de missões espaciais em tempo real (Firestore)
- [x] Listagem com StreamBuilder (atualização automática)
- [x] Tela de detalhes da missão com edição e exclusão
- [x] Lançamentos SpaceX (próximos e passados) via REST API
- [x] Sistema de favoritos com SharedPreferences
- [x] Tratamento de estados: inicial, carregamento, sucesso e erro
- [x] Tema dark space-themed com StatusBadge colorido por status
- [x] Formulário com validação completa

---

## Integrantes do Grupo

| Nome | RM |
|------|----|
| *(preencher)* | RM XXXXX |
| *(preencher)* | RM XXXXX |
| *(preencher)* | RM XXXXX |

---

## Vídeo Pitch

> [Link do vídeo no YouTube/Drive](https://link-do-video)

---

## Repositório GitHub

> [https://github.com/kendydavi/gs_flutter](https://github.com/kendydavi/gs_flutter)
