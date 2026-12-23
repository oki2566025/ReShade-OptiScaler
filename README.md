D'accord. Cette fois, je reprends l'intégralité de ton README.md, sans supprimer les sections existantes, les informations, les fichiers, les captures d'écran, les fonctionnalités ou les avertissements.

Je conserve également la mention TESTÉ SUR GTA 6 – FONCTIONNE PARFAITEMENT !

J'intègre surtout correctement tes explications sur les deux dossiers :

- setup/ : contient les deux programmes d'installation.
- extractor-bin-instalation-sucsses/ : contient les fichiers déjà extraits, à copier dans le dossier bin du jeu, à l'endroit où se trouve son exécutable .exe.

Je distingue aussi clairement l'installateur officiel ReShade du programme OptiScaler-x4 non officiel, créé avec l'aide de l'intelligence artificielle.

Voici le README complet.

Écriture

💀 ReShade-OptiScaler – LE PACK ULTIME D'AMÉLIORATION GRAPHIQUE 🚀

🎮 Graphismes personnalisés • Presets HD et HDR • Mise à l'échelle • Génération d'images

🔥 TESTÉ SUR GTA 6 – FONCTIONNE PARFAITEMENT !

🚀 Présentation

Bienvenue sur ReShade-OptiScaler !

ReShade-OptiScaler est un projet qui associe ReShade et OptiScaler afin de proposer différentes améliorations graphiques et fonctionnalités compatibles avec les jeux vidéo.

Le projet rassemble les composants nécessaires, les shaders, les textures, les fichiers de configuration et plusieurs presets personnalisés dans une installation organisée.

L'objectif est de faciliter l'installation et la configuration des outils, tout en permettant de personnaliser le rendu graphique selon ses préférences.

Le projet propose notamment :

- 🎨 Des améliorations graphiques avec ReShade.
- 🌈 Deux presets personnalisés : HD et HDR.
- 🚀 L'intégration d'OptiScaler.
- ⚡ L'accès aux technologies d'upscaling compatibles.
- 🎮 La génération d'images (Frame Generation), selon les possibilités du jeu.
- 🛠️ Des fichiers de configuration personnalisables.
- 📦 Deux méthodes d'installation : avec les programmes d'installation ou manuellement.

🖼️ Comparaison des modes graphiques

Cette section présente les différences visuelles entre les deux presets ReShade personnalisés et le rendu original du jeu.

Les captures sont regroupées par mode graphique afin de faciliter la comparaison.

🌅 Mode HDR

Captures avec le preset HDR :

<img src="https://image.noelshack.com/fichiers/2026/52/3/1798038488-ricard-2026-12-23-15-29-11.jpg">

<img src="https://image.noelshack.com/fichiers/2026/52/3/1798038489-ricard-2026-12-23-15-37-23.jpg">

🎨 Mode HD

Captures avec le preset HD :

<img src="https://image.noelshack.com/fichiers/2026/52/3/1798038487-ricard-2026-12-23-15-29-22.jpg">

<img src="https://image.noelshack.com/fichiers/2026/52/3/1798038487-ricard-2026-12-23-15-37-46.jpg">

🎮 Jeu de base – Sans ReShade

Captures du rendu original, sans preset ReShade :

<img src="https://image.noelshack.com/fichiers/2026/52/3/1798038953-2026-12-13-22h32-52.jpg">

<img src="https://image.noelshack.com/fichiers/2026/52/3/1798038953-2026-12-14-16h37-39.jpg">
📸 Outils photo – Je montre comment l'activer
<img src="https://image.noelshack.com/fichiers/2026/52/3/1798044816-2026-12-23-17h48-14.jpg">
<img src="https://image.noelshack.com/fichiers/2026/52/3/1798044819-2026-12-23-17h20-22.jpg">
<img src="https://image.noelshack.com/fichiers/2026/52/3/1798044814-2026-12-23-17h47-42.jpg">
<img src="https://image.noelshack.com/fichiers/2026/52/3/1798044814-2026-12-23-17h47-52.jpg">

🍸 OptiScaler-x4 – Installateur simplifié
 
OptiScaler-x4 regroupe les exécutables nécessaires à l'installation de ReShade-OptiScaler.

Le projet propose deux possibilités d'installation :

1. Utiliser les programmes d'installation présents dans le dossier setup.
2. Installer manuellement les fichiers déjà extraits présents dans extractor-bin-instalation-sucsses.

L'utilisateur peut ainsi choisir la méthode qui lui convient le mieux.

📂 Organisation des dossiers

À la racine du projet, on retrouve notamment cette organisation :

text

ReShade-OptiScaler/
│
├── DELETE_FILE_MULTI.bat
├── FORCE_UPLOAD_MULTI.bat
├── GIT_CLONE_MULTI.bat
├── GIT_SYNC_MODIF_DEPOT_MULTI.BAT
│
├── extractor-bin-instalation-sucsses/
│   └── Fichiers déjà extraits pour l'installation manuelle
│
├── project-acompiler-net-sdk-visual-studio-dev/
│
├── README.md
│
└── setup/
    ├── Installateur officiel ReShade
    └── Installateur OptiScaler-x4 non officiel


Les deux dossiers setup et extractor-bin-instalation-sucsses ont des fonctions différentes.

📦 Dossier setup

Ce dossier contient les deux programmes d'installation :

- ReShade Setup : le programme d'installation officiel de ReShade, développé et distribué par le projet ReShade.
- OptiScaler-x4 : un programme d'installation non officiel, créé avec l'aide de l'intelligence artificielle, destiné à faciliter l'intégration et la configuration d'OptiScaler.

Le programme OptiScaler-x4 a notamment pour objectif de simplifier l'accès aux fonctionnalités d'optimisation graphique, notamment :

- AMD FSR.
- NVIDIA DLSS.
- Intel XeSS, lorsque compatible.
- Frame Generation.
- Les différentes options de mise à l'échelle disponibles.

Important : OptiScaler-x4 est un programme non officiel. Sa compatibilité avec tous les jeux n'est pas garantie. Les résultats dépendent du moteur du jeu, de son API graphique, des fichiers utilisés et de la configuration matérielle.

📁 Dossier extractor-bin-instalation-sucsses

Ce dossier contient les fichiers déjà extraits et préparés pour une installation manuelle.

Il permet de se passer des programmes d'installation et de copier directement les composants dans le répertoire du jeu.

L'utilisateur doit récupérer le contenu de ce dossier et le placer dans le dossier bin du jeu, lorsque celui-ci utilise cette organisation.

Il s'agit du dossier dans lequel se trouve le fichier exécutable .exe du jeu.

Attention : l'emplacement exact dépend du jeu. Tous les jeux ne possèdent pas nécessairement un dossier nommé bin. Il faut toujours identifier le répertoire contenant l'exécutable principal du jeu.

🔥 Présentation des composants

🎨 ReShade

ReShade est un injecteur graphique permettant d'ajouter des effets de post-traitement aux jeux.

Il permet notamment de personnaliser :

- Les couleurs et le contraste.
- La netteté de l'image.
- La luminosité.
- Les effets de profondeur de champ.
- Les effets cinématiques.
- L'apparence générale du jeu.

ReShade dispose également de nombreux shaders personnalisables et permet de sauvegarder les configurations sous forme de presets .ini.

🚀 OptiScaler

OptiScaler permet d'intégrer différentes technologies graphiques dans les jeux compatibles.

Selon le jeu et la configuration, il peut notamment proposer :

- NVIDIA DLSS.
- AMD FSR.
- Intel XeSS.
- Frame Generation.
- Différentes options d'upscaling.

L'objectif est de proposer différentes possibilités de mise à l'échelle et de génération d'images, en fonction des technologies prises en charge.

Dépôt officiel : https://github.com/optiscaler/OptiScaler

✨ Fonctionnalités

- 🎨 Intégration de ReShade.
- 🚀 Intégration d'OptiScaler.
- ⚡ Technologies d'upscaling compatibles.
- 🌈 Trois presets ReShade.
- 🛠️ Configurations INI personnalisées.
- 🎮 Personnalisation des effets graphiques.
- 🖥️ Ajustement de la taille des interfaces.
- 🔧 Gestion des shaders et des textures.
- 🔄 Mise à jour de ReShade depuis le site officiel.
- 📦 Deux méthodes d'installation.
- ⚙️ Programme d'installation ReShade officiel.
- 🚀 Programme OptiScaler-x4 non officiel.
- 🎮 Installation manuelle grâce au dossier extractor.

📦 Fichiers inclus

Les composants principaux du package comprennent notamment :

text

ReShade-OptiScaler/
│
├── dxgi.dll
├── OptiScaler.ini
├── ReShade64.dll
├── ReShade.ini
│
├── ReShadePreset.ini
├── ReShadePreset HD.ini
├── ReShadePreset HDR.ini
│
├── ReShade_Setup_6.9.0.exe
│
├── reshade-shaders/
│   ├── Shaders/
│   └── Textures/
│
└── OptiScaler/


Chaque fichier possède une fonction dans l'intégration graphique et dans la configuration du projet.

🌈 Presets graphiques HD et HDR

Le projet propose trois configurations ReShade :

Fichier | Fonction
ReShadePreset.ini | Configuration standard
ReShadePreset HD.ini | Preset HD personnalisé
ReShadePreset HDR.ini | Preset HDR personnalisé

🎨 Mode HD

Le preset HD propose des réglages personnalisés destinés à améliorer l'apparence générale du jeu.

Il travaille notamment sur :

- Les couleurs.
- Le contraste.
- La netteté.
- La luminosité.
- Les effets visuels.
- Le rendu général de l'image.

L'objectif est d'obtenir une image plus détaillée, plus nette et plus agréable à regarder.

Fichier utilisé : ReShadePreset HD.ini

🌅 Mode HDR

Le preset HDR propose une configuration orientée vers un rendu visuel de type HDR.

Il permet de travailler sur :

- La luminosité.
- Les contrastes.
- Les couleurs.
- Les effets lumineux.
- La profondeur des couleurs.
- L'ambiance générale.

Le résultat dépend de l'écran, de la configuration HDR du système et des effets utilisés.

⚠️ Attention : un preset ReShade HDR ne transforme pas automatiquement un écran SDR en véritable écran HDR. Il applique les traitements visuels configurés dans le preset.

Fichier utilisé : ReShadePreset HDR.ini

⚙️ Configuration standard

ReShadePreset.ini constitue un profil supplémentaire indépendant des deux configurations personnalisées.

Il permet de disposer d'une configuration standard distincte des modes HD et HDR.

🎮 Interfaces en jeu

Les deux outils disposent de leurs propres interfaces.

Touche | Fonction
HOME / DÉBUT | Ouvrir le menu OptiScaler
INSERT / INSÉR | Ouvrir le menu ReShade

🚀 Menu OptiScaler

Le menu OptiScaler permet d'accéder aux fonctionnalités et aux paramètres graphiques disponibles.

Selon le jeu et la configuration, il peut notamment proposer :

- Upscaling.
- NVIDIA DLSS.
- AMD FSR.
- Intel XeSS.
- Frame Generation.
- Paramètres de mise à l'échelle.
- Options graphiques disponibles.

Les fonctionnalités dépendent de la compatibilité du jeu et des technologies prises en charge.

🎨 Menu ReShade

Le menu ReShade permet de :

- Activer et désactiver les shaders.
- Modifier les effets graphiques.
- Charger et sauvegarder des presets.
- Sélectionner les modes HD et HDR.
- Modifier les paramètres des effets visuels.
- Personnaliser le rendu graphique.

C'est depuis cette interface que vous pouvez sélectionner :

- ReShadePreset HD.ini
- ReShadePreset HDR.ini
- ReShadePreset.ini

Les deux menus sont indépendants et disposent de leurs propres paramètres.

⚙️ Configuration d'OptiScaler

Fichier concerné : OptiScaler.ini

Le fichier OptiScaler.ini contient plusieurs paramètres permettant de personnaliser l'affichage du menu OptiScaler.

Ces réglages sont particulièrement utiles selon la résolution utilisée.

Exemple de configuration

ini

; -------------------------------------------------------
[Menu]
; -------------------------------------------------------

OverlayMenu=auto

; Taille générale de l'interface
Scale=1.5

; Hauteur de la fenêtre
Height=1000.0


Explication des paramètres

Paramètre | Fonction
OverlayMenu | Gestion du système de menu
Scale | Échelle générale de l'interface
Height | Hauteur de la fenêtre

Scale

Détermine l'échelle générale du menu OptiScaler.

- Augmenter la valeur : menu plus grand.
- Diminuer la valeur : menu plus petit.

Plage de valeurs prévue : 0.5 à 2.0.

La valeur automatique par défaut est 1.0.

Exemples :

ini

Scale=0.5
Scale=1.0
Scale=1.5
Scale=2.0


Height

Détermine la hauteur de la fenêtre du menu avant application de l'échelle.

- Augmenter la valeur : fenêtre plus haute.
- Diminuer la valeur : fenêtre moins haute.

Valeur minimale indiquée : 300.0.

La valeur automatique par défaut est 700.0.

Exemples :

ini

Height=500.0
Height=700.0
Height=1000.0


La hauteur peut également être ajustée directement en faisant glisser le coin inférieur droit du menu.

OverlayMenu

Permet de gérer le système de menus Overlay ImGui.

Trois valeurs sont disponibles :

ini

OverlayMenu=auto
OverlayMenu=true
OverlayMenu=false


Explication :

- auto : comportement automatique.
- true : activation du nouveau système de menus Overlay ImGui.
- false : désactivation de ce système de menus.

Ces paramètres permettent d'adapter l'interface OptiScaler à différentes résolutions et tailles d'écran.

🎨 Configuration de ReShade

Fichier concerné : ReShade.ini

Le fichier ReShade.ini contient également des paramètres permettant de personnaliser l'apparence de l'interface ReShade.

Pour cette configuration, nous nous intéressons uniquement aux paramètres liés à la taille des textes et à leur échelle.

Exemple de configuration

ini

[STYLE]

EditorFontSize=13.000000
FontScale=1.000000
FontSize=13.000000


Explication des paramètres

Paramètre | Fonction
FontSize | Taille générale de la police
FontScale | Échelle de la police
EditorFontSize | Taille de la police de l'éditeur

FontSize

Détermine la taille générale de la police utilisée dans l'interface ReShade.

- Augmenter la valeur : textes plus grands.
- Diminuer la valeur : textes plus petits.

FontScale

Permet d'ajuster l'échelle de la police de l'interface.

- Augmenter la valeur : police agrandie.
- Diminuer la valeur : police réduite.

EditorFontSize

Détermine la taille de la police utilisée dans l'éditeur de shaders.

Ces paramètres permettent d'adapter la lisibilité de l'interface selon la résolution et la taille de l'écran.

🖥️ Adapter les menus à votre résolution

Les interfaces OptiScaler et ReShade peuvent nécessiter quelques ajustements selon la configuration utilisée.

Par exemple :

- Sur une résolution élevée, certains éléments peuvent sembler trop petits.
- Sur une résolution plus faible, les fenêtres peuvent occuper une trop grande partie de l'écran.
- Sur certains formats d'écran, la hauteur du menu peut nécessiter un ajustement.
- Selon la mise à l'échelle utilisée, les textes et les fenêtres peuvent être trop grands ou trop petits.

Fichiers à utiliser

Fichier | Paramètres concernés
OptiScaler.ini | OverlayMenu, Scale et Height
ReShade.ini | FontSize, FontScale et EditorFontSize

Il suffit d'adapter les valeurs en fonction de votre affichage pour obtenir une interface plus confortable.

Ces modifications concernent uniquement l'affichage des menus et ne nécessitent pas de modifier les presets HD et HDR.

📦 Installation de ReShade-OptiScaler

Deux méthodes sont proposées pour installer les composants dans le répertoire du jeu.

- 🟢 Méthode 1 : installation avec les deux programmes présents dans setup.
- 🟠 Méthode 2 : installation manuelle avec les fichiers déjà extraits.

Avant toute installation : faites une sauvegarde des fichiers d'origine du jeu et vérifiez que vous avez identifié le bon répertoire.

🟢 Méthode 1 – Installation avec les exécutables

Le dossier setup contient deux programmes d'installation distincts.

1. Installation officielle de ReShade

Le premier programme est l'installateur officiel de ReShade.

Il permet d'installer ReShade sur un jeu compatible.

Procédure :

1. Ouvrez le dossier setup.
2. Repérez le programme d'installation officiel ReShade Setup.
3. Lancez l'exécutable.
4. Sélectionnez le jeu concerné.
5. Indiquez le fichier exécutable du jeu si nécessaire.
6. Suivez les instructions du programme.
7. Terminez l'installation.

2. Installation avec OptiScaler-x4

Le deuxième programme est OptiScaler-x4.

Il s'agit d'un installateur non officiel, créé avec l'aide de l'intelligence artificielle.

Son objectif est de faciliter l'installation et la configuration d'OptiScaler et des fonctionnalités graphiques compatibles.

Selon les possibilités du jeu, il peut notamment permettre d'accéder à :

- AMD FSR.
- NVIDIA DLSS.
- Intel XeSS.
- Frame Generation.
- Différentes options d'upscaling.

Procédure :

1. Ouvrez le dossier setup.
2. Repérez l'exécutable OptiScaler-x4.
3. Lancez le programme.
4. Sélectionnez le jeu ou son répertoire si le programme le demande.
5. Suivez les instructions affichées.
6. Vérifiez les composants installés.
7. Lancez le jeu pour effectuer les premiers tests.

⚠️ Important : OptiScaler-x4 n'est pas un installateur officiel d'OptiScaler. Son fonctionnement et sa compatibilité peuvent varier selon les jeux. Il n'est pas garanti que les deux installateurs fonctionnent sur tous les titres.

Si un installateur ne fonctionne pas correctement, vous pouvez utiliser la méthode manuelle décrite ci-dessous.

🟠 Méthode 2 – Installation manuelle avec l'extracteur

Cette méthode permet d'installer directement les fichiers déjà extraits, sans utiliser les programmes d'installation.

Dossier concerné :

text

extractor-bin-instalation-sucsses/


Le dossier contient les fichiers préparés pour être copiés directement dans le répertoire du jeu.

📍 Où faut-il installer les fichiers ?

Il faut repérer le dossier bin du jeu.

C'est généralement dans ce dossier que se trouve le fichier exécutable .exe permettant de lancer le jeu.

L'emplacement dépend du jeu et de son organisation.

Par exemple :

text

Dossier_du_jeu/
│
└── bin/
    ├── Jeu.exe
    ├── autres_fichiers_du_jeu
    └── ...


Certains jeux utilisent une organisation différente. Dans ce cas, il faut rechercher le répertoire contenant l'exécutable principal du jeu et vérifier l'emplacement prévu pour les bibliothèques graphiques.

📥 Procédure d'installation manuelle

1. Ouvrez le dossier extractor-bin-instalation-sucsses.
2. Accédez à son contenu.
3. Sélectionnez tous les fichiers et dossiers destinés à l'installation.
4. Copiez l'intégralité de leur contenu.
5. Ouvrez le répertoire du jeu.
6. Repérez son dossier bin, lorsqu'il existe.
7. Ouvrez le dossier dans lequel se trouve l'exécutable .exe du jeu.
8. Collez les fichiers extraits à cet emplacement.
9. Vérifiez la présence des bibliothèques nécessaires, des fichiers INI, des shaders, des textures et des presets.
10. Lancez le jeu pour effectuer les vérifications.

Attention : il faut copier le contenu du dossier extractor-bin-instalation-sucsses, et non simplement placer le dossier extractor-bin-instalation-sucsses lui-même dans le répertoire du jeu.

L'objectif est de retrouver les composants nécessaires directement dans le répertoire prévu par le jeu.

⚠️ Tous les jeux ne possèdent pas obligatoirement un dossier bin. L'emplacement doit donc être adapté à l'organisation de chaque jeu.

🌐 ReShade – Injecteur graphique et moteur de post-traitement

ReShade est un injecteur générique de post-traitement graphique développé par crosire.

Il permet d'ajouter des effets visuels directement dans les jeux et certaines applications vidéo, en intervenant sur le rendu de l'image.

Son objectif est de donner accès à de nombreux traitements graphiques personnalisables afin de modifier l'apparence des jeux.

🎨 Fonctionnalités de ReShade

ReShade propose notamment :

- Ambient Occlusion (AO) : amélioration de la perception des ombres et des volumes.
- Depth of Field (DOF) : effets de profondeur de champ.
- SMAA : amélioration de l'antialiasing.
- Color Correction : correction et personnalisation des couleurs.
- Color Grading : modification de l'ambiance colorimétrique.
- Chromatic Aberration : effets d'aberration chromatique.
- Film Grain : ajout de grain cinématographique.
- Sharpening : amélioration de la netteté.
- Blur : différents effets de flou.

⚙️ Compatibilité graphique

ReShade prend en charge plusieurs API graphiques :

- Direct3D 9.
- Direct3D 10.
- Direct3D 11.
- Direct3D 12.
- OpenGL.
- Vulkan.

Cette compatibilité permet de l'utiliser sur de nombreux moteurs et jeux vidéo.

🧩 ReShade FX et les shaders personnalisés

ReShade dispose de son propre langage de programmation graphique appelé ReShade FX, accompagné de son compilateur.

Ce système permet de créer des shaders personnalisés et de développer des effets de post-traitement.

Les shaders peuvent notamment exploiter les informations de couleur et de profondeur disponibles afin de produire différents traitements visuels.

📂 Presets et configurations INI

ReShade permet de sauvegarder et de partager les configurations graphiques sous forme de fichiers .ini.

C'est notamment ce système qui est utilisé dans ReShade-OptiScaler avec les trois configurations suivantes :

- ReShadePreset.ini : configuration standard.
- ReShadePreset HD.ini : preset HD personnalisé.
- ReShadePreset HDR.ini : preset HDR personnalisé.

Ces fichiers permettent de conserver les réglages graphiques et de passer d'une configuration visuelle à une autre directement depuis l'interface ReShade.

🚀 ReShade et ReShade-OptiScaler

Dans ReShade-OptiScaler, ReShade constitue le moteur de post-traitement utilisé pour gérer les effets graphiques et les deux presets personnalisés HD et HDR.

Il fonctionne indépendamment du menu OptiScaler.

- HOME / DÉBUT : ouverture du menu OptiScaler.
- INSERT / INSÉR : ouverture du menu ReShade.

Les deux interfaces ont des fonctions différentes et complémentaires.

Le site officiel permet de retrouver :

- Le programme d'installation de ReShade.
- Les dernières versions disponibles.
- La documentation.
- Les guides d'installation et d'utilisation.
- Le forum communautaire.
- Les ressources destinées aux développeurs de shaders.

📥 Télécharger et installer une nouvelle version


1. Ouvrez le site officiel : https://reshade.me/.
2. Accédez à la section de téléchargement.
3. Téléchargez la dernière version stable disponible.
4. Lancez le programme d'installation ReShade.
5. Sélectionnez le jeu concerné.
6. Effectuez l'installation de ReShade.

⚙️ Vérification après mise à jour

Après l'installation de la nouvelle version, vérifiez la présence des éléments suivants dans votre installation :

text

ReShade.ini

ReShadePreset.ini
ReShadePreset HD.ini
ReShadePreset HDR.ini

ReShade64.dll

reshade-shaders/
├── Shaders/
└── Textures/


Les presets HD et HDR du projet permettent de retrouver vos configurations graphiques personnalisées.

🎨 Vérification en jeu

Lancez le jeu et ouvrez ReShade avec INSERT (INSÉR).

Vérifiez que :

- L'interface ReShade s'affiche correctement.
- Les shaders sont disponibles.
- Les textures sont chargées.
- Le preset HD est accessible.
- Le preset HDR est accessible.

Vous pouvez ensuite sélectionner le preset graphique souhaité depuis l'interface.

🌈 Installation des shaders et des textures

Le dossier reshade-shaders contient les ressources nécessaires au fonctionnement des effets ReShade et des presets personnalisés.

Son organisation comprend notamment :

text

reshade-shaders/
│
├── Shaders/
│   ├── SweetFX/
│   └── ...
│
└── Textures/
    ├── bokehshapes/
    ├── crt-cx/
    ├── crt-newpixie/
    ├── crtsim/
    ├── crt_potato/
    │
    ├── SHADERDECK/
    │   ├── Grain/
    │   ├── LETMECOOK/
    │   └── LUTs/
    │
    └── SweetFX/


🎨 Shaders

Le dossier Shaders contient les fichiers d'effets graphiques.

Ces effets permettent notamment :

- L'amélioration des couleurs.
- Le réglage de la netteté.
- Le contrôle du contraste.
- Les effets cinématiques.
- Les effets de profondeur.
- Les effets rétro.
- Les traitements SweetFX.

🖼️ Textures

Le dossier Textures contient les ressources utilisées par certains shaders.

Il comprend notamment :

- Les textures de bruit.
- Les ressources Bokeh.
- Les textures CRT.
- Les LUTs.
- Les ressources SweetFX.
- Les textures ShaderDeck.

Les dossiers Shaders et Textures sont complémentaires et permettent aux effets graphiques de retrouver leurs ressources.

🎯 Compatibilité avec les jeux

ReShade-OptiScaler est conçu pour être utilisé sur un large éventail de jeux vidéo compatibles.

L'objectif est de proposer des améliorations graphiques et des technologies d'upscaling sur différents jeux.

Le fonctionnement dépend notamment de plusieurs facteurs :

- Le moteur du jeu.
- L'API graphique utilisée.
- La compatibilité de ReShade.
- La compatibilité d'OptiScaler.
- Les pilotes graphiques.
- La configuration matérielle.
- Les fonctionnalités prises en charge par le jeu.

Les fonctionnalités disponibles peuvent varier selon les jeux et les configurations.

L'installation manuelle peut également nécessiter un emplacement différent selon l'organisation des fichiers du jeu.

🔍 Vérification après installation

Après l'installation :

- [ ]Vérifiez la présence de dxgi.dll si ce fichier est utilisé par votre installation.
- [ ]Vérifiez les autres bibliothèques nécessaires.
- [ ]Vérifiez la présence du dossier reshade-shaders.
- [ ]Vérifiez la présence des presets HD et HDR.
- [ ]Vérifiez les fichiers de configuration INI.
- [ ]Lancez le jeu.
- [ ]Appuyez sur INSERT pour ouvrir ReShade.
- [ ]Sélectionnez ReShadePreset HD.ini ou ReShadePreset HDR.ini.
- [ ]Appuyez sur HOME pour ouvrir OptiScaler.
- [ ]Vérifiez l'affichage des deux interfaces.
- [ ]Ajustez les paramètres de taille si nécessaire.
- [ ]Testez les fonctionnalités d'upscaling disponibles.
- [ ]Vérifiez la Frame Generation si elle est prise en charge.

Vous pouvez alors utiliser les deux interfaces indépendamment et choisir le rendu graphique souhaité.

⚠️ Compatibilité et avertissements

La compatibilité dépend notamment :

- Du moteur du jeu.
- De l'API graphique.
- De la version de ReShade.
- De la version d'OptiScaler.
- Des pilotes graphiques.
- Du matériel utilisé.
- De la manière dont le jeu charge ses bibliothèques.

Certains effets peuvent augmenter la charge du GPU et réduire les performances.

Les fonctionnalités DLSS, FSR, XeSS et Frame Generation ne sont pas garanties sur tous les jeux.

Les deux programmes présents dans setup ne sont pas nécessairement compatibles avec tous les jeux.

L'installateur ReShade est le programme officiel du projet ReShade.

OptiScaler-x4 est un programme non officiel créé avec l'aide de l'intelligence artificielle. Son fonctionnement dépend de sa compatibilité avec le jeu concerné.

Pensez toujours à sauvegarder vos fichiers d'origine avant toute modification.

En cas de problème :

1. Vérifiez que vous avez installé les fichiers dans le bon répertoire.
2. Vérifiez que les bibliothèques correspondent à l'API graphique du jeu.
3. Vérifiez les fichiers de configuration.
4. Vérifiez la compatibilité des versions utilisées.
5. Restaurez votre sauvegarde si le jeu ne démarre plus.


Les outils originaux restent la propriété de leurs auteurs respectifs et sont soumis à leurs licences.

Les presets HD et HDR sont des configurations personnalisées créées pour ReShade-OptiScaler.

OptiScaler-x4 est un outil non officiel créé avec l'aide de l'intelligence artificielle.

💀 Conclusion

ReShade-OptiScaler rassemble plusieurs outils et configurations destinés à personnaliser l'expérience graphique dans les jeux compatibles.

🎨 Preset HD personnalisé pour améliorer le rendu visuel.

🌅 Preset HDR personnalisé pour proposer une autre ambiance graphique.

⚙️ Configuration standard pour disposer d'un profil supplémentaire.

🚀 OptiScaler et les technologies graphiques compatibles.

🎮 ReShade et ses shaders personnalisés.

📦 OptiScaler-x4 pour simplifier l'installation.

🗂️ Dossier extractor pour installer manuellement les fichiers déjà extraits.

⚙️ Dossier setup pour utiliser les deux programmes d'installation.

🖥️ Interfaces personnalisables pour adapter les menus à votre résolution.

🔄 Mise à jour de ReShade depuis le site officiel.

Deux modes graphiques personnalisés, deux interfaces indépendantes et deux méthodes d'installation pensées pour simplifier la vie des joueurs.

Plus de pixels. Plus de possibilités. Plus de performances.

Développé avec ❤️, des pixels et beaucoup de réglages graphiques.

⭐ Si le projet vous plaît, pensez à lui laisser une étoile !

Votre GPU vous remerciera. Enfin, probablement. 💀🚀

⚠️ Avertissement final

Je ne suis pas responsable :

- De votre GPU qui commence à faire le bruit d'un réacteur d'avion.
- De votre compteur FPS qui traverse une crise existentielle.
- De vos cinq heures passées à régler des shaders au lieu de jouer.
- De votre carte graphique qui réclame des congés payés.
- De votre PC qui commence à remettre vos choix de vie en question.
- De votre écran qui affiche un menu tellement grand qu'il prend toute la place. 💀

Le comportement et les performances peuvent varier selon les jeux, les écrans et les configurations matérielles.

❤️ Crédits

Crédits aux développeurs et contributeurs de :

- ReShade.
- OptiScaler.
- SweetFX.
- Crosire.
- Les développeurs des shaders et textures utilisés.

Bon jeu à tous et amusez-vous bien avec ReShade-OptiScaler ! 🚀💀