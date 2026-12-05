; TRANSMAP Zabbix Topology - Native Window Version
; Pour Windows 10 1809+ et Windows 11

#define MyAppName "TRANSMAP Zabbix Topology (Native)"
#define MyAppVersion "1.0.0"
#define MyAppPublisher "Marouane KRIR"
#define MyAppURL "https://github.com/Marouane-K/zabbix-topology-desktop"
#define MyAppExeName "TRANSMAP-Native.exe"

[Setup]
; Informations générales
AppId={{A5F1C2E3-4B5D-6E7F-8A9B-0C1D2E3F4A5B-NATIVE}}
AppName={#MyAppName}
AppVersion={#MyAppVersion}
AppPublisher={#MyAppPublisher}
AppPublisherURL={#MyAppURL}
AppSupportURL={#MyAppURL}
AppUpdatesURL={#MyAppURL}
DefaultDirName={autopf}\TRANSMAP-Native
DefaultGroupName=TRANSMAP
AllowNoIcons=yes
OutputDir=E:\Stage Transdev\zabbix-topology-desktop\installer_output
OutputBaseFilename=TRANSMAP-Native-Setup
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
; Copier tout le dossier TRANSMAP-Native
Source: "backend\dist\TRANSMAP-Native\*"; DestDir: "{app}"; Flags: ignoreversion recursesubdirs createallsubdirs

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
