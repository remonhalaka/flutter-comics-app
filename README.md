
# Application Hybride — finsessiongr02

Une application mobile multiplateforme développée avec Flutter pour le projet de fin de session. Cette application permet la gestion et la consultation d'incidents (issues) avec des écrans de connexion, d'historique et de détails.

**Statut**: Prototype / Projet scolaire

**Technologies principales**
- Flutter (Dart)
- Android / iOS / Web

**Fonctionnalités clés**
- Authentification basique (écran de connexion)
- Liste et historique des incidents
- Détail d'un incident avec informations enrichies
- Organisation MVVM légère (views / viewmodels / services)

**Structure importante du projet**
- [lib/main.dart](lib/main.dart) — point d'entrée de l'application
- [lib/pages/home.dart](lib/pages/home.dart) — écran d'accueil
- [lib/pages/login.dart](lib/pages/login.dart) — écran de connexion
- [lib/pages/details.dart](lib/pages/details.dart) — écran de détail d'une issue
- [lib/pages/history.dart](lib/pages/history.dart) — historique des issues
- [lib/services/api_service.dart](lib/services/api_service.dart) — service HTTP / logique d'API
- [lib/viewmodels/tokencontext.dart](lib/viewmodels/tokencontext.dart) — gestion du token d'authentification

Prendre en compte les modèles dans `lib/models/` pour la structure des données (`issue.dart`, `issue_details.dart`, `page.dart`).

Prérequis
- Flutter SDK (version stable recommandée)
- Android SDK (ou Xcode pour iOS) et émulateur/simulateur ou appareil physique
- Git

Installation & exécution (développement)
1. Cloner le dépôt

```bash
git clone <repo-url>
cd finsessiongr02
```

2. Installer les dépendances

```bash
flutter pub get
```

3. Lancer l'application

```bash
flutter run            # Lance sur l'appareil/émulateur connecté
flutter run -d chrome  # Lance sur le navigateur (web)
```

Construction (release)

```bash
flutter build apk      # Android APK
flutter build ios      # iOS (sur macOS)
flutter build web      # Web
```

Configuration
- L'URL ou les paramètres de l'API se trouvent dans [lib/services/api_service.dart](lib/services/api_service.dart). Adaptez-les selon l'environnement (dev / prod).

Tests
- Aucun test automatisé n'est inclus dans la version courante. 