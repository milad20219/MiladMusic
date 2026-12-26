#ifndef AppVersion
  #error AppVersion is required
#endif
#ifndef BuildDir
  #error BuildDir is required
#endif
#ifndef OutputPath
  #error OutputPath is required
#endif
#ifndef ArtifactName
  #error ArtifactName is required
#endif
#ifndef AppArch
  #define AppArch "x64"
#endif

[Setup]
AppId=MiladMusic
AppName=Milad Music
AppVersion={#AppVersion}
AppPublisher=Milad Music
AppPublisherURL=https://github.com/milad-music-app/MiladMusic
AppSupportURL=https://github.com/milad-music-app/MiladMusic/issues
DefaultDirName={userdesktop}\Milad Music
DefaultGroupName=Milad Music
DisableProgramGroupPage=yes
DisableDirPage=no
PrivilegesRequired=lowest
#if AppArch == "arm64"
ArchitecturesAllowed=arm64
ArchitecturesInstallIn64BitMode=arm64
#else
ArchitecturesAllowed=x64compatible
ArchitecturesInstallIn64BitMode=x64compatible
#endif
MinVersion=10.0.17763
OutputDir={#OutputPath}
OutputBaseFilename={#ArtifactName}-setup
SetupIconFile=..\runner\resources\app_icon.ico
UninstallDisplayIcon={app}\MiladMusic.exe
LicenseFile={#BuildDir}\LICENSE
Compression=lzma2
SolidCompression=yes
WizardStyle=modern
CloseApplications=yes
RestartApplications=no
SetupLogging=yes

[Languages]
Name: "english"; MessagesFile: "compiler:Default.isl"

[Tasks]
Name: "desktopicon"; Description: "{cm:CreateDesktopIcon}"; GroupDescription: "{cm:AdditionalIcons}"

[Files]
Source: "{#BuildDir}\*"; DestDir: "{app}"; Flags: ignoreversion recursesubdirs createallsubdirs

[Icons]
Name: "{group}\Milad Music"; Filename: "{app}\MiladMusic.exe"; WorkingDir: "{app}"; AppUserModelID: "MiladMusic"
Name: "{autodesktop}\Milad Music"; Filename: "{app}\MiladMusic.exe"; WorkingDir: "{app}"; AppUserModelID: "MiladMusic"; Tasks: desktopicon

[Run]
Filename: "{app}\MiladMusic.exe"; Description: "{cm:LaunchProgram,Milad Music}"; Flags: nowait postinstall

; Uninstall removes the installed program files plus everything MiladMusic.exe
; registers at runtime outside the install directory (Start menu link, app
; identity key, spotify: handler). User data (settings, playlist backups,
; WebView2 login profile, logs, temp profiles) is kept unless the user agrees in
; the uninstall dialog or passes /PURGE=1 to unins000.exe (silent default: keep).
; Cache folders the user moved to a custom location (MiladMusicCache) are never
; deleted automatically.

[Code]
function PurgeRequested: Boolean;
begin
  if ExpandConstant('{param:PURGE|}') <> '' then
    Result := ExpandConstant('{param:PURGE|0}') = '1'
  else if UninstallSilent then
    Result := False
  else
    Result := MsgBox('Also delete Milad Music settings, playlist backups, the login profile and logs?',
      mbConfirmation, MB_YESNO or MB_DEFBUTTON2) = IDYES;
end;

procedure DeleteTempFiles;
var
  Temp: String;
  Find: TFindRec;
begin
  Temp := GetEnv('TEMP');
  if Temp = '' then
    Exit;
  DeleteFile(Temp + '\flutify.log');
  DeleteFile(Temp + '\flutify.prev.log');
  DelTree(Temp + '\libCachedImageData', True, True, True);
  if FindFirst(Temp + '\flutify_backup_profile_*', Find) then
  begin
    try
      repeat
        if (Find.Attributes and FILE_ATTRIBUTE_DIRECTORY) <> 0 then
          DelTree(Temp + '\' + Find.Name, True, True, True);
      until not FindNext(Find);
    finally
      FindClose(Find);
    end;
  end;
end;

procedure PurgeUserData;
begin
  DelTree(ExpandConstant('{app}\MiladMusic.exe.WebView2'), True, True, True);
  DelTree(ExpandConstant('{userappdata}\Milad Music'), True, True, True);
  DelTree(ExpandConstant('{localappdata}\Milad Music'), True, True, True);
  DeleteTempFiles;
end;

// MiladMusic.exe writes these at every launch (windows/runner/media_identity.cpp,
// protocol_handler.cpp). They are not installer-managed, so remove them here;
// otherwise a dangling Start menu link and registry keys survive the uninstall.
procedure CurUninstallStepChanged(CurUninstallStep: TUninstallStep);
var
  Command, Previous: String;
begin
  if CurUninstallStep = usPostUninstall then
  begin
    // Remove {app} if it is now empty (covers reinstalls over a kept
    // directory where Inno Setup did not record {app} as newly created).
    RemoveDir(ExpandConstant('{app}'));
    Exit;
  end;
  if CurUninstallStep <> usUninstall then
    Exit;
  if RegQueryStringValue(HKCU, 'Software\Classes\spotify\shell\open\command', '', Command) and
     (Pos(Lowercase(ExpandConstant('{app}\MiladMusic.exe')), Lowercase(Command)) > 0) then
  begin
    if RegQueryStringValue(HKCU, 'Software\MiladMusic\Protocol', 'Previous', Previous) and
       (Previous <> '<none>') and (Previous <> '') then
      RegWriteStringValue(HKCU, 'Software\Classes\spotify\shell\open\command', '', Previous)
    else
      RegDeleteKeyIncludingSubkeys(HKCU, 'Software\Classes\spotify');
  end;
  RegDeleteKeyIncludingSubkeys(HKCU, 'Software\Classes\MiladMusic.SpotifyURI');
  RegDeleteValue(HKCU, 'Software\RegisteredApplications', 'Milad Music');
  RegDeleteKeyIncludingSubkeys(HKCU, 'Software\Classes\AppUserModelId\MiladMusic');
  RegDeleteKeyIncludingSubkeys(HKCU, 'Software\MiladMusic');
  DeleteFile(ExpandConstant('{userprograms}\Milad Music.lnk'));
  if PurgeRequested then
    PurgeUserData;
end;
