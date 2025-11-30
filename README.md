# Intégration SDK Flutter

Ce projet a été réalisé dans le cadre du test technique proposé par Azeoo. L'objectif principal est de développer un SDK en Flutter affichant un profil utilisateur, puis de l'intégrer dans une application React Native.


## Objectif du projet

Le but est de démontrer la capacité à :
1.  **Créer un SDK modulaire en Flutter** capable de récupérer des données depuis une API et d'afficher une interface utilisateur (un profil).
2.  **Intégrer ce SDK** dans une application hôte (ici, React Native).
3.  **Gérer la communication** entre l'application React Native et le module Flutter pour passer des paramètres (l'ID de l'utilisateur).

## Architecture et Choix Techniques

### 1. Application Hôte (React Native)

-   **Framework** : React Native (TypeScript) a été choisi pour l'application principale, conformément à la demande.
-   **Navigation** : La navigation par onglets est gérée par `@react-navigation/bottom-tabs`, une solution standard et robuste dans l'écosystème React Native.
-   **Gestion d'état** : L'état de l'ID utilisateur (`userId`) est géré localement avec le hook `useState` de React. Pour assurer la persistance de l'ID entre les sessions, `@react-native-async-storage/async-storage` est utilisé.
-   **Communication RN -> Flutter** : L'approche envisagée est l'utilisation de **Native Modules** (pour Android et iOS). L'application React Native invoquera une méthode native qui, à son tour, lancera l'écran Flutter avec le `userId` en paramètre.

### 2. SDK (Flutter)

-   **Framework** : Flutter a été utilisé pour le développement du module d'affichage du profil, comme spécifié.
-   **Gestion des appels API** : Le package `http` ou `dio` sera utilisé dans le module Flutter pour effectuer l'appel à l'API `https://api.azeoo.dev/v1/users/me` et récupérer les données du profil.
-   **Intégration** : Le SDK est conçu comme un **Flutter Module**, ce qui permet de le compiler en tant que bibliothèque Android (AAR) et iOS (Framework) pour une intégration propre dans des projets natifs existants, qui serviront de pont pour React Native.

## Structure du Dépôt

Le projet est organisé comme suit :

```
/
├── rn_app/           # Application React Native (l'application hôte)
│   ├── App.tsx       # Point d'entrée avec la navigation et la logique des onglets
│   └── ...
├── flutter_sdk/      # (Prévu) Module Flutter contenant l'écran de profil
│   └── ...
└── README.md         # Ce fichier
```

## Prérequis

Assurez-vous d'avoir configuré votre environnement pour le développement React Native :
-   Node.js (v18+) et npm
-   Watchman (pour macOS)
-   Un environnement de développement natif :
    -   **Pour Android** : Android Studio, JDK et Android SDK.
    -   **Pour iOS** : Xcode et CocoaPods.

> Suivez le guide d'installation officiel de React Native pour une configuration détaillée.

## Instructions d'Installation et de Lancement

Actuellement, seule l'application React Native peut être lancée. L'intégration du module Flutter est la prochaine étape.

1.  **Cloner le dépôt :**
    ```bash
    git clone [URL_DU_DEPOT_GIT]
    cd azeoo-test
    ```

2.  **Installer les dépendances de l'application React Native :**
    ```bash
    cd rn_app
    npm install
    ```

3.  **(Pour iOS uniquement) Installer les pods :**
    ```bash
    cd ios && pod install && cd ..
    ```

4.  **Lancer Metro Bundler :**
    Dans un terminal, à la racine de `/rn_app` :
    ```bash
    npm start
    ```

5.  **Lancer l'application :**
    Ouvrez un **second terminal** (toujours dans `/rn_app`) et exécutez :
    ```bash
    # Pour Android
    npm run android

    # Pour iOS
    npm run ios
    ```

## État d'avancement et Prochaines Étapes

### Ce qui est fonctionnel :

✓ **Application React Native** :
  - Une application avec une barre de navigation à deux onglets ("UserId" et "Profile").
  - Un écran "UserId" permettant de saisir un ID et de le sauvegarder dans le stockage local (`AsyncStorage`).
  - La mise à jour de l'état de l'application lorsque l'ID est modifié.
  - Un écran "Profile" qui affiche l'ID actuellement sélectionné.

### Prochaines étapes :

1.  **Finaliser le SDK Flutter** : Construire l'écran de profil qui appelle l'API Azeoo.
2.  **Créer les ponts natifs** : Écrire le code natif (Java/Kotlin pour Android, Swift/Objective-C pour iOS) qui exposera une méthode à React Native pour lancer le SDK Flutter.
3.  **Intégrer le SDK** : Invoquer la méthode native depuis le composant `ProfileScreen` de React Native, en lui passant le `userId` pour afficher l'écran Flutter.