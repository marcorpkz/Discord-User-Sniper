; Inno Setup — instalador do Discord Sniper 45s
; Compile com: ISCC.exe /DMyVersion=1.0.5 installer.iss
; (o executavel portatil dist\Discord Sniper 45s.exe precisa existir — rode build.bat antes)

#define MyAppName "Discord Sniper 45s"
#ifndef MyVersion
  #define MyVersion "0.0.0"
#endif
#define MyAppExe "Discord Sniper 45s.exe"
#define MyPublisher "45s"
#define MyURL "https://github.com/marcorpkz/Discord-User-Sniper"

[Setup]
AppId={{A2F1C9D4-7B3E-4A1C-9D2F-1E5B7C3A9F04}
AppName={#MyAppName}
AppVersion={#MyVersion}
AppPublisher={#MyPublisher}
AppPublisherURL={#MyURL}
DefaultDirName={autopf}\{#MyAppName}
DefaultGroupName={#MyAppName}
DisableProgramGroupPage=yes
PrivilegesRequired=lowest
PrivilegesRequiredOverridesAllowed=dialog
OutputDir=dist
OutputBaseFilename=Discord Sniper 45s Setup
SetupIconFile=assets\icon.ico
UninstallDisplayIcon={app}\{#MyAppExe}
UninstallDisplayName={#MyAppName}
Compression=lzma2
SolidCompression=yes
WizardStyle=modern
ArchitecturesInstallIn64BitMode=x64compatible

[Languages]
Name: "brazilianportuguese"; MessagesFile: "compiler:Languages\BrazilianPortuguese.isl"
Name: "english"; MessagesFile: "compiler:Default.isl"

[Tasks]
Name: "desktopicon"; Description: "{cm:CreateDesktopIcon}"; GroupDescription: "{cm:AdditionalIcons}"; Flags: checkedonce

[Files]
Source: "dist\Discord Sniper 45s.exe"; DestDir: "{app}"; Flags: ignoreversion

[Icons]
Name: "{group}\{#MyAppName}"; Filename: "{app}\{#MyAppExe}"
Name: "{group}\{cm:UninstallProgram,{#MyAppName}}"; Filename: "{uninstallexe}"
Name: "{autodesktop}\{#MyAppName}"; Filename: "{app}\{#MyAppExe}"; Tasks: desktopicon

[Run]
Filename: "{app}\{#MyAppExe}"; Description: "{cm:LaunchProgram,{#MyAppName}}"; Flags: nowait postinstall skipifsilent
