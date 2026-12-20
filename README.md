

# Gorasul Compatibility Project
**0.1.0-beta — experimental community release (December 2026)**

An unofficial preservation utility for the English PC release of *Gorasul: The Legacy of the Dragon*. The goal is to make an existing installation usable on modern Windows, not to replace the original game or guarantee a bug-free campaign.

## Foreword

Hello party people. I want to give a small forward before getting into the gritty details. I am not a coder or a programmer, I'm a pretty dedicated father and gamer that just wanted to enjoy a title from my childhood. Back in the day, my underpowered machines would perform terribly. Crashes, hangs, freezes, etc. After trying a few times as an adult to download and play this game, it's been met with pretty substantial failure.

This project was created by me going back and forth with ChatGPT to try and implement fixes and compatibility issues. I think it took us two hours just to get all the cutscenes working as they should. Well, hopefully they all work. I can't dedicate myself to making sure every aspect of the game works *but* it is in a playable enough state that most people can get it running on Windows 11. You can get a copy of the 4 ISO's on the same page as the 1.06 English patch. Once installed, it will need to keep disc 1, but the rest can be put away or deleted. It functions by mounting the disc 1 ISO and unmounting it when the game closes to make it as unobtrusive as possible. Legally, we can't do a 100% cd bypass, but keeping a 600mb disc to run the game is a fair enough compromise.

I probably don't need to say this, but I'm not involved in programming circles. None of this was made with maliciousness, and I don't have the skillset to test ChatGPT code to tell you how any of it works, so if anything is weird or odd, feel free to make adjustments, or let me know or whatever that avenue looks like. I just want to play my classic game, and getting a playable state gave me enough push to make it available.

I will say, the game itself is a buggy mess. I had several unreltated crashes occur, and was pretty consistent to what I remembered from my childhood. It's not going to be perfect, but it is going to be pretty accurate to what was released. Save often!

Anyway, my kids are wanting me to go pick up the subway sandwiches I ordered so... I'll let the AI tell you what's what. Happy gaming! (I hope!)

## Before starting
- Supply your own authorized game installation or four English installation discs/images and the original English 1.06 update.
- The scripts run on Windows PowerShell 5.1. Back up the entire game folder, particularly `save`, before changing anything. Use a separate writable test installation.
- No game data, converted cinematics, disc images, executable replacements, third-party DLLs or official patch executables are distributed here.
- The official 1.06 executable's disc authentication was not resolved on our test system. The working private test used gorasul.exe (not gorasul_noov.exe) with CD1 mounted. No disc skipper was created; ejecting the disc after startup worked for several area transitions, combat, cinematics and a subsequent save; full campaign coverage remains unverified. This utility is **not** a standalone game or guarantee that the original executable will start. Full restoration now requires the exact independently supplied working executable (or a recognized already-installed copy). The applicator only imports a local copy with confirmation; it does not distribute executable replacements or modify disc authentication code. The official executable is supported in explicit asset-only mode.

## Required downloads

**Save time: leave supported ZIPs in your Downloads folder.** The compatibility installer automatically looks in your normal Windows Downloads folder for the original English 1.06 update ZIP or self-extracting archive and a recognized, locally supplied working-executable ZIP. Keep their original filenames. There is no need to first extract these archives or move them into the game directory.

The dgVoodoo2, DSOAL and FFmpeg downloads must still be **extracted** into dependency-named folders; those folders can stay in Downloads too. The compatibility package itself must be extracted before running its scripts. See the [dependency guide](dependencies/README.md) below for details. The new official-update Downloads search has not yet been verified on Windows.

Gather these dependencies before applying compatibility. **The tested English 1.06 working executable (NoCD-labelled build) is required for full restoration**, in addition to the original English 1.06 update.

| Dependency | Download page | What to select |
|---|---|---|
| Original English 1.06 update | [My Abandonware – Gorasul](https://www.myabandonware.com/game/gorasul-the-legacy-of-the-dragon-eor) (Extras → Patch) | **Update v.1.06.00 EN** (4 MB), the original update only; verify the hash below. |
| English 1.06 working executable (NoCD-labelled build) — **required for full restoration** | My Abandonware — source used during testing; not distributed by this project | The tested English 1.06 `gorasul.exe`, not the German or Spanish build. CD 1 is still required at launch. See the working-executable section below. |
| dgVoodoo2 | [Official v2.87.6 release](https://github.com/dege-diosg/dgVoodoo2/releases/tag/2.87.6) | Regular-use ZIP, `dgVoodoo2_87_6.zip`; use MS/x86 binaries. |
| DSOAL | [Upstream GitHub releases](https://github.com/kcat/dsoal/releases) | Windows x86/Win32 build with both dsound.dll and dsoal-aldrv.dll. |
| FFmpeg | [Windows release builds](https://www.gyan.dev/ffmpeg/builds/#release-builds) (linked by [FFmpeg](https://ffmpeg.org/download.html)) | Release essentials ZIP containing ffmpeg.exe and ffprobe.exe. |

The update source is the mirror used in the original test. Verify the **extracted original update archive**, `Update v1.06.00 (En).exe`, against the recorded SHA256 in [dependencies/README.md](dependencies/README.md) before using it. Do not confuse other executables, disc images or mini-images with the original 1.06 update. The precise DSOAL and FFmpeg build used in the original test was not recorded; newer builds require testing.

[Dependency placement and update verification instructions](dependencies/README.md).

## Required working executable for full restoration

The official 1.06 executable still failed with "Wrong disc inserted" during the fresh-install test. The original private test used a separately obtained working executable; the cinematic fix is verified against exactly that layout. The game executable is not in this package.

Keep an authorized, trusted local copy of the previously tested executable. The local working copy used during testing came from My Abandonware in an archive labelled NoCD; despite that name, the test still needed CD1 mounted. Leave a locally supplied ZIP or extracted NoCD/WorkingExecutable folder in the game directory, package directory, `dependencies/` or Downloads, or specify its path when prompted. The launcher inspects ZIP entries without running or unpacking unrelated files. The original 1.06 update and the working executable are separate items. The launcher recognizes only the recorded working hashes; it shows the source and hash, asks for confirmation, backs up the official executable, then imports the local copy. If the known working copy is already installed, no replacement is needed. No external executable is downloaded by the applicator. The recommended approach is to let the compatibility installer import your authorized local executable: it handles the replacement and preserves the original backup automatically. If you already have the exact tested build installed, simply run the compatibility installer; it recognizes that build without replacing it.

If you only want converted assets and wrappers without replacing the official executable, use the explicit `-AssetOnly` option documented in [INSTALL.md](INSTALL.md). That mode is not a complete launch or playback solution.

## Quick start
Read [INSTALL.md](INSTALL.md). If your game already runs, skip the installer staging step.

1. Mount all four original English discs and double-click Start-Install.cmd (or skip if already installed).
2. Leave the downloaded English 1.06 update ZIP and recognized local working-executable ZIP in Downloads; the launcher searches there automatically. Alternatively, put the update ZIP, its original self-extracting EXE, or the extracted update folder in the installed Gorasul folder, beside Apply-Compatibility.cmd, or in dependencies/Update106. Keep extracted patch files in their own update subfolder, not loose in the game root. Download and extract the wrappers and FFmpeg using the [dependency setup instructions](dependencies/README.md).
3. Double-click Apply-Compatibility.cmd. For the tested retail build it checks, extracts and installs the local original 1.06 update with confirmation and backups before applying any compatibility changes. If missing, it prints the download URL and instructions. Already recognized updated builds skip the update. Full restoration then verifies or imports the user-supplied working executable before proceeding; if unavailable it stops rather than claiming a working game. It automatically locates complete extracted dgVoodoo2, DSOAL and FFmpeg bundles in dependency-named folders under the game, package, dependencies or Downloads directories (or FFmpeg on PATH), imports the x86 wrappers, applies the profile, and runs the menu and cinematic scripts. If multiple complete bundles are found, it asks you to choose; if missing, it provides the download link and prompts for a path.
4. Launch gorasul.exe with CD1 mounted. Test at normal game speed and avoid Alt+Tab during startup.

## Graphics settings and watermark

During interactive compatibility setup, choose **2x** (recommended) or **4x** (enhanced with 8x antialiasing) and whether to hide the dgVoodoo watermark. Press Enter at both prompts to retain the original 2x, watermark-visible defaults.

Already installed? Close the game and double-click **Configure-Graphics.cmd**. Choose Keep current to change only the watermark, or select a bundled preset to reset graphics settings. The tool saves the old configuration first and does not reinstall wrappers, touch saves, alter executables or reconvert videos. The new configurator is awaiting Windows testing. See [INSTALL.md](INSTALL.md) for command-line and rollback instructions.

## Optional one-click Play Gorasul shortcut

After applying compatibility, run **Setup-PlayShortcut.cmd** (or accept the optional shortcut offer at the end of interactive setup). No reinstall or repeat conversion is needed. Select the installed game folder and your original English CD 1 ISO once. You can keep the ISO on a secondary drive or connected USB drive; it is never copied by the launcher. The desktop shortcut mounts the image using Windows, verifies the expected CD 1 volume, starts the installed game, and ejects only an image it mounted when the game exits. A disc already mounted by the user is left alone. If the ISO moves, the launcher asks for its new location. Keep the original media available.

The launcher leaves the disc mounted during gameplay for reliability. It is not a No-CD patch and does not alter authentication or game files. Normal successful launches have no setup prompts. The new shortcut requires Windows testing; direct launch with a mounted CD 1 remains a fallback. See [INSTALL.md](INSTALL.md) for cleanup and troubleshooting.

## Test results and caveats

| Component | Result on the original test PC |
|---|---|
| Disc installer | Manual source merge and MSI media-label correction worked; fresh installation and automatic compatibility application completed on the test PC. |
| Graphics | dgVoodoo2 stretched fullscreen, 2x and 4x resolution profiles worked; disable Bilinear DD/CPU operations to avoid broken fonts. |
| Audio | Multiple combat encounters and spellcasting succeeded with DSOAL; stability not guaranteed. |
| Menu videos | Local IV50-to-MJPEG conversion restored the animated background and removed cursor trails. |
| Cinematics | Tolip playback restored using a tested playback-mode change; 31 extra AVI files installed; one additional startup video became visible. |
| Gameplay | Character creation, compendium, save/load, transitions and several levels worked. |
| Banishment | One large-demon crash at 3x speed; subsequent attempts at both 1x and 3x worked; cause unknown. |
| Full campaign | Not tested. |

The playback-mode change was validated only against the exact executable already used on the test PC, not the protected official executable. The public script refuses unsupported builds. It does not patch disc-authentication code; optional import of a user-supplied working executable may change authentication behavior relative to the original. Video conversion alone does not guarantee all map cinematics will launch.

See [KNOWN-ISSUES.md](KNOWN-ISSUES.md) before reporting a problem. Community reports are welcome; there is no promise to fix every original gameplay defect.

## Contributing and continuing development

See [DEVELOPER-GUIDE.md](DEVELOPER-GUIDE.md) for the project structure, design decisions, technical history and maintenance boundaries, and [TEST-PLAN.md](TEST-PLAN.md) for a clean-install regression checklist. Community testing is welcome. The original project scripts and documentation are available under the [MIT License](LICENSE). Original game content and third-party components are not covered by this license.

## Reporting bugs
Open a GitHub issue using the provided template. Describe the exact encounter and whether the fault repeats at 1x speed. Do not upload proprietary assets, game executables or full-memory crash dumps publicly. Text debugger reports can include personal paths: redact them first.

Gorasul and its original content belong to their respective rights holders. This independent compatibility effort is not affiliated with the original developers, publishers, or wrapper maintainers.
