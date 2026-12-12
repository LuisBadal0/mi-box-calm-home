# Review guide

What a reviewer (person or agent) checks in every pull request. Reviews use the
copy of this file on `main`; a pull request that edits it does not change how
that same pull request is reviewed.

## Focus

- Correctness: does the change do what the PR says, including edge cases and
  error paths?
- Evidence: does **Checks** show the change was run, not only that unit tests
  pass? Say so when it was not.
- Tests: are new behaviours covered, preferably by a test that uses the feature
  as a user would? Were any tests weakened, skipped or deleted, and is the
  reason stated?
- Secrets and privacy: no credentials, account data, device identifiers or
  personal data in code, fixtures, logs or screenshots.
- Scope: one focused change; `CHANGELOG.md` updated if users notice it.

## Project rules

- A changed file listed in `SHA256SUMS.txt` comes with its new checksum. A new
  APK has the same checksum in `SHA256SUMS.txt`, `BUILD-INFO.json`, the
  installer's `$expectedHash` and every guide that quotes it.
- No TV backups, ADB keys, signing keys or their passwords, device identifiers,
  IP addresses or logs from a real TV in the diff, the fixtures or the PR.
- The installer and the setup guides never substitute another APK, bypass
  Android's debugging authorization or widen the documented scope.
- Checks never run ADB or the installer against a TV.
- **Checks** says plainly what was not tried on a physical TV.

## Findings

Tag each finding:

- **Important**: must be fixed before merging.
- **Nit**: optional improvement.
- **Pre-existing**: a problem the change did not introduce.

## Review rounds

If a pull request reaches a third round of review on the same problems, stop
listing findings and recommend rethinking the approach instead.

## Keep it short

When a review misses a bug that later breaks something, add a rule above. Remove
rules that no longer catch anything.
