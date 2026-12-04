# TRANSMAP Zabbix Topology - Installateur Windows

## 📦 Fichier d'installation

**Nom du fichier :** `TRANSMAP-Setup.exe`
**Taille :** ~50 MB
**Langue :** Français

## 🚀 Installation

1. **Téléchargez** le fichier `TRANSMAP-Setup.exe`
2. **Double-cliquez** sur le fichier pour lancer l'assistant d'installation
3. **Suivez les instructions** de l'assistant :
   - Choisissez le dossier d'installation (par défaut : `C:\Program Files\TRANSMAP`)
   - Cochez "Créer un raccourci sur le bureau" si souhaité
4. **Cliquez sur "Installer"**
5. **Lancez l'application** automatiquement à la fin de l'installation (optionnel)

## 🎯 Utilisation

### Premier lancement

- Double-cliquez sur le raccourci du bureau **ou**
- Ouvrez le menu Démarrer → TRANSMAP → TRANSMAP Zabbix Topology

- Le navigateur s'ouvrira automatiquement sur `http://localhost:8000`

### Connexion à Zabbix

Pour utiliser l'application avec votre serveur Zabbix :

1. **URL de l'API Zabbix** : Exemple : `https://zabbix.exemple.com/api_jsonrpc.php`
2. **Authentification** :
   - **Identifiants** : Nom d'utilisateur + mot de passe
   - **OU Token API** : Si vous avez un token Zabbix
3. **SSL** : Décochez "Vérifier le certificat SSL" si vous utilisez un certificat auto-signé

### Mode démonstration

Pour tester sans serveur Zabbix :
- Cliquez sur "Explorer le mode démonstration"
- Des données fictives seront chargées

## 🗑️ Désinstallation

### Méthode 1 : Via Windows
1. Panneau de configuration → Programmes et fonctionnalités
2. Sélectionnez "TRANSMAP Zabbix Topology"
3. Cliquez sur "Désinstaller"

### Méthode 2 : Via le menu Démarrer
1. Menu Démarrer → TRANSMAP
2. Cliquez sur "Désinstaller TRANSMAP Zabbix Topology"

## ⚙️ Configuration

L'application est autonome et ne nécessite aucune configuration externe :

- ✅ Python inclus dans l'exécutable
- ✅ Serveur web FastAPI intégré
- ✅ Frontend React inclus
- ✅ Base de données SQLite automatique
- ✅ Aucune installation de dépendances requise

## 🔧 Emplacement des fichiers

Par défaut, l'application est installée dans :
```
C:\Program Files\TRANSMAP\
```

Fichiers principaux :
- `TRANSMAP.exe` - L'exécutable principal
- `_internal/` - Toutes les dépendances
- `logo.ico` - Icône de l'application

## 📋 Système requis

- **OS** : Windows 10 ou Windows 11
- **RAM** : 4 GB minimum (8 GB recommandé)
- **Disque** : 200 MB d'espace libre
- **Réseau** : Connexion à votre serveur Zabbix requis (pour mode réel)

## 🔒 Sécurité

- Les identifiants Zabbix ne sont stockés que localement dans la session
- Aucune donnée n'est envoyée à des serveurs externes
- L'application communique uniquement avec votre serveur Zabbix configuré

## 🆘 Support

- **GitHub** : https://github.com/Marouane-K/zabbix-topology
- **Développeur** : Marouane KRIR
- **LinkedIn** : https://www.linkedin.com/in/marouane-krir/

## 📝 Notes pour le développeur

### Reconstruire l'installateur

Si vous modifiez le code :

1. Rebuild le frontend :
   ```bash
   cd frontend
   npm run build
   ```

2. Rebuild l'exécutable PyInstaller :
   ```bash
   cd backend
   python -m PyInstaller transmap.spec
   ```

3. Rebuild l'installateur Inno Setup :
   ```bash
   iscc transmap_setup.iss
   ```

### Structure du projet

```
zabbix-topology-desktop/
├── backend/
│   ├── app/          # Application FastAPI
│   ├── dist/TRANSMAP/ # Exécutable PyInstaller
│   └── transmap.spec # Configuration PyInstaller
├── frontend/
│   ├── src/          # Code React
│   └── dist/         # Build Vite
├── transmap_setup.iss # Script Inno Setup
└── TRANSMAP-Setup.exe # Installateur final
```

---

**Version** : 1.0.0
**Date** : Décembre 2026
**Licence** : Non-commercial use only (Inno Setup)
