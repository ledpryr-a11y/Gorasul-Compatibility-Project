# Known issues and testing boundaries

Updated 20 December 2026. Observations are from one Windows test PC running the English 1.06 compatibility build. These are reports, not proof of original-engine defects or of regressions introduced by this package.

## Startup and display

- **Mouse freeze during intro/startup:** the mouse sometimes stops responding during the introductory screen sequence (tester estimates roughly one in ten launches; not a measured failure rate). Alt+F4, then relaunch the game. No root cause established.
- **Alt+Tab during cinematics:** switching applications during startup movies once produced a black main menu and persistent cursor trails. Playing a cinematic from Animations recovered the menu; uninterrupted startup worked. Avoid switching applications during movies if possible.
- **Alt+Tab generally:** switching can be slow, show temporary graphical glitches or require a second attempt. Fake fullscreen did not noticeably improve switching in the original test.
- **Graphics configurator:** the new 2x/4x and watermark prompts and standalone configuration tool have not been tested on Windows yet. Existing manual dgVoodoo settings remain available.
- **Fonts:** enabling dgVoodoo Bilinear DD/CPU operations damaged text. Disable that option; the supplied profiles already disable it.

## Saving and loading

- **Break 7004 — Access to a RSC that is not applied (rscGiveGfx):** occurred after saving in Tolip following an Alt+Tab, disc ejection, save-file import, combat and multiple area transitions. The save appeared in the menu with a black preview thumbnail; loading it reproduced the same error. A subsequent save after ejecting the disc succeeded. Cause is unconfirmed; neither disc removal nor Alt+Tab has been established as the cause. Use alternating save slots, retain older saves outside the game folder, and reload the last working save if affected. Do not rely on a save merely appearing in the menu.
- **Break 8005 — AM item not valid:** an intermittent save-time error occurred with an ISO mounted. The save appeared to exist and another save succeeded. Cause unknown.
- Close the game before copying or restoring save files. Frequent saves under distinct names are recommended, and periodically verify that they load.

## Gameplay and audio

- **Banishment / large demon in the catacombs:** one crash occurred on a lethal cast at 3x speed. Nonlethal casts, other enemies, a conventional kill, and later lethal casts at both 1x and 3x worked. Neither the spell nor speed changes are established causes. Reproduce at normal speed before reporting; load an earlier save and try another attack if necessary.
- **Audio and combat stability:** DSOAL improved observed early combat stability, but there is no controlled long-term comparison. Intermittent crashes are still possible.
- **Cinematics:** one Indeo decoding error was reported by FFmpeg during batch conversion; whether the converted clip has visible defects remains unverified. Startup movies, the previously missing additional intro and Tolip (including natural in-game invocation) played on the fresh beta. Not every cinematic has been verified.

## Installation and disc requirements

- The original official 1.06 executable rejected the mounted disc on the test PC. Full restoration requires a matching locally supplied working executable; explicit asset-only mode retains the official executable without guaranteeing launch.
- The tested working executable still requires CD 1 mounted at startup. With no ISO mounted, it reports "No Gorasul CD present!" No disc-free startup fix is included.
- After launching, the tester ejected CD 1 and successfully loaded the tower, traveled on the overworld, fought a random forest encounter, entered Tolip, watched its cinematic and explored the village. A later save succeeded without a mounted disc. These tests do not establish disc independence throughout the campaign. Keep original media available; do not delete your only copies.
- Fresh installation, automatic 1.06 update overlay, dependency discovery, local working-executable import and cinematic restoration completed on the test PC. Results on other machines, editions and dependency versions remain unverified.

- **Optional Play Gorasul launcher:** not yet verified on Windows. If it fails, launch directly with CD 1 mounted. The launcher leaves the ISO mounted during play; forced launcher termination may leave it mounted after exit. See the launcher log and manual cleanup instructions.

## Reporting a problem

Please include your Windows version, GPU, compatibility profile, executable variant, relevant wrapper versions, mounted-disc state, game speed, area/encounter, exact error ID and reproducible steps. Note whether Alt+Tab occurred, whether the problem repeats at normal speed after a clean launch, and whether it affects a particular save. Keep personal paths, proprietary game files and memory dumps out of public reports.

There has been no full campaign playthrough. This community beta aims to preserve access to the game, not fix every engine bug.
