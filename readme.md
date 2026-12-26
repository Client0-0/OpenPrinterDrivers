HP LaserJet P1007  /  USB installer 1.0
Personal recovery copy for macOS 27.3.1 on Apple silicon

The current printer is already set up. No installation is needed for a restart.
The restart test ran once after a verified Mac reboot. CUPS completed one
sheet in 7 seconds and retained A4. Restart Test.command is a one-time
diagnostic tied to this workspace. It will not repeat the completed job.
The two-page PDF and printer power cycle passed. Full sleep testing was deferred.

To reinstall later, keep P1007-USB.pkg. It is self-contained.
1. Connect exactly one powered-on P1007 by USB. Rosetta must already work.
2. Double-click the package and authenticate in macOS Installer.
3. Select HP LaserJet P1007 in the print dialog and print a one-page document.
The first job after printer power-on loads firmware and may take longer.

The package contains HP's signed Intel driver bundle and firmware from your
DMG, plus an A4 configuration with four JCL closing tags corrected. It verifies
the HP signature and creates an unshared A4 queue with the detected USB address.
An identical driver and matching queue are reused. A different HP bundle or
conflicting queue stops installation. See Installer > Window > Installer Log
for details. Removing the queue in Printers & Scanners leaves the shared
HP driver files installed.

The local package itself is unsigned and unnotarized. If blocked, do not
disable macOS security. Keep this copy private. Compatibility depends on
Rosetta and legacy CUPS filter support. No clean Mac installation has been tested.
