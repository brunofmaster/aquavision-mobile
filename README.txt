AQUAVISION MOBILE V1 — version smartphone autonome
=================================================
Cette application est distincte de la version Raspberry Pi et de Supervision Collect Sud.
Aucun serveur de calcul, aucune bibliothèque distante, aucune transmission d'images.
Le moteur JavaScript suit des textures par corrélation de petits blocs sur trois échelles,
avec contrôle aller-retour, filtre de mouvement et médiane des vitesses. Il ne s'agit pas
d'OpenCV.js : la bibliothèque n'a pas pu être intégrée dans l'environnement de création.
Le traitement est limité à 480 pixels sur le côté long, environ 15 images/s au maximum.

1. TEST RAPIDE SUR PC OU MAC
Décompresser le ZIP, ouvrir un terminal dans le dossier AquaVision_Smartphone_V1.
Windows : py -m http.server 8765 --bind 127.0.0.1
Mac/Linux : python3 -m http.server 8765 --bind 127.0.0.1
Ouvrir http://localhost:8765 dans Chrome, Edge ou Safari. Cliquer Simulation.
Le débit synthétique attendu est environ 76,5 m3/h (0,25 m/s, 0,10 m2, K=0,85).
Les écarts de quelques pourcents sont normaux à cause de la résolution et du suivi.
Pour arrêter le serveur : Ctrl+C. Le fichier index.html ouvert directement peut aussi
permettre la simulation selon le navigateur, mais n'est pas une installation PWA.

2. INSTALLATION SUR IPHONE / ANDROID
La caméra exige une origine HTTPS de confiance sur smartphone. Une IP locale en HTTP
ne suffit pas. Le ZIP n'est pas une application iOS signée et ne s'installe pas directement.
Solution simple : héberger les fichiers statiques sur un hébergement HTTPS (par exemple
GitHub Pages). Aucune image ni mesure n'est envoyée au serveur par l'application.
  a) Créer un dépôt GitHub public dédié (ne pas y déposer de vidéos ni de données terrain).
  b) Déposer le contenu du dossier, notamment index.html, style.css, app.js, vision.js,
     sw.js, manifest.webmanifest, README.txt et les deux icônes, à la racine du dépôt.
  c) Settings > Pages > Deploy from a branch > main / (root) > Save.
  d) Attendre que GitHub indique l'adresse HTTPS de la page et l'ouvrir sur Safari.
  e) Attendre l'indication « Hors ligne prêt », puis Partager > Sur l'écran d'accueil.
     Lancer l'icône AquaVision, autoriser la caméra. Tester en mode avion après le premier
     chargement. Le cache peut être supprimé par iOS : vérifier avant de partir.
Sur Android : ouvrir l'adresse HTTPS dans Chrome puis Ajouter à l'écran d'accueil.
Alternative privée : héberger ces mêmes fichiers sur un serveur HTTPS déjà approuvé
par le téléphone. Ne pas ouvrir de port ni publier de données professionnelles sans accord.

3. MESURE
Fixer le téléphone, éviter zoom, changement d'objectif, vibrations et reflets. La vidéo
peut être chargée depuis le téléphone : MP4/H.264 ou MOV selon le navigateur. Pour
calibrer une vidéo, mettre en pause au début. Les fichiers restent sur l'appareil.
Placer A (amont gauche), B (amont droite), C (aval droite), D (aval gauche) dans cet
ordre. Les repères doivent former un rectangle réel dans le plan de la surface de l'eau.
Entrer AB et AD en mètres. Appliquer, puis Démarrer. Recalibrer si le niveau ou la
position de la caméra change. En mode manuel, toucher un détail contrasté dans la zone.
En auto, les points immobiles sont ignorés ; les points mobiles cohérents sont verts.
Moins de 4 points mobiles cohérents = mesure absente, pas débit nul. Réduire le seuil
si le mouvement est lent, augmenter si des petits mouvements parasites dominent.
Les déplacements sont quantifiés en pixels entiers : les très faibles vitesses peuvent
être sous-estimées ou non détectées. La caméra doit rester parfaitement immobile.
Saisir la section réelle ou choisir la géométrie et la hauteur d'eau (m). Le trapèze
est symétrique ; z est le talus horizontal/vertical de chaque côté. Le coefficient K
est indicatif (0,85) et doit être étalonné. Q = V aval * K * S * 3600, débit signé.
Le débit d'une cible manuelle unique n'est qu'indicatif. Aucune mesure automatique
LiDAR, de niveau, de GPS, de correction des vibrations ou de caméra IP en V1.
Pour enregistrer, cliquer Enregistrer pendant la mesure, puis Exporter CSV. Le journal
est en mémoire de session seulement (maximum 20 000 lignes). Exporter avant fermeture.
Les données de simulation sont identifiées dans le CSV. Les vidéos ne sont pas exportées.

4. SECURITE ET VALIDATION
Prototype expérimental : aucune validation hydraulique, ni certification métrologique.
Ne pas utiliser pour facturation, alarmes ou décision de sécurité. Téléphone non ATEX :
utilisation uniquement hors zones classées, depuis un emplacement sûr, sans descente.
Comparer à une référence sur banc puis sur canal autorisé. Une mousse ou un reflet peut
se déplacer différemment de l'eau ; le suivi ne reconnaît pas sémantiquement la matière.
Tests automatisés : node test_vision.js (Node.js facultatif, non requis pour l'application).
