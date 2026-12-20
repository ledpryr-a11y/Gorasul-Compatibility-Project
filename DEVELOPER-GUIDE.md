# Developer guide / project handoff

**Gorasul Compatibility Project 0.1.0-beta — 20 December 2026**

## Purpose and boundaries

This community project makes existing authorized English PC installations of Gorasul: The Legacy of the Dragon more practical on modern Windows. It is an installer/compatibility utility, not a remake, standalone game, executable distribution, or an engine rewrite. Original game content and third-party tools are supplied independently by users. Preserve the source discs, installed resource archives and saves. Do not distribute original or converted game assets, game executables, CD images, third-party DLLs or private diagnostic captures in the repository.

The official English 1.06 executable did not accept the mounted disc images on the test PC. Full restoration was demonstrated with a matching separately supplied working executable; the official executable remains explicitly asset-only with no launch guarantee. The utility does not implement a disc-authentication bypass. Its optional shortcut mounts the user's original CD 1 ISO. The project's original scripts and documentation are MIT licensed; see LICENSE. Retain applicable upstream notices and respect third-party rights. The license does not cover original game content or third-party tools.

## Feature inventory and status

| Feature | Implementation | Evidence / limitations |
|---|---|---|
| Four-disc installation staging | Detect labelled mounted discs irrespective of drive letter; merge and check source files; modify a copy of the MSI media table; open the installer. | Manual and fresh automated install demonstrated on one PC; other editions/labels unverified. Existing installations are detected rather than silently entering maintenance mode. |
| English 1.06 update | Locate local extracted update or supported original archives (including Downloads), verify hashes, stage and back up originals, overlay files preserving paths. | Extracted update verified on PC; not every archive/extraction route individually tested. |
| Local working-executable identification | Recognize tested hashes, optionally locate matching user-supplied ZIP/folders and import with confirmation and backup. | Fresh install succeeded. No game executable bundled or downloaded automatically. A hash match identifies the tested file; it is not a guarantee of safety. |
| Dependency discovery | Locate complete dgVoodoo2/DSOAL x86 bundles and FFmpeg, including nested named folders; avoid installed/backup DLLs; offer choice if ambiguous. | Combined run completed on test PC; other folder layouts and versions need testing. |
| Graphics | dgVoodoo2 DirectDraw compatibility; supplied 2x baseline and optional reconstructed 4x/8x profile with stretched fullscreen. | Both profiles worked in testing; not native widescreen or replacement artwork. Bilinear DD/CPU operations disabled to preserve readable fonts. |
| Audio | DSOAL x86 DirectSound wrapper. | Early combat stability improved in testing; cause of earlier crashes not conclusively proven. |
| Animated menu | Convert user-supplied legacy AVI files to MJPEG with FFmpeg, verify and back up originals. | Animated menu and cursor behavior improved; startup focus bugs remain. |
| Other cinematics | Extract indexed embedded AVI resources locally from RSC archives, convert, install loose videos; use a hash-guarded playback-mode compatibility change for the tested build. | 31 additional files installed in original batch; extra startup movie and natural Tolip cinematic verified. Other cinematics require testing. Original RSC archives remain unchanged. |
| Safe installation / rollback | Explicit confirmations, version checks, independent backup/manifest directories, failure reporting. | Not a single all-or-nothing installation transaction. A partial failure may require selective rollback; follow INSTALL.md. |
| One-click Play Gorasul shortcut | Install launcher in separate game subfolder, remember ISO path, mount and verify CD 1, run game in correct working directory, unmount only its own mount on exit. | Source and package checks passed; Windows execution pending. No ISO copied. External/removable storage supported in design. |
| Community support | README, installation and rollback instructions, known issues, changelog, regression checklist and issue template. | No full campaign playthrough or broad hardware coverage. |

## Project layout

- `Start-Install.cmd` — entry point for staging and launching the installer.
- `Apply-Compatibility.cmd` — interactive compatibility setup.
- `Configure-Graphics.cmd` / `scripts/Configure-Graphics.ps1` — edit the installed dgVoodoo.conf independently; optionally reset to a preset; back up previous configuration. `scripts/Graphics-Options.ps1` is the shared section-aware watermark helper. Windows validation pending.
- `Setup-PlayShortcut.cmd` — independent, optional launcher setup without rerunning compatibility.
- `scripts/Prepare-InstallSource.ps1` — detects discs 1–4, merges their source trees, validates required archives, adjusts MSI media metadata in a new copy and records source results.
- `scripts/Find-OfficialUpdate.ps1`, `Apply-OfficialUpdate.ps1` — find/stage official update, check expected executable/data and overlay with backups.
- `scripts/Import-WorkingExecutable.ps1` — local version matching/import; refuses unexpected builds.
- `scripts/Apply-Compatibility.ps1` — orchestrates version preflight, bundle discovery, wrapper installation, graphics profile and video restoration. Offers optional shortcut after successful interactive setup.
- `scripts/Restore-MenuVideos.ps1` — verifies and converts the two loose menu AVI resources.
- `scripts/Restore-Cinematics.ps1` — known English RSC index readers, bounds checks, conversion staging, report and guarded playback-mode change. Existing compatible loose videos are preserved; the archives are not rewritten.
- `scripts/Setup-PlayShortcut.ps1`, `Play-Gorasul.ps1` — Windows shortcut, remembered media path, temporary mount ownership and cleanup.
- `profiles/` — dgVoodoo configurations; `dependencies/README.md` — separate download/source and placement instructions.
- `.github/ISSUE_TEMPLATE/compatibility.md` — public reports without original game files or private dumps.

The scripts target Windows PowerShell 5.1. The project has no custom game engine, compiled replacement binary, bundled codecs, or mandatory background service.

## Technical history: what worked and what didn't

1. **Installation:** the original multi-CD installer encountered a media-label mismatch (MSI error 2835 was secondary). Combining uncompressed source trees and changing only the copied MSI's Media table solved the disc-swap blocker. Preserve all 36 map archives (00–35), stuff, stuff2, and wavstuff archives; CD 1 is authoritative for its identifier. Do not edit original media. The initial staged install failed with error 1308 when that identifier was missing; restoring the original fixed it.
2. **Update:** launching the original update archive without correctly overlaying its extracted files did not update the executable. The current process verifies the resulting executable and preserves archive directory layout, not just the apparent version string.
3. **Graphics:** early DirectDraw trials showed black menu background, cursor trails, resizing/stutter or invisible forced-windowed game. XP compatibility and raw RGB video conversion did not fix the black menu alone. dgVoodoo fullscreen stretching, the 2x baseline and MJPEG conversion together produced a functioning animated menu. A higher-resolution profile was viable, but forcing bilinear 2D operations damaged fonts. Fake fullscreen did not materially improve Alt+Tab on the test machine.
4. **Audio:** combat unpause and spellcasting initially crashed, including a guard-page violation and an access violation. Earlier crash-dump evidence suggested a sound-buffer lifetime/duplication issue, but did not establish causality. DSOAL improved observed combat operation; do not label the engine permanently repaired.
5. **Video discovery:** the installed rsc folder appeared to contain only two loose AVI videos; many additional Indeo5 AVI streams were embedded in map and shared RSC archives. Their resource names and index records were identified locally. Conversion made the videos playable externally, but simply copying a renamed Tolip AVI into rsc did not initially invoke it. Appending a converted movie to a map archive and adjusting its index also did not fix invocation; that experiment was reverted. Changing lostsouls.ini was not a solution. Testing the converted Tolip clip through the working Intro entry demonstrated that the video itself could play. The eventual narrow playback-mode compatibility change enabled the intended menu entry and natural area-transition cinematic. Preserve the original names and archive hierarchy, and do not distribute extracted clips.
6. **Disc use:** comparative Procmon captures showed the tested build reads CD 1's identifier at startup before opening local configuration and RSC archives. Without a disc it reports "No Gorasul CD present!" The original official executable instead rejected the mounted media. Startup with CD 1 and later ejection enabled tower loading, overworld movement, random encounter combat, Tolip entry/cinematic, exploration and a subsequent save. Full-campaign behavior remains unknown. No disc-verification changes are part of this project.
7. **Stability:** intermittent cursor trails on focus change, startup mouse freeze, save errors 7004/8005 and large-demon Banishment failure were observed. The latter was not reproducible on subsequent attempts at both 1x and 3x. Treat these as observations, not blanket conclusions that every fault is inherited or caused by the compatibility package. See KNOWN-ISSUES.md.

## Maintenance and safety invariants

- Work on a disposable installation with original media and saves backed up, never the only working copy.
- Keep supported build identifiers explicit. Do not generalize fixed offsets, archive structure or English filename mappings to unknown editions.
- Do not modify disc authentication, game content, archive layouts or system-wide DLLs/codec registration. Do not automate fetching executable replacements.
- Preserve original file backups before replacement; verify expected signatures/size/hash and outputs before committing changes.
- Prefer testing the narrower script before rebuilding the complete workflow. Document whether a success was manual, automated or only source-checked.
- Avoid transferring personal paths, save files, full-memory dumps, screenshots containing private information, original or converted assets and wrapper binaries to public issues.
- Use dependency source links rather than bundling external binaries. Check version and licensing if distribution plans change.

## Next opportunities

1. Test the optional shortcut on Windows, including first launch, normal exit, already mounted CD 1, external storage, missing ISO, wrong image, and interrupted cleanup.
2. Test on a second Windows PC and establish a clean-install walkthrough independent of existing registry state.
3. Test supported ZIP/SFX update discovery and dependency folder combinations, including retry/error handling.
4. Verify more in-game cinematics, audio, character/weapon screens, manual saves and long sessions at 1x.
5. Improve crash reporting and reproduce individual issues without speedhacks or focus switching. Keep defective saves private if useful for local diagnosis.
6. Consider adding non-destructive automated validation and PowerShell tests. Do not promise a bug-free engine or a complete campaign.

See TEST-PLAN.md for the acceptance checklist. See KNOWN-ISSUES.md for player-facing workarounds and RELEASE-NOTES.md for release boundaries.
