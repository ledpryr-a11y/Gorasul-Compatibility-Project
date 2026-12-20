# Community regression checklist

Version 0.1.0-beta, 20 December 2026. Use a disposable game installation or verified full backup. Keep all original media and older saves available. Report results by exact version, Windows build, GPU, dependency versions, profile and executable SHA256 (not the executable). Use normal game speed, no unrelated mods, and no Alt+Tab for the initial baseline.

## Current evidence

| Test | Status |
|---|---|
| Fresh four-disc install and English update | Completed on one test PC |
| Local executable import and automatic compatibility application | Completed on one test PC |
| Startup movies including additional restored intro, animated menu | Passed |
| Intro and natural Tolip cinematic | Passed |
| Creature compendium, character creation, inventory, gameplay | Passed in limited testing |
| Tower/overworld/forest ambush/Tolip transitions and combat after disc ejection | Passed in limited testing |
| Save/load | Multiple successes; errors 7004/8005 observed; one black-thumbnail save fails to reload |
| Banishment | Intermittent failure not reproduced on subsequent 1x/3x tests |
| Optional shortcut | Windows test pending |
| Other cinematics, complete campaign, different PCs | Not exhaustively tested |

## A. Installation and dependencies
- [ ] Fresh destination; no prior installer state or explicitly handle existing install.
- [ ] Mount all four original English discs with arbitrary drive letters; verify detection order and source report.
- [ ] Full installation succeeds. Confirm map00–map35, stuff.rsc, stuff2.rsc, wavstuff.rsc and save/rsc directories.
- [ ] Official update found/applied from extracted folder; repeat separately for supported ZIP/SFX paths, including a matching original update ZIP left directly in Downloads with no extracted copy elsewhere.
- [ ] Unsupported version and missing/multiple dependencies fail or prompt clearly without silent replacement.
- [ ] Matching authorized local working executable detected/imported with consent and backup; official asset-only path remains accurately labelled.
- [ ] Confirm x86 wrappers, FFmpeg, 2x profile, video reports, preserved saves and backup manifests.
- [ ] Reapply on a backed-up test install; already compatible files are preserved and the tool behaves predictably.

## Graphics settings (new)

- [ ] During interactive compatibility setup, select 2x and hide the watermark; verify the local DirectX setting is false, no font regression, and the watermark disappears.
- [ ] Run Configure-Graphics.cmd with Keep current and Show; verify only the DirectX watermark setting changes, and the backup matches the old file byte for byte.
- [ ] Choose 4x enhanced and retain the watermark setting. Verify the expected preset, readable menus and normal playback; restore the backup and confirm the old configuration.
- [ ] Cancel, choose unchanged options, or attempt configuration while the game is running; verify no changes.
- [ ] Confirm the original packaged presets, wrapper DLLs, videos, executable and saves remain unchanged during standalone configuration.

## B. Shortcut and media management (new)
- [ ] Run independent shortcut setup on an already-working installation. Confirm only launcher files and a desktop shortcut are added.
- [ ] All discs unmounted; double-click Play Gorasul. CD 1 mounts and the game reaches the menu with no routine prompt.
- [ ] Exit normally. CD 1 mounted by the launcher is ejected; ISO file is unchanged.
- [ ] Pre-mount original CD 1; launch and exit. User-mounted disc remains mounted.
- [ ] Move ISO to a connected USB drive; reselect when prompted and verify launch/ejection.
- [ ] Unplug/move the ISO while the game is closed, launch, cancel chooser, verify graceful error and unchanged game.
- [ ] Select wrong disc; launch is stopped and any mount created by the launcher is cleaned up. Rerun shortcut setup to choose CD 1 again.
- [ ] Attempt second launch while game is running; no duplicate mounts or processes.
- [ ] Simulate game crash and inspect cleanup. If launcher itself is interrupted, document manual ejection.
- [ ] Confirm direct launch with manually mounted CD 1 still works.

## C. Gameplay
- [ ] Let startup sequences finish uninterrupted, check menu and cursor.
- [ ] Start new game; inspect character creation, equipment, creature compendium and inventory screens.
- [ ] Watch Intro and unlocked Tolip cinematic from Animations; transition naturally into Tolip and watch its cinematic.
- [ ] Travel across maps including a random encounter; verify movement, combat, sound, pause/resume and spells.
- [ ] Create two separate saves, close/relaunch, reload both and inspect thumbnails.
- [ ] If a black-thumbnail save appears, preserve older saves; test whether it loads and record error ID.
- [ ] Separately test Alt+Tab in gameplay and cinematics. Record temporary corruption, freezes or recovery attempts.
- [ ] Separately test 4x profile and confirm text readability; revert to 2x if unstable.
- [ ] Only after baseline, optionally test speed changes and record whether problems reproduce at 1x.

## D. Release checks
- [ ] Verify package contains only project scripts, profiles and documentation; no proprietary binaries/assets or traces with personal paths.
- [ ] Confirm README, changelog, known issues, dependency notes and issue template are current.
- [x] Add creator's foreword.
- [x] Choose a source license before publication (MIT).
- [ ] Commit source and publish an explicitly labelled prerelease once the creator approves. Do not claim full-campaign compatibility.
- [ ] Keep a known-working release/backup and document any rollback steps.

Record results and actual outcomes instead of checking a box based on an expected result.
