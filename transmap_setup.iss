; TRANSMAP Zabbix Topology - Inno Setup Installer Script
; Pour Windows

#define MyAppName "TRANSMAP Zabbix Topology"
#define MyAppVersion "1.0.0"
#define MyAppPublisher "Marouane KRIR"
#define MyAppURL "https://github.com/Marouane-K/zabbix-topology"
#define MyAppExeName "TRANSMAP.exe"

[Setup]
; Informations générales
AppId={{A5F1C2E3-4B5D-6E7F-8A9B-0C1D2E3F4A5B}
AppName={#MyAppName}
AppVersion={#MyAppVersion}
AppPublisher={#MyAppPublisher}
AppPublisherURL={#MyAppURL}
AppSupportURL={#MyAppURL}
AppUpdatesURL={#MyAppURL}
DefaultDirName={autopf}\TRANSMAP
DefaultGroupName=TRANSMAP
AllowNoIcons=yes
OutputDir=E:\Stage Transdev\zabbix-topology-desktop\installer_output
OutputBaseFilename=TRANSMAP-Setup
Compression=lzma
SolidCompression=yes
WizardStyle=modern
WizardSmallImageFile=logo.bmp
SetupIconFile=logo.ico

; Permissions (pour Windows moderne)
PrivilegesRequired=lowest

[Languages]
Name: "french"; MessagesFile: "compiler:Languages\French.isl"

[Tasks]
Name: "desktopicon"; Description: "{cm:CreateDesktopIcon}"; GroupDescription: "{cm:AdditionalIcons}"

[Files]
; Copier tout le dossier TRANSMAP
Source: "backend\dist\TRANSMAP\*"; DestDir: "{app}"; Flags: ignoreversion recursesubdirs createallsubdirs

[Icons]
; Raccourci sur le bureau
Name: "{autodesktop}\{#MyAppName}"; Filename: "{app}\{#MyAppExeName}"; IconFilename: "{app}\logo.ico"; Tasks: desktopicon
; Raccourci dans le menu Démarrer
Name: "{group}\{#MyAppName}"; Filename: "{app}\{#MyAppExeName}"; IconFilename: "{app}\logo.ico"
; Raccourci pour la désinstallation
Name: "{group}\{cm:UninstallProgram,{#MyAppName}}"; Filename: "{uninstallexe}"

[Run]
; Lancer l'application après l'installation
Filename: "{app}\{#MyAppExeName}"; Description: "{cm:LaunchProgram,{#StringChange(MyAppName, '&', '&&')}}"; Flags: nowait postinstall skipifsilent

[UninstallDelete]
; Supprimer tous les fichiers lors de la désinstallation
Type: filesandordirs; Name: "{app}"
