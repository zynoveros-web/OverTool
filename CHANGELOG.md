# Changelog

## [6.1.0] — Redline Visual Overhaul
- Rebuilt the terminal header with a version label, online indicator and cleaner device status line.
- Refreshed the main menu heading into a Redline command deck.
- Added a coordinated GitHub README landing page with feature badges, navigation, quick install and update documentation.
- Reworked the SVG repository banner with animated glow, scanline accents and a sharper red/black visual identity.
- Updated installer and application version to 6.1.0.

## [Unreleased] — Full Replacement Updater
- Added `update.sh` to fetch GitHub and replace the old tracked project version.
- Added an interactive confirmation mode and explicit `--replace` command.
- Preserves `reports/` while removing obsolete untracked project files; reruns the installer after replacement.
- Updated the startup GitHub notice with direct updater commands.


## [6.0.0] — Malware Defense
- Added an optional ClamAV-based recursive malware scanner under Security Diagnostics.
- Added a best-effort signature update before scanning when freshclam is available.
- Scan results are saved locally; no automatic file deletion or quarantine.
- Documented Android storage permissions and malware-scanning limitations.


## [5.1.0] — Bluetooth Discovery
- Added nearby Bluetooth discovery under Device Intelligence using Termux:API.
- Added Termux:API command package to the fresh-install dependency list.
- Documented Android companion-app and permission requirements.
- Explicitly excluded Bluetooth pairing attacks and password guessing.


## [5.0.0] — Redline Control
- Reorganized the main console into exactly five core tools.
- Added Phone Intelligence using the Python phonenumbers metadata library.
- Documented that phone numbers do not expose handset identity, live GPS or residential addresses.
- Rebuilt the Termux installer with Python, phone metadata installation and Bash/Python syntax checks.
- Refreshed the terminal menu, branding, update notice and README.

## [4.2.0] — Redline Interface & Update Check
- Added startup GitHub update check using the repository origin branch.
- Rebuilt the terminal menu into categorized diagnostic sections.
- Refreshed the console header and device status line.
- Added staged installer dependency, file and Bash syntax checks.

## [4.1.0] — Redline Upgrade
- Added structured JSON system/network report export.
- Added stronger hostname and IPv4 validation.
- Added jq to the Termux dependency installer.

## [4.0.0] — Redline Edition
- Introduced CLI help, version and no-animation options.
- Refreshed repository documentation and contribution workflow.
- Added issue templates, pull-request template and security policy.

## [3.0.0]
- Added interactive Termux diagnostic console and shared Bash helpers.
- Added system, network and web diagnostics, report center and installer.

