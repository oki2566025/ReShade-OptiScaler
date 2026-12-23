using System;
using System.IO;
using System.Globalization;
using System.Collections.Generic;

namespace ProfilRadeon {
// Only the setup UI is translated. Log markers, configuration fields, paths and
// the install/restore engine retain their original format.
internal sealed class Language {
    readonly string file;
    public bool English {get;private set;}
    public Language(string settingsFolder) {
        file=Path.Combine(settingsFolder,"language.txt");
        English=CultureInfo.CurrentUICulture.TwoLetterISOLanguageName!="fr";
        try {
            Util.Safe(file);
            if(!File.Exists(file) || new FileInfo(file).Length>12)return;
            string code=File.ReadAllText(file).Trim().ToLowerInvariant();
            if(code.StartsWith("fr",StringComparison.Ordinal))English=false;
            else if(code.StartsWith("en",StringComparison.Ordinal))English=true;
        }catch(IOException){}catch(UnauthorizedAccessException){}
    }
    public bool Choose(bool english) {
        English=english;
        try{
            Util.Safe(file);
            Directory.CreateDirectory(Path.GetDirectoryName(file));
            File.WriteAllText(file,english?"en":"fr",Util.Utf);
            return true;
        }catch(IOException){return false;}catch(UnauthorizedAccessException){return false;}
    }
    static readonly Dictionary<string,string> translations=new Dictionary<string,string>(StringComparer.Ordinal) {
        {"Vodka RDNA   •   Installation du profil XeFG ×4","Vodka RDNA   •   XeFG ×4 setup"},
        {"Profil expérimental","Experimental profile"},
        {"DOSSIER DE VODKA RDNA","VODKA RDNA FOLDER"},
        {"Parcourir…","Browse…"},
        {"Choisir le dossier du jeu (vodka.exe) ou le fichier launcher-config.json.","Choose the game folder (vodka.exe) or the launcher-config.json file."},
        {"Choisir le dossier du jeu (celui qui contient vodka.exe).","Choose the game folder (the one containing vodka.exe)."},
        {"Choisir le fichier launcher-config.json du lanceur RDNA.","Choose the RDNA launcher’s launcher-config.json file."},
        {"Choisir le dossier du jeu…","Choose game folder…"},
        {"Choisir launcher-config.json…","Choose launcher-config.json…"},
        {"Choisir vodka.exe…","Choose vodka.exe…"},
        {"Choisissez le dossier Vodka (celui qui contient vodka.exe).","Select the Vodka folder (the one containing vodka.exe)."},
        {"Choisir vodka.exe","Choose vodka.exe"},
        {"Choisir le dossier Vodka (vodka.exe) ou launcher-config.json","Select the Vodka folder (vodka.exe) or launcher-config.json"},
        {"Vodka / Config|vodka.exe;vodka-launcher.exe;launcher-config.json|vodka.exe|vodka.exe|launcher-config.json|launcher-config.json|Tous les fichiers (*.*)|*.*","Vodka / Config|vodka.exe;vodka-launcher.exe;launcher-config.json|vodka.exe|vodka.exe|launcher-config.json|launcher-config.json|All files (*.*)|*.*"},
        {"Vodka (vodka.exe)|vodka.exe|Exécutables (*.exe)|*.exe|Tous les fichiers (*.*)|*.*","Vodka (vodka.exe)|vodka.exe|Executables (*.exe)|*.exe|All files (*.*)|*.*"},
        {"Configuration Vodka (launcher-config.json)|launcher-config.json|JSON (*.json)|*.json|Tous les fichiers (*.*)|*.*","Vodka configuration (launcher-config.json)|launcher-config.json|JSON (*.json)|*.json|All files (*.*)|*.*"},
        {"IMAGE","UPSCALING"},
        {"ENTRÉE VODKA","VODKA INPUT"},
        {"SORTIE OPTISCALER","OPTISCALER OUTPUT"},
        {"FSR Ultra qualité","FSR Ultra Quality"},
        {"XeFG ×4 fixe","Fixed XeFG ×4"},
        {"Garder la génération d’images active à grande vitesse","Keep frame generation active at high speed"},
        {"Coché = LARP_FG_PAUSE_SPEED à 0. Décoché = réglage actuel conservé.","Checked sets LARP_FG_PAUSE_SPEED to 0. Unchecked keeps the current value."},
        {"Si des traînées réapparaissent, restaurez le profil puis décochez cette option.","If ghosting returns, restore the previous profile and reinstall with this option off."},
        {"OptiScaler 10 préversion 1   +   MFG Unlocker 1.7.3","OptiScaler 10 preview 1   +   MFG Unlocker 1.7.3"},
        {"GitHub  ·  78 Mo  ·  Contrôle SHA-256  ·  Copie de secours avant modification","GitHub  ·  78 MB  ·  SHA-256 verification  ·  Backup before installation"},
        {"Installer le ×4","Install ×4"},
        {"Vérifier","Verify"},
        {"Vérifier les fichiers et le dernier lancement dans le journal de Vodka.","Check the files and the latest game session in the Vodka log."},
        {"Annuler la dernière installation faite par cet outil.","Undo the last installation made by this tool."},
        {"COPIE DE SECOURS DISPONIBLE","BACKUP AVAILABLE"},
        {"PRÊT À INSTALLER","READY TO INSTALL"},
        {"Après une partie, cliquez sur Vérifier pour contrôler le ×4. Restaurer annule la dernière installation de ce profil.","After playing, click Verify to check ×4. Restore undoes the last installation for this profile."},
        {"Fermez le jeu et le lanceur. Le profil est expérimental et peut provoquer des artefacts ou des plantages. Utilisez-le en mode solo hors ligne.","Close the game and launcher. This experimental profile may cause visual artifacts or crashes. Use it in offline single-player mode only."},
        {"Profil RDNA à vérifier","Check your RDNA profile"},
        {"DÉTECTION","PROFILE DETECTION"},
        {"Choisir le fichier launcher-config.json de Vodka RDNA","Choose the Vodka RDNA launcher-config.json file"},
        {"Configuration Vodka RDNA|launcher-config.json","Vodka RDNA configuration|launcher-config.json"},
        {"EN COURS","IN PROGRESS"},
        {"PROFIL MODIFIÉ","PROFILE CHANGED"},
        {"Le dossier actif a changé. Vérifiez le chemin affiché et choisissez de nouveau votre action.","The active folder has changed. Check the path above and select your action again."},
        {"Revenir à la configuration précédant la dernière installation ?\n\nLes fichiers ajoutés seront retirés et les fichiers remplacés seront restaurés. Les copies de secours seront conservées.","Restore the configuration you had before the last installation?\n\nThe tool will remove files it added and restore files it replaced. Your backups will be kept."},
        {"Restaurer le profil","Restore profile"},
        {"Installer les modules tiers OptiScaler et MFG Unlocker dans ce dossier ?\n\n","Install the third-party OptiScaler and MFG Unlocker modules in this folder?\n\n"},
        {"\n\nLe profil règle l’image sur FSR Ultra qualité et utilise FSR ×2 pour alimenter XeFG ×4. Le module MFG du lanceur sera désactivé s’il est actif.","\n\nThis profile sets upscaling to FSR Ultra Quality and uses FSR ×2 as the input for XeFG ×4. It turns off the launcher’s own MFG module if enabled."},
        {" La pause automatique à grande vitesse sera désactivée."," Frame generation will stay active at high speed."},
        {"\n\nUne copie de secours sera créée avant les changements. L’outil ne lancera pas le jeu.","\n\nThe tool will back up affected files before making changes. You will need to start the game yourself."},
        {"Confirmer l’installation","Confirm installation"},
        {"Préparation…","Preparing…"},
        {"INSTALLATION","INSTALLATION"},
        {"RESTAURATION","RESTORE"},
        {"VÉRIFICATION","VERIFICATION"},
        {"À VÉRIFIER","CHECK REQUIRED"},
        {"Téléchargement impossible. Vérifiez Internet ou utilisez les archives locales indiquées dans le guide.\n","Download failed. Check your internet connection or use the local archives listed in the guide.\n"},
        {"Chemin trop long pour Windows. Choisissez un dossier RDNA plus court depuis le lanceur et réessayez.","The path is too long for Windows. Choose a shorter RDNA folder path in the launcher and try again."},
        {"OPÉRATION INTERROMPUE","OPERATION STOPPED"},
        {"Profil XeFG ×4","XeFG ×4 profile"},
        {"Le programme est déjà ouvert.","The setup is already running."},
        {"Sélectionnez le dossier de Vodka (contenant vodka.exe) ou son fichier launcher-config.json.","Select the Vodka folder (containing vodka.exe) or its launcher-config.json file."},
        {"Dossier sélectionné invalide : vodka.exe est introuvable. Sélectionnez le dossier du jeu ou launcher-config.json.","Invalid selected folder: vodka.exe not found. Select the game folder or launcher-config.json."},
        {"Impossible de trouver le dossier du jeu depuis ce fichier de configuration. Sélectionnez plutôt le dossier qui contient vodka.exe.","Could not find the game folder from this config file. Select the folder that contains vodka.exe instead."},
        {"Chemin introuvable. Utilisez « Parcourir… » pour sélectionner le dossier de Vodka ou son launcher-config.json.","Path not found. Use “Browse…” to select the Vodka folder or its launcher-config.json."},
        {"launcher-config.json non trouvé automatiquement. L'installation des fichiers OptiScaler fonctionnera, mais les réglages Vodka (MFG/pause) ne pourront pas être ajustés automatiquement.","launcher-config.json was not found automatically. OptiScaler files can still be installed, but Vodka settings (MFG/pause) cannot be adjusted automatically."},
        {"settings.ini non trouvé automatiquement. Les réglages image du jeu ne seront pas modifiés (les fichiers OptiScaler seront installés quand même).","settings.ini was not found automatically. Game picture settings will not be changed (OptiScaler files will still be installed)."},
        {"Aucun launcher-config.json détecté. Sélectionnez le fichier de configuration Vodka pour modifier ses réglages.","No launcher-config.json detected. Select the Vodka config file to adjust its settings."},
        {"Aucun settings.ini détecté. Sélectionnez un dossier Vodka valide ou indiquez le bon emplacement.","No settings.ini detected. Select a valid Vodka folder or point to the correct location."},
        {"Rien à restaurer : les fichiers correspondent déjà à la sauvegarde.","Nothing to restore: files already match the backup."},
        {"\n\nCliquez sur « Parcourir… » pour sélectionner le dossier contenant vodka.exe (ou launcher-config.json).","\n\nClick “Browse…” to select the folder containing vodka.exe (or launcher-config.json)."},
        {"Remarque : ","Note: "},
        {"vodka.exe est introuvable dans : ","vodka.exe not found in: "},
        {"Le chemin du jeu dans la configuration est introuvable : ","Game path in config not found: "},
        {"Configuration lisible mais incomplète : ","Config readable but incomplete: "},
        {"Le README.md du dossier ne mentionne pas Vodka. Vérifiez que vous avez sélectionné le bon dossier.","The folder README.md does not mention Vodka. Make sure you selected the right folder."},
        {"Option personnalisée Vodka détectée (peut prendre la priorité) : ","Custom Vodka option detected (may take priority): "},
        {"OptiScaler utilise un chemin de plugins personnalisé : ","OptiScaler uses a custom plugin path: "},
        {"FSR semble manquant : ","FSR seems missing: "},
        {"FSR manque dans Vodka RDNA (","FSR is missing in Vodka RDNA ("},
        {"vodka.exe est introuvable dans le dossier sélectionné (vodka-launcher.exe trouvé). L'installation sera tentée quand même.","vodka.exe not found in selected folder (vodka-launcher.exe found). Installation will still be attempted."},
        {"Vérification de l’archive locale ","Verifying local archive "},
        {"Téléchargement depuis GitHub · ","Downloading from GitHub · "},
        {"Adresse de téléchargement inattendue.","Unexpected download address."},
        {"Téléchargement interrompu.","Download interrupted."},
        {"La taille reçue est incorrecte.","Unexpected download size."},
        {"Archive manquante ou empreinte SHA-256 incorrecte. Vérifiez le fichier ","Missing archive or incorrect SHA-256 checksum. Check the file "},
        {"Délai dépassé pendant l’extraction.","Extraction timed out."},
        {"Extraction des deux archives vérifiées…","Extracting both verified archives…"},
        {"Windows ne peut pas extraire le .7z. Installez 7-Zip x64 depuis 7-zip.org puis réessayez.","Windows cannot extract this .7z archive. Install 7-Zip x64 from 7-zip.org and try again."},
        {"Module MFG inattendu.","Unexpected MFG module."},
        {"Contrôle du fichier impossible · ","Could not verify the file · "},
        {"Les 19 fichiers extraits sont conformes.","All 19 extracted files passed verification."},
        {"Chemin Windows local attendu. Vérifiez les chemins dans Vodka RDNA.","A local Windows path is required. Check the paths in Vodka RDNA."},
        {"Lien ou jonction détecté. Choisissez un dossier local classique.\n","Link or junction detected. Choose a regular local folder.\n"},
        {"Configuration JSON invalide.","Invalid JSON configuration."},
        {"Champ de configuration absent ou invalide · ","Missing or invalid configuration field · "},
        {"Fichier de réglages trop volumineux · ","Settings file too large · "},
        {"Fichier modifié pendant l’opération · ","File modified during the operation · "},
        {"Copie incomplète · ","Incomplete copy · "},
        {"Le fichier a changé · ","File changed · "},
        {"Section en double · ","Duplicate section · "},
        {"Réglage en double · ","Duplicate setting · "},
        {"Ouvrez Vodka RDNA une première fois, configurez le jeu puis fermez le lanceur. Sélectionnez son launcher-config.json si nécessaire.","Open Vodka RDNA, configure the game and close the launcher. If needed, click Browse and select its launcher-config.json file."},
        {"Ce profil ne pointe pas vers vodka.exe et vodka-launcher.exe. Configurez d’abord le lanceur RDNA.","This profile does not point to vodka.exe and vodka-launcher.exe. Configure the RDNA launcher first."},
        {"Impossible de confirmer Vodka RDNA avec son README.md. Utilisez le dossier RDNA complet. Les autres versions, dont Americas, sont exclues.","Could not confirm Vodka RDNA using README.md. Select a complete RDNA installation. Other versions, including Americas, are unsupported."},
        {"Dossier de données introuvable. Vérifiez le chemin des données dans Vodka RDNA.","Data folder missing. Check the data path in Vodka RDNA."},
        {"Chemins de données incohérents.","Inconsistent data paths."},
        {"Entrée de sauvegarde inconnue.","Unknown backup entry."},
        {"Fermez le jeu et le lanceur Vodka, puis réessayez. Aucune application ne sera fermée automatiquement.","Close the game and the Vodka launcher, then try again. This tool will not close any applications."},
        {"FSR manque dans Vodka RDNA. Dans Composants, installez AMD FidelityFX puis quittez Vodka.","FSR is missing in Vodka RDNA. Install AMD FidelityFX under Runtimes, then quit Vodka."},
        {"Autre module détecté · ","Another module was found · "},
        {". Vérifiez son rôle avant de continuer. Ce fichier sera conservé.",". Check what it does before continuing. This file will be kept."},
        {"Un autre plugin est présent. Vérifiez le conflit possible.\n","Another plugin is present. Check for a possible conflict.\n"},
        {"Un dossier occupe un emplacement requis.\n","A folder is in the way of a required file.\n"},
        {"OptiScaler.ini est déjà présent sans dxgi.dll. Vérifiez l’installation existante.","OptiScaler.ini is already present without dxgi.dll. Check the existing installation."},
        {"Conflit avec un fichier différent. Il ne sera pas remplacé.\n","A different file already exists. It will be left untouched.\n"},
        {"Une option personnalisée de Vodka peut prendre la priorité · ","A custom Vodka option may take priority · "},
        {". Vérifiez-la avant d’installer.",". Check it before installing."},
        {"Désactivez DLSS INT8 dans Vodka avant de continuer.","Turn off DLSS INT8 in Vodka before continuing."},
        {"Chemin de plugins personnalisé dans OptiScaler. Vérifiez ce réglage.","OptiScaler uses a custom plugin path. Check this setting."},
        {"Fichier manquant · ","Missing file · "},
        {"Un autre logiciel a modifié ","Another application has modified "},
        {"Échec de la copie de secours · ","Backup failed · "},
        {"Échec du contrôle · ","Verification failed · "},
        {"Simulation d’interruption.","Simulated interruption."},
        {"Restauration à terminer pour ","The following files still need to be restored · "},
        {".\nCopie de secours : ",".\nBackup location · "},
        {"\nLes écritures effectuées ont été annulées.","\nAll changes have been rolled back."},
        {"Vérification du profil, de FSR et des modules présents…","Checking the profile, FSR and installed modules…"},
        {"Le dossier actif a changé. Relancez le programme.","The active folder has changed. Restart the setup."},
        {"Tout est déjà en place. Aucun fichier modifié.","Everything is already in place. No files were changed."},
        {"Le dossier de sauvegarde existe déjà. Réessayez.","The backup folder already exists. Try again."},
        {"Sauvegarde des fichiers concernés…","Backing up affected files…"},
        {"Installation du profil XeFG ×4 et contrôle des copies…","Installing the XeFG ×4 profile and verifying files…"},
        {"Installation terminée. Lancez une partie avec Vodka RDNA, puis revenez sur « Vérifier ». En jeu, Inser ouvre OptiScaler et Page ↑ affiche les FPS.","Installation complete. Start a game in Vodka RDNA, then return here and click Verify. In game, press Insert to open OptiScaler and Page Up to show FPS."},
        {"Aucune installation à restaurer pour ce profil.","There is no installation to restore for this profile."},
        {"Le chemin de Vodka a changé depuis cette sauvegarde.","The Vodka path has changed since this backup."},
        {"Historique non conforme · ","Invalid backup history · "},
        {"Copie de secours absente ou modifiée · ","Backup missing or modified · "},
        {"Le fichier a changé depuis l’installation. Restauration interrompue pour le protéger.\n","This file has changed since installation. Restore stopped to protect it.\n"},
        {"État installé non vérifiable.","Could not verify the installed state."},
        {"Réglages déplacés · ","Settings moved · "},
        {"Restauration du profil précédent…","Restoring the previous profile…"},
        {"Profil précédent restauré. Les copies de secours restent disponibles. Les journaux, les caches et les sauvegardes de jeu sont conservés.","Previous profile restored. Your backups are still available. Logs, caches and game saves were preserved."},
        {"Contrôle des fichiers et du dernier lancement de Vodka…","Checking the files and the latest Vodka session…"},
        {"MFG chargé par Vodka","MFG loaded by Vodka"},
        {"Profil différent du ×4 attendu. À vérifier : ","The profile differs from the expected ×4 settings. Check "},
        {"Fichiers conformes. Aucun journal de jeu trouvé. Le ×4 reste à confirmer.","Files verified. No game log found. The ×4 setting remains unconfirmed."},
        {"Fichiers conformes. Lancez une partie pour vérifier le ×4.","Files verified. Play a session to check ×4."},
        {"Fichiers conformes. Il manque une session récente de ce Vodka dans le journal. Le ×4 reste à confirmer.","Files verified. The log has no recent session for this Vodka installation. The ×4 setting remains unconfirmed."},
        {"Session du ","Session on "},
        {" · XeFG ×4 détecté. MFG Unlocker chargé, XeFG activé et trois images interpolées demandées. "," · XeFG ×4 detected. MFG Unlocker loaded, XeFG activated and three interpolated frames requested. "},
        {"Dernier état enregistré en pause.","The last recorded state was paused."},
        {" · Dernier réglage XeFG détecté : ×"," · Latest XeFG setting detected · ×"},
        {". Le ×4 fixe reste à vérifier.",". Fixed ×4 still needs verification."},
        {" · ×4 non confirmé. "," · ×4 unconfirmed. "},
        {"Chargement de MFG Unlocker non retrouvé.","No log entry for MFG Unlocker loading."},
        {"Activation de XeFG non retrouvée.","No log entry for XeFG activation."},
        {"Le journal ne confirme pas trois images interpolées.","The log does not confirm three interpolated frames."},
        {" Contrôlez avec Inser en jeu."," Press Insert to check in game."},
        {"Restaurer","Restore"},
        {"Impossible de mémoriser la langue. Ce choix reste actif jusqu’à la fermeture du programme.","Could not save your language preference. Your choice will apply until you close this window."},
        {"Oui","Yes"},
        {"Non","No"},
        // Textes modifiés dans l'interface et messages ajoutés au moteur.
        {"RDNA   •   Installation du profil XeFG ×4","RDNA   •   XeFG ×4 setup"},
        {"DOSSIER DE RDNA","RDNA FOLDER"},
        {"ENTRÉE","INPUT"},
        {"Choisir le dossier du jeu (celui qui contient .exe).","Choose the game folder (the one containing the .exe)."},
        {"Vérifier les fichiers et le dernier lancement dans le journal.","Check the files and the latest game session in the log."},
        {"\n\nCliquez sur « Parcourir… » pour sélectionner le dossier contenant .exe (ou launcher-config.json).","\n\nClick “Browse…” to select the folder containing the .exe (or launcher-config.json)."},
        {"Avertissements détectés :","Warnings detected:"},
        {"Continuer quand même ?","Continue anyway?"},
        {"Sélectionné","Selected"},
        {"Non sélectionné","Not selected"},
        {"(aucun dossier sélectionné)","(no folder selected)"},
        {"(config non détectée)","(config not detected)"},
        {"(settings.ini non détecté)","(settings.ini not detected)"},
        {"Aucun fichier EXE trouvé dans : ","No EXE file found in: "},
        {"Un dxgi.dll existant (probablement ReShade/autre) sera conservé et renommé, puis OptiScaler sera installé.","An existing dxgi.dll (probably ReShade/other) will be kept and renamed, then OptiScaler will be installed."},
        {"DLSS INT8 semble activé dans Vodka ; désactivez-le si le profil XeFG ne se comporte pas comme prévu.","DLSS INT8 appears to be enabled in Vodka; turn it off if the XeFG profile does not behave as expected."},
        {". Dans Composants, installez AMD FidelityFX puis quittez Vodka.",". Install AMD FidelityFX under Runtimes, then quit Vodka."},
        {"Conservation de l'ancien dxgi.dll (ReShade/autre) → ","Keeping the previous dxgi.dll (ReShade/other) → "},
        {"Ancien dxgi.dll déjà conservé → ","Previous dxgi.dll already kept → "},
        {"ReShade détecté : activation de LoadReshade dans OptiScaler.ini (Insert=OptiScaler, Fin=ReShade).","ReShade detected: enabling LoadReshade in OptiScaler.ini (Insert=OptiScaler, End=ReShade)."},
        {"settings.ini non détecté : réglage image du jeu ignoré (OptiScaler sera installé).","settings.ini not detected: game picture settings skipped (OptiScaler will still be installed)."},
        {"launcher-config.json non détecté : réglages Vodka ignorés (OptiScaler sera installé).","launcher-config.json not detected: Vodka settings skipped (OptiScaler will still be installed)."},
        // Détection générique de l'exécutable (aucun binaire codé en dur).
        {"Sélectionnez le dossier du jeu (contenant l’exécutable) ou son fichier launcher-config.json.","Select the game folder (containing the executable) or its launcher-config.json file."},
        {"Dossier sélectionné invalide : aucun exécutable trouvé. Sélectionnez le dossier du jeu ou launcher-config.json.","Invalid selected folder: no executable found. Select the game folder or launcher-config.json."},
        {"Impossible de trouver le dossier du jeu depuis ce fichier de configuration. Sélectionnez plutôt le dossier qui contient l’exécutable.","Could not find the game folder from this config file. Select the folder that contains the executable instead."},
        {"Chemin introuvable. Utilisez « Parcourir… » pour sélectionner le dossier du jeu ou son launcher-config.json.","Path not found. Use “Browse…” to select the game folder or its launcher-config.json."},
        {"Aucun exécutable trouvé dans : ","No executable found in: "},
        {"Aucun launcher-config.json détecté. Sélectionnez le fichier de configuration du lanceur pour modifier ses réglages.","No launcher-config.json detected. Select the launcher config file to adjust its settings."},
        {"Aucun settings.ini détecté. Sélectionnez un dossier de jeu valide ou indiquez le bon emplacement.","No settings.ini detected. Select a valid game folder or point to the correct location."},
        {"Un d3d12.dll existant (souvent ReShade ou le moteur du jeu) sera conservé tel quel.","An existing d3d12.dll (often ReShade or the game engine) will be kept as is."},
        {"Option personnalisée du lanceur détectée (peut prendre la priorité) : ","Custom launcher option detected (may take priority): "},
        {"DLSS INT8 semble activé dans le lanceur ; désactivez-le si le profil XeFG ne se comporte pas comme prévu.","DLSS INT8 appears to be enabled in the launcher; turn it off if the XeFG profile does not behave as expected."},
        {"launcher-config.json non détecté : réglages du lanceur ignorés (OptiScaler sera installé).","launcher-config.json not detected: launcher settings skipped (OptiScaler will still be installed)."},
        {"launcher-config.json non trouvé automatiquement. L'installation des fichiers OptiScaler fonctionnera, mais les réglages du lanceur (MFG/pause) ne pourront pas être ajustés automatiquement.","launcher-config.json was not found automatically. OptiScaler files can still be installed, but launcher settings (MFG/pause) cannot be adjusted automatically."},
        {"Le chemin du jeu a changé depuis cette sauvegarde.","The game path has changed since this backup."},
        {"L’exécutable ciblé a changé depuis cette sauvegarde.","The target executable has changed since this backup."},
        {"Contrôle des fichiers et du dernier lancement du jeu…","Checking the files and the latest game session…"},
        {"MFG chargé par le lanceur","MFG loaded by the launcher"},
        {"Choisissez le dossier du jeu (celui qui contient l’exécutable)","Select the game folder (the one containing the executable)"},
        {" (certains réglages du lanceur n'ont pas été modifiés automatiquement car non détectés)"," (some launcher settings were not auto-updated because they were not detected)"},
        {". Lancez une partie avec ",". Start a game with "},
        {" puis revenez sur « Vérifier ». En jeu, Inser ouvre OptiScaler et Page ↑ affiche les FPS."," then return here and click Verify. In game, press Insert to open OptiScaler and Page Up to show FPS."},
        {"Fichiers conformes. Il manque une session récente de ","Files verified. No recent session for "},
        {" dans le journal. Le ×4 reste à confirmer."," in the log. The ×4 setting remains unconfirmed."},
        {"Fermez le jeu (","Close the game ("},
        {") et son lanceur, puis réessayez. Aucune application ne sera fermée automatiquement.",") and its launcher, then try again. This tool will not close any applications."},
        {"FSR manque dans le jeu (","FSR is missing in the game ("},
        {"). Dans Composants, installez AMD FidelityFX puis quittez le jeu.","). Install AMD FidelityFX under Runtimes, then quit the game."},
    };

    // Messages with paths use only the fixed prefix. Never translate a filename.
    static readonly string[] prefixes={
        "Téléchargement impossible. Vérifiez Internet ou utilisez les archives locales indiquées dans le guide.\n",
        "Vérification de l’archive locale ",
        "Téléchargement depuis GitHub · ",
        "Archive manquante ou empreinte SHA-256 incorrecte. Vérifiez le fichier ",
        "Contrôle du fichier impossible · ",
        "Lien ou jonction détecté. Choisissez un dossier local classique.\n",
        "Champ de configuration absent ou invalide · ",
        "Fichier de réglages trop volumineux · ",
        "Fichier modifié pendant l’opération · ",
        "Copie incomplète · ",
        "Le fichier a changé · ",
        "Section en double · ",
        "Réglage en double · ",
        "Un autre plugin est présent. Vérifiez le conflit possible.\n",
        "Un dossier occupe un emplacement requis.\n",
        "Conflit avec un fichier différent. Il ne sera pas remplacé.\n",
        "Fichier manquant · ",
        "Un autre logiciel a modifié ",
        "Échec de la copie de secours · ",
        "Échec du contrôle · ",
        "Historique non conforme · ",
        "Copie de secours absente ou modifiée · ",
        "Le fichier a changé depuis l’installation. Restauration interrompue pour le protéger.\n",
        "Réglages déplacés · ",
        "vodka.exe est introuvable dans : ",
        "Le chemin du jeu dans la configuration est introuvable : ",
        "Configuration lisible mais incomplète : ",
        "Le README.md du dossier ne mentionne pas Vodka. Vérifiez que vous avez sélectionné le bon dossier.",
        "Option personnalisée Vodka détectée (peut prendre la priorité) : ",
        "OptiScaler utilise un chemin de plugins personnalisé : ",
        "FSR semble manquant : ",
        "FSR manque dans Vodka RDNA (",
        "Aucun fichier EXE trouvé dans : ",
        "Aucun exécutable trouvé dans : ",
        "Option personnalisée du lanceur détectée (peut prendre la priorité) : ",
    };

    // Les messages assemblés à partir de plusieurs morceaux sont traduits fragment par fragment.
    static readonly string[][] fragments={
        new[]{". Dans Composants, installez AMD FidelityFX puis quittez Vodka.",". Install AMD FidelityFX under Runtimes, then quit Vodka."},
        new[]{"Conservation de l'ancien dxgi.dll (ReShade/autre) → ","Keeping the previous dxgi.dll (ReShade/other) → "},
        new[]{"Ancien dxgi.dll déjà conservé → ","Previous dxgi.dll already kept → "},
        new[]{"ReShade détecté : activation de LoadReshade dans OptiScaler.ini (Insert=OptiScaler, Fin=ReShade).","ReShade detected: enabling LoadReshade in OptiScaler.ini (Insert=OptiScaler, End=ReShade)."},
        new[]{"settings.ini non détecté : réglage image du jeu ignoré (OptiScaler sera installé).","settings.ini not detected: game picture settings skipped (OptiScaler will still be installed)."},
        new[]{"launcher-config.json non détecté : réglages Vodka ignorés (OptiScaler sera installé).","launcher-config.json not detected: Vodka settings skipped (OptiScaler will still be installed)."},
        new[]{" L'ancien dxgi.dll (ReShade) a été conservé sous le nom "," The previous dxgi.dll (ReShade) was kept as "},
        new[]{" (certains réglages Vodka n'ont pas été modifiés automatiquement car non détectés)"," (some Vodka settings were not auto-updated because they were not detected)"},
        new[]{". Lancez une partie avec RDNA puis revenez sur « Vérifier ». En jeu, Inser ouvre OptiScaler et Page ↑ affiche les FPS.",". Start a game in RDNA, then return here and click Verify. In game, press Insert to open OptiScaler and Page Up to show FPS."},
        new[]{"Installation terminée","Installation complete"},
        new[]{"Avertissements détectés :","Warnings detected:"},
        new[]{"Continuer quand même ?","Continue anyway?"},
        new[]{"Aucun fichier EXE trouvé dans : ","No EXE file found in: "},
        new[]{"Un dxgi.dll existant (probablement ReShade/autre) sera conservé et renommé, puis OptiScaler sera installé.","An existing dxgi.dll (probably ReShade/other) will be kept and renamed, then OptiScaler will be installed."},
        new[]{"DLSS INT8 semble activé dans Vodka ; désactivez-le si le profil XeFG ne se comporte pas comme prévu.","DLSS INT8 appears to be enabled in Vodka; turn it off if the XeFG profile does not behave as expected."},
        new[]{"Non sélectionné","Not selected"},
        new[]{"Sélectionné","Selected"},
        // Morceaux des messages génériques (exécutable détecté dynamiquement).
        new[]{" (certains réglages du lanceur n'ont pas été modifiés automatiquement car non détectés)"," (some launcher settings were not auto-updated because they were not detected)"},
        new[]{"Installation terminée","Installation complete"},
        new[]{". Lancez une partie avec ",". Start a game with "},
        new[]{" puis revenez sur « Vérifier ». En jeu, Inser ouvre OptiScaler et Page ↑ affiche les FPS."," then return here and click Verify. In game, press Insert to open OptiScaler and Page Up to show FPS."},
        new[]{"Fichiers conformes. Il manque une session récente de ","Files verified. No recent session for "},
        new[]{" dans le journal. Le ×4 reste à confirmer."," in the log. The ×4 setting remains unconfirmed."},
        new[]{"Fermez le jeu (","Close the game ("},
        new[]{") et son lanceur, puis réessayez. Aucune application ne sera fermée automatiquement.",") and its launcher, then try again. This tool will not close any applications."},
        new[]{"FSR manque dans le jeu (","FSR is missing in the game ("},
        new[]{"). Dans Composants, installez AMD FidelityFX puis quittez le jeu.","). Install AMD FidelityFX under Runtimes, then quit the game."},
        new[]{"Aucun exécutable trouvé dans : ","No executable found in: "},
        new[]{"Option personnalisée du lanceur détectée (peut prendre la priorité) : ","Custom launcher option detected (may take priority): "},
        new[]{"DLSS INT8 semble activé dans le lanceur ; désactivez-le si le profil XeFG ne se comporte pas comme prévu.","DLSS INT8 appears to be enabled in the launcher; turn it off if the XeFG profile does not behave as expected."},
        new[]{"launcher-config.json non détecté : réglages du lanceur ignorés (OptiScaler sera installé).","launcher-config.json not detected: launcher settings skipped (OptiScaler will still be installed)."},
        new[]{"Un d3d12.dll existant (souvent ReShade ou le moteur du jeu) sera conservé tel quel.","An existing d3d12.dll (often ReShade or the game engine) will be kept as is."},
    };
    static string Fragments(string raw){
        for(int i=0;i<fragments.Length;i++){
            string[] pair=fragments[i];
            if(raw.IndexOf(pair[0],StringComparison.Ordinal)>=0)raw=raw.Replace(pair[0],pair[1]);
        }
        return raw;
    }

    public string T(string raw) {
        if(!English || String.IsNullOrEmpty(raw))return raw;
        string translated;
        if(translations.TryGetValue(raw,out translated))return translated;
        const string rollback="\nLes écritures effectuées ont été annulées.";
        if(raw.EndsWith(rollback,StringComparison.Ordinal))
            return T(raw.Substring(0,raw.Length-rollback.Length))+translations[rollback];
        const string browseHint="\n\nCliquez sur « Parcourir… » pour sélectionner le dossier contenant vodka.exe (ou launcher-config.json).";
        if(raw.EndsWith(browseHint,StringComparison.Ordinal))
            return T(raw.Substring(0,raw.Length-browseHint.Length))+translations[browseHint];
        const string browseHintExe="\n\nCliquez sur « Parcourir… » pour sélectionner le dossier contenant .exe (ou launcher-config.json).";
        if(raw.EndsWith(browseHintExe,StringComparison.Ordinal))
            return T(raw.Substring(0,raw.Length-browseHintExe.Length))+translations[browseHintExe];
        foreach(var prefix in prefixes) {
            if(raw.StartsWith(prefix,StringComparison.Ordinal)) {
                string tail=raw.Substring(prefix.Length);
                string prefixTr;
                if(translations.TryGetValue(prefix,out prefixTr)) return Fragments(prefixTr+tail);
                return Fragments(raw);
            }
        }
        if(raw.StartsWith("Autre module détecté · ",StringComparison.Ordinal))
            return raw.Replace("Autre module détecté · ",translations["Autre module détecté · "]).Replace(". Vérifiez son rôle avant de continuer. Ce fichier sera conservé.",translations[". Vérifiez son rôle avant de continuer. Ce fichier sera conservé."]);
        if(raw.StartsWith("Une option personnalisée de Vodka peut prendre la priorité · ",StringComparison.Ordinal))
            return raw.Replace("Une option personnalisée de Vodka peut prendre la priorité · ",translations["Une option personnalisée de Vodka peut prendre la priorité · "]).Replace(". Vérifiez-la avant d’installer.",translations[". Vérifiez-la avant d’installer."]);
        if(raw.StartsWith("Restauration à terminer pour ",StringComparison.Ordinal))
            return raw.Replace("Restauration à terminer pour ",translations["Restauration à terminer pour "]).Replace(".\nCopie de secours : ",translations[".\nCopie de secours : "]);
        if(raw.StartsWith("Profil différent du ×4 attendu. À vérifier : ",StringComparison.Ordinal))
            return raw.Replace("Profil différent du ×4 attendu. À vérifier : ",translations["Profil différent du ×4 attendu. À vérifier : "]).Replace("MFG chargé par le lanceur",translations["MFG chargé par le lanceur"]);
        if(raw.StartsWith("Session du ",StringComparison.Ordinal)) {
            foreach(var part in new[]{
                "Session du ",
                " · XeFG ×4 détecté. MFG Unlocker chargé, XeFG activé et trois images interpolées demandées. ",
                "Dernier état enregistré en pause.",
                " · Dernier réglage XeFG détecté : ×",
                ". Le ×4 fixe reste à vérifier.",
                " · ×4 non confirmé. ",
                "Chargement de MFG Unlocker non retrouvé.",
                "Activation de XeFG non retrouvée.",
                "Le journal ne confirme pas trois images interpolées.",
                " Contrôlez avec Inser en jeu.",
            }) { string tr; if(translations.TryGetValue(part,out tr)) raw=raw.Replace(part,tr); }
            return raw;
        }
        if(raw.IndexOf("\nRemarque : ",StringComparison.Ordinal)>=0) {
            string tr;
            raw=raw.Replace("\nRemarque : ", translations.TryGetValue("Remarque : ",out tr)?"\n"+tr:"\nNote: ");
            foreach(var prefix in prefixes) {
                int idx=raw.IndexOf(prefix,StringComparison.Ordinal);
                if(idx>=0 && translations.TryGetValue(prefix,out tr)) { raw=raw.Substring(0,idx)+tr+raw.Substring(idx+prefix.Length); break; }
            }
            return Fragments(raw);
        }
        return Fragments(raw);
    }
}
}
