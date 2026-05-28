# CentraLoja — App Mobile

Hub de catálogos digitais para pequenos comércios. Consumidores navegam pelas lojas e enviam pedidos pelo WhatsApp. Lojistas gerenciam seus catálogos com fotos diretamente pelo celular.

---

## Acesso de Teste — Área do Lojista

> Crie essa conta na primeira vez acessando **"Sou Lojista" → "Criar conta"** dentro do app.

| Campo  | Valor                    |
|--------|--------------------------|
| Nome   | Lojista Teste            |
| E-mail | `teste@centraloja.com`   |
| Senha  | `Teste@123`              |

---

## Onde cada dado fica

| Dado | Armazenamento |
|------|---------------|
| Login e sessão do lojista | Firebase Auth (nuvem) |
| Catálogos (nome, categoria, WhatsApp...) | Cloud Firestore (nuvem) |
| Produtos (nome, preço, categoria...) | Cloud Firestore (nuvem) |
| Imagens (logo, banner, fotos de produto) | Dispositivo local |
| Lojas de exemplo | Código local (`database.dart`) |

**Por que imagens são locais?** Evita custo com Firebase Storage. As imagens ficam salvas em uma pasta dedicada do app no dispositivo (`Android/data/com.example.centraloja/files/CentraLoja/`), similar ao comportamento do WhatsApp com seus arquivos de mídia.

---

## Experiência do Consumidor

```
1. Abre o app → vê banner destaque + linhas de catálogos (estilo Netflix)
2. Toca numa loja → página iFood-style com banner, logo, produtos por categoria
3. Usa a busca para filtrar produtos
4. Adiciona itens ao carrinho com +/−
5. Toca no FAB do carrinho → revisa o pedido
6. "Pedir via WhatsApp" → mensagem pré-formatada abre no WhatsApp do lojista
```

---

## Experiência do Lojista

```
1. Toca em "Sou Lojista" na home → faz login ou cria conta
2. Vê dashboard com seus catálogos
3. Cria novo catálogo: banner, logo, nome, WhatsApp, categoria, descrição
4. Gerencia produtos: nome, descrição, preço, categoria, foto (câmera ou galeria)
5. Ativa/desativa catálogo com um toggle → aparece ou some da home pública
```

---

## Estrutura de Pastas

```
lib/
├── main.dart                           ← Firebase.initializeApp + Provider
├── firebase_options.dart               ← credenciais Firebase (não commitar)
├── theme/
│   └── app_theme.dart                  ← AppColors + ThemeData
├── models/
│   ├── store.dart                      ← Store (lojas hardcoded)
│   ├── product.dart                    ← Product (produtos hardcoded)
│   └── catalog.dart                    ← Catalog + CatalogProduct (Firestore)
├── data/
│   └── database.dart                   ← 9 lojas de exemplo (sempre visíveis)
├── state/
│   └── cart_state.dart                 ← CartState: carrinho global (Provider)
├── services/
│   ├── auth_service.dart               ← Firebase Auth: register, login, logout
│   └── catalog_service.dart            ← Firestore CRUD + salvar imagens localmente
├── widgets/
│   ├── cart_panel.dart                 ← Drawer lateral do carrinho
│   └── smart_image.dart                ← exibe local (Image.file) ou URL (CachedNetworkImage)
└── screens/
    ├── home_screen.dart                ← home Netflix-style
    ├── store_screen.dart               ← página iFood das lojas hardcoded
    ├── catalog_view_screen.dart        ← página iFood dos catálogos Firestore
    ├── auth/
    │   ├── login_screen.dart
    │   └── register_screen.dart
    └── owner/
        ├── owner_dashboard_screen.dart ← lista de catálogos do lojista
        ├── catalog_form_screen.dart    ← criar/editar catálogo
        └── catalog_products_screen.dart← gerenciar produtos
```

---

## Tecnologias

| Camada | Tecnologia | Função |
|--------|------------|--------|
| UI | Flutter + Material 3 | SDK mobile |
| Estado | Provider (ChangeNotifier) | Carrinho global |
| Autenticação | Firebase Auth | Login de lojistas |
| Banco de dados | Cloud Firestore | Catálogos e produtos em tempo real |
| Imagens | path_provider + image_picker | Salvar fotos localmente no dispositivo |
| Cache de imagens | cached_network_image | Para imagens de URLs (lojas exemplo) |
| WhatsApp | url_launcher | Deep link para o lojista |

---

## Como Rodar

### Pré-requisitos

- Flutter SDK `>=3.3.0`
- Android Studio ou VS Code com extensão Flutter
- **Windows:** Developer Mode ativado (`start ms-settings:developers`)
- Projeto Firebase com Auth e Firestore habilitados

### Primeira vez

```bash
# Instalar FlutterFire CLI (uma vez por máquina)
dart pub global activate flutterfire_cli

# Conectar ao Firebase (gera lib/firebase_options.dart)
flutterfire configure

# Instalar dependências
flutter pub get
```

### Rodar

```bash
flutter run
```

### Regras Firestore (Firebase Console → Firestore → Regras)

```
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    match /{document=**} {
      allow read: if true;
      allow write: if request.auth != null;
    }
  }
}
```

---

## Imagens — Como funciona

Quando o lojista seleciona uma foto (câmera ou galeria):

1. O app copia o arquivo para a pasta dedicada do dispositivo:
   ```
   Android/data/com.example.centraloja/files/CentraLoja/
   ```
2. O caminho local do arquivo é salvo no Firestore (ex: `/storage/emulated/0/.../foto.jpg`)
3. O widget `SmartImage` detecta automaticamente se o valor é um caminho local ou uma URL e exibe corretamente

> **Nota:** as imagens só aparecem no dispositivo onde foram tiradas. Em outros dispositivos, o app exibe um fallback (inicial do nome ou fundo escuro). Para um catálogo compartilhado entre dispositivos, seria necessário usar Firebase Storage.

---

## Paleta de Cores

| Constante | Hex | Uso |
|-----------|-----|-----|
| `AppColors.dark` | `#0A192F` | Fundo principal |
| `AppColors.darkCard` | `#112240` | Cards, Drawer, AppBar |
| `AppColors.darkBorder` | `#1E3A5F` | Bordas |
| `AppColors.purpleSoft` | `#7C3AED` | FAB, botões de ação |
| `AppColors.lime` | `#BEF264` | Preços, CTAs, toggle ativo |
| `AppColors.textPrimary` | `#E6F1FF` | Texto principal |
| `AppColors.textSecondary` | `#8892B0` | Texto auxiliar |
| `AppColors.danger` | `#F87171` | Erros, ações destrutivas |

Todas as cores ficam em `lib/theme/app_theme.dart`. Nunca use cores hardcoded.

---

## Configuração Android

O `android/app/src/main/AndroidManifest.xml` deve conter:

```xml
<uses-permission android:name="android.permission.CAMERA"/>
<uses-permission android:name="android.permission.READ_MEDIA_IMAGES"/>
<uses-permission android:name="android.permission.READ_EXTERNAL_STORAGE"
    android:maxSdkVersion="32"/>
<uses-permission android:name="android.permission.INTERNET"/>

<queries>
  <package android:name="com.whatsapp" />
  <package android:name="com.whatsapp.w4b" />
</queries>
```
