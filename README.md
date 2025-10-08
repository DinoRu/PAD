# 🏠 PAD HouseHunt - Application Immobilière Côte d'Ivoire

[![Flutter](https://img.shields.io/badge/Flutter-3.16-02569B?logo=flutter)](https://flutter.dev)
[![Dart](https://img.shields.io/badge/Dart-3.2-0175C2?logo=dart)](https://dart.dev)
[![License](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)
[![Platform](https://img.shields.io/badge/Platform-iOS%20%7C%20Android-lightgrey)](https://flutter.dev)

Application mobile professionnelle de recherche immobilière destinée au marché ivoirien, développée avec Flutter pour iOS et Android.

## 📱 Aperçu

HouseHunt est une plateforme moderne qui connecte propriétaires, agents immobiliers et locataires/acheteurs en Côte d'Ivoire. L'application offre une expérience utilisateur intuitive avec des fonctionnalités avancées de recherche et de géolocalisation.

### ✨ Fonctionnalités Principales

- 🔍 **Recherche Avancée** - Filtres par quartier, prix, type de propriété
- 🗺️ **Carte Interactive** - Visualisation des propriétés avec Yandex Maps
- 💬 **Messagerie Intégrée** - Communication directe entre utilisateurs
- 📅 **Réservation de Visites** - Planification simplifiée
- ⭐ **Système d'Avis** - Évaluations et commentaires
- 🔔 **Notifications Push** - Alertes en temps réel
- 👤 **Comptes Pro** - Fonctionnalités avancées pour agents immobiliers

## 🚀 Installation

### Prérequis

- Flutter SDK >= 3.16.0
- Dart SDK >= 3.2.0
- Android Studio / Xcode
- Git

### Étapes d'installation

1. **Cloner le repository**
```bash
git clone https://github.com/votre-username/PAD.git
cd PAD
```

2. **Installer les dépendances**
```bash
flutter pub get
```

3. **Configuration des clés API**

Créer un fichier `.env` à la racine du projet :
```env
YANDEX_MAPS_API_KEY=votre_cle_api
FIREBASE_API_KEY=votre_cle_firebase
BACKEND_API_URL=https://api.househunt.ci
```

4. **Lancer l'application**
```bash
# Mode debug
flutter run

# Mode release
flutter run --release
```

## 🏗️ Architecture

```
lib/
├── core/
│   ├── constants/       # Constantes et configurations
│   ├── errors/          # Gestion des erreurs
│   ├── utils/           # Utilitaires
│   └── widgets/         # Widgets réutilisables
├── features/
│   ├── auth/            # Authentification
│   ├── home/            # Page d'accueil
│   ├── property/        # Gestion des propriétés
│   ├── search/          # Recherche et filtres
│   ├── messages/        # Messagerie
│   ├── booking/         # Réservations
│   └── profile/         # Profil utilisateur
└── main.dart
```

## 📦 Dépendances Principales

```yaml
dependencies:
  flutter:
    sdk: flutter
  
  # UI & Animations
  flutter_animate: ^4.3.0
  cached_network_image: ^3.3.0
  
  # Navigation
  go_router: ^12.1.0
  
  # Maps
  yandex_mapkit: ^4.0.0
  
  # State Management
  flutter_riverpod: ^2.4.0
  
  # Backend
  dio: ^5.4.0
  firebase_core: ^2.24.0
  
  # Storage
  shared_preferences: ^2.2.2
  hive_flutter: ^1.1.0
```

## 🎨 Design System

L'application utilise un thème personnalisé adapté au contexte ivoirien :

- **Couleurs Principales** : Orange (#FF6B35) et Vert (#2A7F3E) - inspirées du drapeau national
- **Typographie** : Inter pour une lisibilité optimale
- **Composants** : Material Design 3 avec personnalisation locale

## 📱 Captures d'écran

| Accueil | Recherche | Détails | Messages |
|---------|-----------|---------|----------|
| ![Home](docs/screenshots/home.png) | ![Search](docs/screenshots/search.png) | ![Details](docs/screenshots/details.png) | ![Chat](docs/screenshots/chat.png) |

## 🧪 Tests

```bash
# Lancer tous les tests
flutter test

# Tests avec couverture
flutter test --coverage

# Tests d'intégration
flutter drive --target=test_driver/app.dart
```

## 📝 Documentation API

La documentation complète de l'API backend est disponible sur : [api.househunt.ci/docs](https://api.househunt.ci/docs)

### Endpoints principaux

- `GET /api/properties` - Liste des propriétés
- `GET /api/properties/:id` - Détails d'une propriété
- `POST /api/bookings` - Créer une réservation
- `GET /api/messages` - Messages de l'utilisateur

## 🚀 Déploiement

### Android
```bash
flutter build apk --release
# ou pour App Bundle
flutter build appbundle --release
```

### iOS
```bash
flutter build ios --release
```

## 🤝 Contribution

Les contributions sont les bienvenues ! Merci de suivre ces étapes :

1. Fork le projet
2. Créer une branche (`git checkout -b feature/AmazingFeature`)
3. Commit les changements (`git commit -m 'Add AmazingFeature'`)
4. Push vers la branche (`git push origin feature/AmazingFeature`)
5. Ouvrir une Pull Request

### Standards de code

- Suivre les [Dart Style Guidelines](https://dart.dev/guides/language/effective-dart/style)
- Utiliser `flutter analyze` avant chaque commit
- Ajouter des tests pour toute nouvelle fonctionnalité

## 📄 License

Ce projet est sous licence MIT - voir le fichier [LICENSE](LICENSE) pour plus de détails.

## 👥 Équipe

- **Lead Developer** - [Diarra Moustapha](https://github.com/dinoru)
- **UI/UX Designer** - [Diarra Moustapha](https://github.com/dinoru)
- **Backend Developer** - [Diarra Moustapha](https://github.com/dinoru)

## 📞 Contact

- **Email** : contact@househunt.ci
- **Site Web** : [househunt.ci](https://househunt.ci)
- **LinkedIn** : [HouseHunt CI](https://linkedin.com/company/househunt-ci)

## 🙏 Remerciements

- [Flutter Team](https://flutter.dev) pour le framework
- [Yandex](https://yandex.com/maps) pour les services de cartographie
- La communauté Flutter Côte d'Ivoire

---

**Développé avec ❤️ à Abidjan, Côte d'Ivoire** 🇨🇮