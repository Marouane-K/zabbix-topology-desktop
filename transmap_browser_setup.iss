; TRANSMAP Zabbix Topology - Browser Version
; Pour Windows 10 (toutes versions) et anciens

#define MyAppName "TRANSMAP Zabbix Topology (Browser)"
#define MyAppVersion "1.0.0"
#define MyAppPublisher "Marouane KRIR"
#define MyAppURL "https://github.com/Marouane-K/zabbix-topology-desktop"
#define MyAppExeName "TRANSMAP-Browser.exe"

[Setup]
; Informations générales
AppId={{A5F1C2E3-4B5D-6E7F-8A9B-0C1D2E3F4A5B-BROWSER}}
AppName={#MyAppName}
AppVersion={#MyAppVersion}
AppPublisher={#MyAppPublisher}
AppPublisherURL={#MyAppURL}
AppSupportURL={#MyAppURL}
AppUpdatesURL={#MyAppURL}
DefaultDirName={autopf}\TRANSMAP-Browser
DefaultGroupName=TRANSMAP
AllowNoIcons=yes
OutputDir=E:\Stage Transdev\zabbix-topology-desktop\installer_output
OutputBaseFilename=TRANSMAP-Browser-Setup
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
; Copier tout le dossier TRANSMAP-Browser
Source: "backend\dist\TRANSMAP-Browser\*"; DestDir: "{app}"; Flags: ignoreversion recursesubdirs createallsubdirs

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
