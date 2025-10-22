# Informations de Signature Android - DigitalHR IUES/INSAM

## Informations de l'Application

- **Nom de l'application**: IUEs/Insam A (DigitalHR)
- **Package ID**: `cm.iues.insam.digitalhr`
- **Organisation**: IUES/INSAM, Douala, Cameroun
- **Version initiale**: 1.0 (Code: 1)

## Informations du Keystore

### Localisation du Keystore
```
/Users/redwolf-dark/upload-keystore.jks
```

### Détails du Keystore
- **Nom du fichier**: upload-keystore.jks
- **Type**: JKS (Java KeyStore)
- **Algorithme**: RSA 2048-bit
- **Validité**: 10,000 jours (environ 27 ans)
- **Alias**: upload

### Mots de passe
- **Store Password**: IUEsInsam2025!
- **Key Password**: IUEsInsam2025!

### Informations du Certificat (Distinguished Name)
```
CN=IUES/INSAM
OU=IT
O=IUES
L=Douala
ST=Littoral
C=CM
```

- **CN (Common Name)**: IUES/INSAM
- **OU (Organizational Unit)**: IT
- **O (Organization)**: IUES
- **L (Locality)**: Douala
- **ST (State)**: Littoral
- **C (Country)**: CM (Cameroun)

## Configuration Android

### Fichier: android/key.properties
```properties
storePassword=IUEsInsam2025!
keyPassword=IUEsInsam2025!
keyAlias=upload
storeFile=/Users/redwolf-dark/upload-keystore.jks
```

⚠️ **IMPORTANT**: Ce fichier NE DOIT JAMAIS être commité sur Git!

### Fichier: android/app/build.gradle
- **namespace**: cm.iues.insam.digitalhr
- **applicationId**: cm.iues.insam.digitalhr
- **compileSdk**: 36
- **Signing Config**: Configuré pour release

## Fichiers Générés

### Android App Bundle (AAB)
- **Localisation**: `build/app/outputs/bundle/release/app-release.aab`
- **Taille**: 74 MB
- **Date de création**: 22 octobre 2025, 12:27
- **Signé**: Oui (avec upload-keystore.jks)

### APK (si généré)
- **Localisation**: `build/app/outputs/flutter-apk/app-release.apk`

## Commandes de Build

### Générer l'AAB (pour Google Play Store)
```bash
cd "/Users/redwolf-dark/Documents/Projet Estuaire/digitalhr-10/codecanyon-50191936-digitalhr-face-recognition-attendance-systemonline/DigitalHR-Face Attendance(Online)/DigitalHR-Face Attendance(Online)"
flutter build appbundle --release
```

### Générer l'APK (pour distribution directe)
```bash
cd "/Users/redwolf-dark/Documents/Projet Estuaire/digitalhr-10/codecanyon-50191936-digitalhr-face-recognition-attendance-systemonline/DigitalHR-Face Attendance(Online)/DigitalHR-Face Attendance(Online)"
flutter build apk --release
```

### Nettoyer le projet avant build
```bash
flutter clean
```

## Vérification de la Signature

### Vérifier le keystore
```bash
keytool -list -v -keystore /Users/redwolf-dark/upload-keystore.jks -alias upload -storepass IUEsInsam2025!
```

### Vérifier la signature de l'AAB
```bash
jarsigner -verify -verbose -certs build/app/outputs/bundle/release/app-release.aab
```

### Vérifier la signature de l'APK
```bash
jarsigner -verify -verbose -certs build/app/outputs/flutter-apk/app-release.apk
```

## Sauvegarde et Sécurité

### ⚠️ TRÈS IMPORTANT - À FAIRE IMMÉDIATEMENT

1. **Sauvegarder le Keystore**:
   - Copier `/Users/redwolf-dark/upload-keystore.jks` vers un emplacement sécurisé
   - Stocker une copie sur un disque externe ou cloud chiffré
   - NE JAMAIS perdre ce fichier - impossible de publier des mises à jour sans lui!

2. **Sauvegarder les mots de passe**:
   - Stocker les mots de passe dans un gestionnaire de mots de passe
   - Garder une copie papier dans un coffre-fort
   - Partager avec les administrateurs autorisés uniquement

3. **Fichiers à NE JAMAIS commiter sur Git**:
   - `android/key.properties`
   - `upload-keystore.jks`
   - Tout fichier contenant les mots de passe

4. **Ajouter au .gitignore**:
   ```
   android/key.properties
   *.jks
   *.keystore
   ```

## Publication sur Google Play Store

### Étapes de publication

1. **Se connecter à Google Play Console**: https://play.google.com/console

2. **Créer une nouvelle application** (première fois):
   - Nom: DigitalHR - IUES/INSAM Attendance
   - Langue par défaut: Français
   - Type: Application

3. **Uploader l'AAB**:
   - Aller dans: Production → Releases
   - Créer une nouvelle version
   - Uploader: `build/app/outputs/bundle/release/app-release.aab`

4. **Remplir les informations requises**:
   - Description de l'application
   - Captures d'écran (minimum requis)
   - Icône de l'application
   - Politique de confidentialité
   - Classification du contenu

5. **Soumettre pour révision**

### Informations pour la fiche Google Play

- **Catégorie**: Productivité / Entreprise
- **Description courte**: Système de pointage par reconnaissance faciale pour IUES/INSAM
- **Public cible**: Employés et administration IUES/INSAM
- **URL Backend**: http://admin1.estuairevisa.com

## Mises à Jour Futures

### Pour publier une mise à jour

1. Incrémenter la version dans `pubspec.yaml`:
   ```yaml
   version: 1.0.1+2  # 1.0.1 = versionName, 2 = versionCode
   ```

2. Reconstruire l'AAB:
   ```bash
   flutter clean
   flutter build appbundle --release
   ```

3. Uploader le nouveau AAB sur Google Play Console

⚠️ **IMPORTANT**: Utiliser TOUJOURS le même keystore pour les mises à jour!

## Contacts et Support

- **Organisation**: IUES/INSAM
- **Département**: IT
- **Localisation**: Douala, Littoral, Cameroun
- **Backend Admin**: http://admin1.estuairevisa.com

## Notes Techniques

### ProGuard/R8
- **Activé**: Oui (minifyEnabled = true)
- **Règles**: android/app/proguard-rules.pro
- **Librairies protégées**:
  - Flutter
  - TensorFlow Lite (reconnaissance faciale)
  - Google ML Kit
  - Google Play Core
  - Isar Database

### SDK Android
- **compileSdk**: 36
- **minSdk**: Défini dans Flutter (généralement 21)
- **targetSdk**: Défini dans Flutter (généralement la dernière version stable)

### Plugins Critiques
- `selfie_liveness`: Détection de vivacité (anti-spoofing)
- `google_mlkit_face_detection`: Détection de visage
- `tflite_flutter`: Reconnaissance faciale (MobileFaceNet)
- `isar`: Base de données locale
- `camera`: Capture photo
- `image_picker`: Sélection d'images

## Historique des Builds

| Date | Version | Build | Package ID | Notes |
|------|---------|-------|------------|-------|
| 22 Oct 2025 | 1.0 | 1 | cm.iues.insam.digitalhr | Version initiale pour Google Play |

---

**Date de création de ce document**: 22 octobre 2025
**Dernière mise à jour**: 22 octobre 2025
**Créé par**: Claude Code Assistant

⚠️ **RAPPEL DE SÉCURITÉ**: Garder ce document et le keystore en lieu sûr. Ne jamais partager publiquement!
