# Installation guide

Use **Windows PowerShell 5.1**, not a command prompt. Unzip this release, open PowerShell in the unzipped directory, and customize all example paths. If scripts are blocked, review them first and use a process-only execution-policy override, e.g. `powershell.exe -NoProfile -ExecutionPolicy Bypass`; do not change machine-wide security settings. No script requires administrator privileges except if Windows Installer itself requests them.

## 1. Original four-disc installation (optional)

The original installation failed on our PC because the mounted disc labels did not match the MSI Media table. Our manual solution merged all four disc source trees and cleared the label/prompt fields in a *copy* of that MSI. The following new helper automates that workflow conservatively; a fresh installation was subsequently completed on the test PC. Other systems remain unverified.

Mount all four English discs. Double-click **Start-Install.cmd** to detect their volume labels, prepare a new source on the Desktop (Gorasul-InstallSource), and launch Windows Installer. You do not need to know the drive letters. The launcher does not mount images, overwrite an existing source folder, or automate legacy DirectX installation. If its default source folder already exists, a fresh timestamped folder is selected automatically.

To verify automatic detection without copying files or installing:

```powershell
.\scripts\Prepare-InstallSource.ps1 -DetectOnly
```

To prepare the source without opening Windows Installer, optionally customizing its location:

```powershell
.\scripts\Prepare-InstallSource.ps1 -Destination C:\GorasulFix\Source
```

If your disc images have unusual labels or you extracted them to folders, manually specify all four source paths in CD order:

```powershell
.\scripts\Prepare-InstallSource.ps1 -Disc1 C:\Discs\CD1 -Disc2 C:\Discs\CD2 -Disc3 C:\Discs\CD3 -Disc4 C:\Discs\CD4 -Destination C:\GorasulFix\Source
```

An explicitly specified destination must not already exist. The helper expects the standard English layout and preserves CD1's GVDFILEID. Missing or duplicate labeled discs, unexpected duplicate files, missing map archives, or MSI layout mismatches stop processing. The resulting source is incomplete if the script fails; use a new staging folder when retrying. Keep the original discs unchanged.

If you prepared the source without the launcher, run the copied MSI:

```powershell
msiexec.exe /i "C:\GorasulFix\Source\gorasul-fixed.msi" /L*V "C:\GorasulFix\installation.log"
```

If a previous installation is registered, the launcher stops instead of entering maintenance mode. Back up your game and saves before uninstalling through Windows Settings, or use the compatibility launcher on the existing install. Choose Full installation and a writable game directory, e.g. C:\GorasulFix\Game. Decline old DirectX installation. The original manual workaround was tested; report any differences in this new helper.

## 2. Official update

Use the [dependency download instructions](dependencies/README.md) to obtain the original English v1.06 update. Leave the downloaded ZIP or original self-extracting EXE in your normal Windows Downloads folder, or put it (or an extracted update folder) in the installed Gorasul folder, beside Apply-Compatibility.cmd, or in dependencies/Update106. The automatic Downloads search is new and awaiting Windows testing. Keep an extracted patch in its own update subfolder (for example Update v1.06.00 (En)). When the tested retail executable is detected, the compatibility launcher discovers and verifies the local update, extracts if necessary (7-Zip if available; otherwise a confirmed original extraction dialog), then offers to copy the update into the installed game with backups. If missing it prints the download URL and instructions. Already recognized updated executables skip this step. Unknown executable builds are not automatically overwritten.

The original update is a self-extracting archive, not a full installer. For manual installation, extract into a separate folder, then copy its contents into the actual installed game folder: merge rsc, replace gorasul.exe and gorasul_noov.exe, and copy Gorasul_V1.06e.rtf. Do not copy to the compatibility package. Performing extraction alone is insufficient. Back up the installed game first and retain the updater's folder structure. Known original EN update archive SHA256:

`25e3c32c662797285d41631a42951a954e653c76d47c3b547303c87e00c5900e`

Official updated gorasul.exe SHA256:
`fd52ea224545638e24c16dc85fdf2ab6ed1c4f54d1188a542b0c8f0459d8c713`

Check via `Get-FileHash -Algorithm SHA256 C:\GorasulFix\Game\gorasul.exe`. If the official updater cannot directly apply its extracted content, the optional Apply-OfficialUpdate.ps1 helper can overlay a separately extracted original update folder. Choose the folder directly containing the official updated gorasul.exe and its companion resource paths; review the printed list and confirm. It verifies the known executable hash, backs up files and refuses unexpected save/temp paths. It does not acquire or execute the update archive and the new helper is untested on Windows.

```powershell
.\scripts\Apply-OfficialUpdate.ps1 -UpdateDirectory C:\GorasulFix\Update106 -GameDirectory C:\GorasulFix\Game
```
 If you cannot launch due to original disc authentication, this package does not resolve that problem. Do not replace the executable with unknown downloads for the sake of this guide.

## 3. One-step post-install compatibility setup

**Full restoration requires the recognized working executable.** A fresh official English 1.06 install still failed disc authentication on our test PC. The original working game used a separately obtained executable, which is not distributed here. Leave your authorized, trusted local copy as a ZIP or extracted NoCD/WorkingExecutable folder under the game, package, package dependencies, or user Downloads directory. Alternatively, provide the exact local EXE, ZIP, or folder when prompted. The launcher examines the expected executable entry in a ZIP without running the archive or copying other entries. The launcher checks the known SHA256 values, asks before importing, and retains the original official 1.06 in a WorkingExecutableBackup folder. Only gorasul.exe is imported; noov and authentication code are not modified by our patcher. Detection alone does not prove safety or grant redistribution permission.

If no working copy is recognized, the default full installation stops before applying wrapper or cinematic changes. An existing known working build needs no import. For users who deliberately want to retain their official executable and only restore assets/wrappers, from the extracted package root run:

```powershell
.\scripts\Apply-Compatibility.ps1 -AssetOnly -Interactive
```

Asset-only mode is not a verified launch solution. It does not import or patch the executable.

Before running the launcher, obtain the upstream wrapper and FFmpeg files described in the [dependency checklist](dependencies/README.md). Double-click **Apply-Compatibility.cmd**. The launcher reads the registered game path and lets you correct it. Press Enter for the displayed default, or enter the full absolute path to the folder containing gorasul.exe. It prints the selected folder before checking the executable. If no executable is found, verify the game was actually installed; the extracted compatibility ZIP and merged disc source are not installed games. It first checks the executable and offers the original update for the tested retail build if needed. It then searches dependency-named extracted folders under the game, package, dependencies and user Downloads directories, identifies complete x86 wrapper bundles, and prompts only if multiple or no bundles are found. FFmpeg on PATH is accepted. It imports the 32-bit wrappers, offers the 2x/4x graphics profile and watermark choices (default: 2x, watermark visible), backs up overwritten files, converts both menu videos and restores the archive cinematics. If the exact tested executable hash is present, it also applies the guarded video-mode patch; otherwise explicit asset-only mode receives asset conversion only. The cinematic code changes do not alter disc authentication; a locally imported working copy may behave differently from the official executable.

For a custom folder or 4x profile (PowerShell):

```powershell
.\scripts\Apply-Compatibility.ps1 -GameDirectory C:\GorasulFix\Game -GraphicsDirectory C:\Tools\dgVoodoo\MS\x86 -AudioDirectory C:\Tools\DSOAL\x86 -FFmpegDirectory C:\Tools\ffmpeg\bin -Profile 4x -Watermark Off
```

The unified workflow, including local working-executable import, completed on the test PC. Other systems remain unverified. If it stops partway through, check the wrapper backup and each video script's independent backup; already completed steps are not globally rolled back. The following sections describe the original manual workflow if necessary.

### Change graphics settings after installation

With Gorasul closed, double-click **Configure-Graphics.cmd** and select the installed game folder. Keep current preserves the existing configuration except for the selected DirectX watermark setting. Choosing 2x or 4x instead restores the whole corresponding bundled profile, so other custom graphics settings will be reset; the watermark stays unchanged unless explicitly selected.

For a watermark-only change from Windows PowerShell:

```powershell
.\scripts\Configure-Graphics.ps1 -GameDirectory C:\GorasulFix\Game -Watermark Off
```

Use `-Watermark On` to show it again, or add `-Profile 4x` (or `2x`) to apply a preset. The tool changes only the game's local dgVoodoo.conf, not global settings, DLLs, video files or saves. When changed, it keeps the original as dgVoodoo.conf.backup-* in the game folder; restore that backup as dgVoodoo.conf with the game closed to undo. Missing or ambiguous DirectX watermark settings are rejected rather than guessed. The new prompts and standalone configurator have not yet been tested on Windows.

### Manual graphics and audio setup

Close the game. Back up existing DLLs and configuration before copying any files.

From dgVoodoo2 2.87.6, copy the MS/x86 DDraw.dll and D3DImm.dll beside gorasul.exe. The test setup also contained the x86 D3D8.dll and D3D9.dll. Do not stack DirectDraw wrappers. Copy `profiles/dgVoodoo-2x.conf` to the game folder as `dgVoodoo.conf`. Use 2x initially. The alternate 4x profile reconstructs the documented 4x/8x settings from screenshots, not an exact export of the enhanced profile. Both intentionally disable Bilinear2DOperations.

From a trusted DSOAL x86 release, copy dsound.dll and dsoal-aldrv.dll beside gorasul.exe. Keep these separate from graphics DLLs. Record their release and SHA256 for bug reports. Do not change Windows system DLLs or registry settings.

## 4. Menu video restoration

Confirm ffmpeg and ffprobe are accessible in the shell. On the English installation, the loose original files should exist in the game's rsc directory.

```powershell
.\scripts\Restore-MenuVideos.ps1 -GameDirectory C:\GorasulFix\Game
```

The helper converts the two original Indeo5 videos to MJPEG at quality 2, preserving dimensions and cadence. It checks codec, dimensions, frame count and frame rate before replacing the originals. Already-MJPEG files are left alone. The original files are saved in the new MenuVideos timestamp folder.

## 5. Cinematic restoration

```powershell
.\scripts\Restore-Cinematics.ps1 -GameDirectory C:\GorasulFix\Game
```

This makes compatible loose AVI files from known index entries in the installed RSC archives. It does not alter archives. Existing loose files are preserved. The known-working Intro is left alone. Read report.csv in the new CinematicBatch folder to find unresolved or skipped entries. FFmpeg can report a damaged Indeo frame; successful conversion does not prove the entire clip decodes faithfully.

**Advanced optional playback-mode compatibility:** the successful private testing used a specific already-running executable build. On that exact known build, the script also supports the `-PatchPlaybackMode` switch. It verifies the complete SHA256 before editing nine documented cinematic mode arguments and verifies the resulting SHA256 before replacing the file. It will reject the official protected 1.06 executable because its byte layout is different. No executable is included. The change affects video mode only, not disc verification. If you do not already have a compatible executable, keep this switch off; unpatched map cinematic calls may remain broken. Support for other executable builds is future work.

## 6. Rollback

Close both game executables. The simplest reliable rollback is to restore your full pre-install backup. For selective video rollback, restore the two originals from the MenuVideos folder; remove only the loose AVIs listed in the specific CinematicBatch folder's installed-videos.txt (only if they have not been subsequently edited), and restore gorasul.exe.before-batch if that backup exists. Do not delete archives or savegames. Restore the original official executable from the appropriate WorkingExecutableBackup folder if a working copy was imported. Restore overwritten wrapper DLLs/configuration from CompatibilityBackup using wrapper-manifest.csv: Existed=True files have originals in the backup; Existed=False files may be removed if unchanged since installation. If the scripts failed, check the log first; do not assume partial staging was successful.

## 7. First launch test

Launch gorasul.exe with CD1 mounted. gorasul_noov.exe failed on the original test PC. No disc-skip fix is included.

Do not Alt+Tab while startup movies play. Test menu background, Intro, Tolip when unlocked, character creation, audio, movement, save/load, transitions and a few combat encounters. Treat other cinematics and long sessions as unverified. Save often and report reproducible errors.

## 8. Optional Play Gorasul desktop shortcut

Run Setup-PlayShortcut.cmd independently or accept the optional shortcut prompt after interactive compatibility setup. Select the installed game directory and original English CD 1 ISO. The setup installs an independent launcher under GorasulCompatibilityLauncher in the game directory and creates a desktop shortcut; it does not edit the executable, data archives, or saves. It remembers the ISO's absolute path in launcher.json. A connected removable drive is supported; if Windows changes its drive letter or you move the ISO, the next launch asks for its location again. For a different existing ISO or incorrect selection, rerun shortcut setup and choose a different file.

On launch, an existing correctly labelled original CD 1 is reused and never ejected by the launcher. Otherwise, Windows mounts the chosen ISO, checks the expected CD 1 volume and its original identifier file, and starts the game normally. It keeps the ISO mounted until the game exits, then ejects that image only if the launcher mounted it. You can always launch gorasul.exe directly with CD 1 mounted instead. If Windows fails to mount or eject, check last-launch.log in the launcher directory; manually eject after confirming the game has exited. Abruptly terminating the launcher or shutting down may prevent automatic cleanup. If Windows requires a privilege or the game is installed in a read-only directory, use a writable installation and normal Windows media-mounting permissions; do not disable security settings.

To remove the shortcut, delete the Play Gorasul shortcut you created and the GorasulCompatibilityLauncher folder after closing the game. Keep the original ISO and game backups. This optional launcher is new and not yet tested on Windows.
