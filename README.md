# Projet Voiturette Contrôlée par Wi-Fi (ESP32 & Flutter)

Ce projet combine l'électronique embarquée avec le développement mobile pour créer un robot contrôlable à distance via Wi-Fi.

## Description du Projet
Ce projet met en œuvre une petite voiture contrôlée par une application mobile développée en **Flutter**. Le cœur électronique de la voiture est un microcontrôleur **ESP32**.
L'ESP32 agit comme un point d'accès Wi-Fi (Access Point) auquel le smartphone se connecte. L'application mobile envoie ensuite des commandes HTTP au robot grâce à un joystick virtuel et différents boutons.

### Fonctionnalités principales :
- Déplacements omnidirectionnels (Avancer, reculer, tourner à gauche/droite) contrôlés par joystick.
- Contrôle des phares avant.
- Contrôle des phares arrière.
- Activation d'un klaxon (buzzer).

---

## Matériel Requis
- 1x Microcontrôleur **ESP32**
- 1x Driver de moteur Pont en H **L298N**
- Moteurs DC (pour les roues gauches et droites)
- 1x Buzzer (pour le klaxon)
- LEDs (pour les phares avant et arrière) avec résistances adaptées
- Batterie (ex: Li-ion 18650 ou pile 9V pour les moteurs et alimentation pour l'ESP32)

---

## Schéma de Câblage (Pinout ESP32)

Le code ESP32 (`robot.ino`) est configuré pour utiliser les broches suivantes :

**Contrôle des Moteurs (vers L298N) :**
- `IN1` : Pin **12** (Sens de rotation Moteur Droit)
- `IN2` : Pin **14** (Sens de rotation Moteur Droit)
- `ENA` : Pin **13** (Signal PWM - Vitesse Moteur Droit)
- `IN3` : Pin **27** (Sens de rotation Moteur Gauche)
- `IN4` : Pin **26** (Sens de rotation Moteur Gauche)
- `ENB` : Pin **25** (Signal PWM - Vitesse Moteur Gauche)

**Accessoires :**
- `Klaxon (Buzzer)` : Pin **32**
- `Phare Avant (LED)` : Pin **33**
- `Phare Arrière (LED)` : Pin **15**

---

## Architecture du Projet

Le projet est divisé en deux dossiers principaux :
- **`robot/`** : Contient le programme C++ pour l'ESP32 (`robot.ino`).
- **`joy_commander/`** : Contient le code source Flutter pour l'application mobile.

---

## Guide d'Installation et de Déploiement

### Étape 1 : Préparation du Robot (ESP32)
1. Ouvrez l'Arduino IDE.
2. Allez dans le gestionnaire de bibliothèques et installez **`ESPAsyncWebServer`** (et ses dépendances comme `AsyncTCP`).
3. Ouvrez le fichier `robot/robot.ino`.
4. Connectez votre ESP32 à l'ordinateur.
5. Sélectionnez le bon port COM et le type de carte (ex: "DOIT ESP32 DEVKIT V1").
6. Cliquez sur **Téléverser**. 

*Une fois allumé, l'ESP32 créera un réseau Wi-Fi nommé `ESP32_ROBOT` à l'adresse IP `192.168.4.1`.*

### Étape 2 : Préparation de l'Application Mobile (Flutter)
1. Assurez-vous d'avoir installé **[Flutter](https://flutter.dev/docs/get-started/install)** sur votre machine.
2. Ouvrez un terminal et naviguez dans le dossier de l'application :
   ```bash
   cd joy_commander
   ```
3. Installez les dépendances du projet :
   ```bash
   flutter pub get
   ```
4. Connectez votre smartphone Android/iOS via USB (avec le mode développeur et le débogage USB activés).
5. Compilez et installez l'application sur votre téléphone :
   ```bash
   flutter run
   ```

---

## Guide d'Utilisation

1. **Allumage** : Mettez la voiturette sous tension. Attendez quelques secondes que l'ESP32 s'initialise.
2. **Connexion Wi-Fi** : Allez dans les paramètres Wi-Fi de votre téléphone et connectez-vous au réseau :
   - **Nom du réseau (SSID)** : `ESP32_ROBOT`
   - **Mot de passe** : *(Aucun mot de passe)*
3. **Lancement de l'App** : Ouvrez l'application **Joy Commander** sur votre smartphone.
4. **Pilotage** :
   - Utilisez le **joystick** au centre de l'écran pour diriger la voiture (la vitesse et la direction sont proportionnelles à l'inclinaison du joystick).
   - Appuyez sur les boutons de l'interface pour allumer les phares ou faire retentir le klaxon.