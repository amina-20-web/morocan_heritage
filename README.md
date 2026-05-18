# Morocco Cultural Legacy App

Application Flutter premium pour la découverte du patrimoine culturel marocain.

## Fonctionnalités incluses

- Home immersive: hero title, recherche, bouton Discover, lieu à la une, régions populaires
- Navigation basse incurvée: Home, Map, Palette, Events, Profile
- Design dark luxury: dégradé noir/vert/orange, cartes glassmorphism, animations fluides
- Structure Firebase: Auth, Firestore, Storage (services de base)
- IA Gemini: chatbot culturel + point d'entrée Vision (analyse d'objet artistique)
- Écrans: Regions, Arts, Events, Profile, Auth (base)

## Configuration

1. Installer Flutter SDK.
2. Lancer:
   - `flutter pub get`
3. Configurer Firebase (fichiers natifs + `firebase_options.dart` si utilisé).
4. Fournir la clé Gemini:
   - `flutter run --dart-define=GEMINI_API_KEY=VOTRE_CLE`

## Collections Firestore attendues

- `Regions`: `name`, `description`, `image`, `traditions`
- `Artists`: `name`, `bio`, `education`, `style`, `image`
- `Artworks`: `title`, `category`, `meaning`, `region`, `image`
- `Events`: `title`, `city`, `date`, `description`, `image`
