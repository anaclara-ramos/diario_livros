# Diário de Livros Lidos

CRUD simples com Flutter + Firebase Firestore.

---

## Estrutura do Projeto

```
diario_livros/
├── lib/
│   ├── main.dart
│   ├── firebase_options.dart        
│   └── screens/
│       ├── lista_livros_screen.dart
│       └── formulario_livro_screen.dart
├── android/
│   └── app/
│       └── google-services.json  
└── pubspec.yaml
```

---

## Como configurar o Firebase

### 1. Criar projeto no Firebase
1. Acesse https://console.firebase.google.com
2. Clique em "Adicionar projeto"
3. Dê um nome e clique em "Criar projeto"

### 2. Criar o Firestore
1. No menu lateral, clique em "Firestore Database"
2. Clique em "Criar banco de dados"
3. Selecione "Iniciar no modo de teste"
4. Escolha a região e clique em "Criar"

### 3. Adicionar app Android
1. Na tela inicial do projeto, clique no ícone "Android"
2. No campo "Nome do pacote", digite: `com.example.diario_livros`
3. Clique em "Registrar app"
4. Baixe o arquivo `google-services.json`
5. Coloque o arquivo em `android/app/google-services.json`

### 4. Configurar o firebase_options.dart
O arquivo `lib/firebase_options.dart` já está criado mas com valores de exemplo.

Usar o FlutterFire CLI:
```bash
dart pub global activate flutterfire_cli
flutterfire configure
```
Esse comando gera o `firebase_options.dart` automaticamente com os dados corretos.


## Como rodar

```bash
flutter pub get
flutter run
```

---

## Funcionalidades

- **Listar** livros em tempo real
- **Cadastrar** novo livro (botão +)
- **Editar** livro (toque no item)
- **Excluir** livro (ícone de lixeira)

### Campos
- Título
- Autor
- Gênero
- Nota
- Comentários
