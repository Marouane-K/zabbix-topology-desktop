# TRANSMAP Desktop Application

Version installateur Windows de TRANSMAP Zabbix Topology - Application de visualisation de topologie réseau basée sur Zabbix.

## 📥 Téléchargement

La dernière version de l'installateur est disponible sur :
**[GitHub Releases](https://github.com/Marouane-K/transmap-desktop/releases)**

Fichier : `TRANSMAP-Setup.exe` (~50 MB)

## 🚀 Installation

1. Téléchargez `TRANSMAP-Setup.exe`
2. Double-cliquez sur le fichier
3. Suivez l'assistant d'installation
4. Cochez "Créer un raccourci sur le bureau"
5. Cliquez sur "Installer"
6. L'application se lance automatiquement

## ✨ Fonctionnalités

- ✅ **Visualisation de topologie réseau** - Carte interactive de votre infrastructure
- ✅ **Monitoring en temps réel** - États des équipements, problèmes actifs
- ✅ **Détection automatique** - Topologie via LLDP/CDP, cartes Zabbix
- ✅ **Métriques détaillées** - CPU, mémoire, trafic réseau, latence
- ✅ **Mode démonstration** - Testez sans serveur Zabbix
- ✅ **Application native Windows** - Fenêtre native, pas besoin de navigateur

## � Utilisation

### Première connexion

1. Lancez TRANSMAP (raccourci bureau ou menu Démarrer)
2. Entrez l'URL de votre API Zabbix : `https://votre-zabbix.com/api_jsonrpc.php`
3. Choisissez :
   - **Identifiants** : Nom d'utilisateur + mot de passe
   - **OU Token API** : Si vous avez un token Zabbix
4. Cliquez sur "Tester et se connecter"

### Mode démonstration

Pour tester sans serveur Zabbix :
- Cliquez sur "Explorer le mode démonstration"
- Des données fictives sont chargées

## 📋 Système requis

- **OS** : Windows 10 ou Windows 11
- **RAM** : 4 GB minimum (8 GB recommandé)
- **Disque** : 200 MB d'espace libre
- **Réseau** : Accès à votre serveur Zabbix (mode réel)

## 🔒 Sécurité

- Les identifiants Zabbix sont stockés localement uniquement
- Aucune donnée n'est envoyée à des serveurs externes
- L'application communique uniquement avec votre serveur Zabbix configuré

## �️ Désinstallation

Via le Panneau de configuration :
1. Programmes et fonctionnalités
2. Sélectionnez "TRANSMAP Zabbix Topology"
3. Cliquez sur "Désinstaller"

## 🛠️ Développement

C'est la version desktop packagée. Pour le code source de développement :
[Repo original](https://github.com/Marouane-K/zabbix-topology)

## � Notes

- Application autonome : Python, Node.js et toutes les dépendances incluses
- Pas besoin d'installer des dépendances supplémentaires
- Utilise WebView2 de Windows (compatible Edge, Chrome non requis)

## 👨‍💻 Développeur

**Marouane KRIR**
- [LinkedIn](https://www.linkedin.com/in/marouane-krir/)
- [GitHub](https://github.com/Marouane-K)

## 📄 Licence

Projet développé dans le cadre du stage Transdev Rabat-Salé.
