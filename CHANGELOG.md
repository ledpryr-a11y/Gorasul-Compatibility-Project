# Changelog

## 0.1.0-beta
- Documented which downloads can remain ZIPs and added the normal Downloads directory to the original English 1.06 update search. Other dependency searches are unchanged. Windows regression test pending.
- Public beta source release under the MIT License (original scripts and documentation only).
- Interactive graphics setup now offers 2x/4x presets and the option to hide the DirectX dgVoodoo watermark; standalone Configure-Graphics changes settings later with a backup and no reinstall. Existing defaults preserved. Windows test pending.
- Added maintainer handoff, regression checklist, feature status, development history and a reserved README foreword. Documentation only.
- Optional Play Gorasul shortcut remembers the original CD 1 ISO location, mounts it on launch, and ejects only its own mount at game exit. No authentication patch or media copy; Windows test pending.
- Documented startup mouse freeze, save errors 7004 and 8005, workarounds, and successful fresh-install and post-ejection gameplay tests. Documentation only; no executable or installer changes.
- Recognize the exact extracted top-level folder name of the tested local executable archive.
- Recognize matching user-supplied executable ZIPs and extracted NoCD-named folders, including in Downloads, without extracting unrelated files or running archives.
- Full restoration preflight requires a recognized working executable; local-only import with checksum validation, explicit consent and official backup, or explicit asset-only opt-out. No executable bundled or download automated.
- Automatic dependency bundle discovery, nested directory support, x86 validation together, numbered selection for multiple candidates, download/path prompts for missing bundles, and avoidance of installed/backup DLLs.
- Fresh retail-to-official 1.06 overlay with a patch folder inside the game verified on the test PC; subsequent full compatibility run also succeeded on the test PC. Other configurations need testing.
- Local patch discovery now also checks the installed game directory and update-named subfolders, without treating the game itself as a patch source.
- Added local retail-to-1.06 preflight: discover extracted updates, verified SFX executables or ZIPs, extract into a separate workspace, confirm and back up the overlay, or print download instructions. Extracted-folder update overlay tested; every archive auto-extraction path has not been individually verified on Windows.
- Added dependency download links, exact English update selection, checksum verification and automatic-detection folder layout to the README.
- Public experimental source staging helper for the four-disc English installer, with automatic volume-label detection, manual overrides and a double-click launcher.
- Documented official English 1.06 update, optional verified local update overlay helper, and unresolved authentication limitation.
- dgVoodoo2 2x and reconstructed 4x/8x graphics profiles.
- DSOAL audio setup instructions and a unified local wrapper/video launcher with backup hashes.
- The compatibility launcher retains its registered game path on blank or whitespace input, rejects relative paths, and displays the selected installation before any changes.
- Existing-install detection before launching MSI maintenance mode; default staging selects a new timestamped folder on retry.
- Local menu AVI conversion and RSC cinematic batch conversion.
- Optional hash-guarded cinematic playback-mode patch for the privately tested executable layout.
- Rollback documentation, known issues and issue-report template.

No original game files or third-party binaries are bundled.
