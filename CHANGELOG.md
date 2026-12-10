# Changelog

What changes for people using Calm Home, newest first. Each release on GitHub
uses its section from this file as its release notes.

Add a bullet under **Unreleased** in every pull request that changes what users
get, under **Added**, **Changed**, **Fixed** or **Removed**. Releases are
batched: a release pull request bumps the version, renames **Unreleased** to
that version and date, and starts a new, empty **Unreleased** section above it.
Older sections keep the format they were published with.

## [Unreleased]

## 1.2.1 (installer fix, 26 October 2026; APK unchanged, still 1.2-choose-apps versionCode 3)

- The installer now reads adb output as UTF-8. Before, on a Windows console using a code page such as 850, the Portuguese "Definições" label was garbled, so the UI check failed and setup stopped before replacing Home on a Portuguese TV. Validation: offline installer scenarios, including a Portuguese TV, under code pages 65001 and 850.

## 1.2-choose-apps (versionCode 3, 26 October 2026)

- Added a **Choose apps** tile and dialog: keep **Most-used apps (automatic)** or pick up to six installed apps with **Apps I choose**. Chosen apps keep the order they were picked; missing ones are skipped, not replaced. Switching modes keeps the previous selection.
- The interface is in Portuguese when the TV's language is Portuguese and in English otherwise. The installer's UI check accepts both sets of labels.
- Usage ranking now asks Android for usage aggregated over the 30-day window, so older days come from weekly or monthly records instead of the roughly ten days of daily records.
- Pressing Home while Calm Home is open refreshes the row once instead of twice.
- New local signing keys get a random password saved beside them; existing keys keep working.

Validation: Java/DEX build, APK signature (v1/v2/v3) and alignment, manifest decoding and the ranking-policy cases. The release APK was assembled without aapt2 (see BUILD-INFO.json). No physical-TV trial of 1.2 has been performed. Publishing this version does not update any TV.

## 1.1-most-used (versionCode 2) — 19 October 2026

- Replaced built-in/saved app lists with up to six launchable apps ranked by Android daily foreground-time totals for the requested last 30 days.
- Refreshes ranking on return Home and app installation/removal/updates; includes preinstalled streaming apps as well as user-installed apps.
- Added All apps so apps outside the ranked row remain reachable, and a Usage Access settings entry/explanation.
- Added the PACKAGE_USAGE_STATS declaration. The installer records/restores the GET_USAGE_STATS app-op mode and checks it after restart.
- Falls back to successful launches from Calm Home when usage access is unavailable, then stable alphabetical ordering without history. Android retention and daily buckets limit the historical window's precision.
- Removed apps.txt/build-generated app lists and fixed --es apps configuration. Existing fixed-list preferences are dropped on app update.
- Updated APK, checksum, build metadata, Windows/shell build paths, setup guides, prompts and undo guidance. Kept the initial debugging authorization wait.

Validation: Java/DEX build, APK signature/alignment and permission inspection, ranking-policy cases and offline installer scenarios. No new physical-TV ranking/Usage Access trial has been performed. Publishing this version does not update any TV. Tests and private device data are excluded from the repository.

## 1.0-local (versionCode 1)

Initial local edition with a fixed six-app row, clock/date, dark orange gradient, Play Store and Settings. Superseded by automatic app selection in 1.1.
