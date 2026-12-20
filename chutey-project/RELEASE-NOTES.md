# Chute release notes — evidence snapshot

Source: https://github.com/thanks-cohn/chute/releases
Inventory date: 2026-12-20

> These are copies of published release descriptions. Their presence does not mean release binaries have been backed up.

## CHUTE matched Windows + Chrome TEST | 2026-11-04 05:29 CST

- Release ID: `433830638`
- Tag: `chute-test-20261104-0529-CST`
- Commit: `b0727d56f89484d110fe7b1d24e12ba9bf476611`
- Published: 2026-11-04T11:31:38Z
- Original release: https://github.com/thanks-cohn/chute/releases/tag/chute-test-20261104-0529-CST

### Original release description

```markdown
# CHUTE Windows + Chrome matched TEST build — 2026-11-04 05:29 CST

Pinned source commit: `b0727d56f89484d110fe7b1d24e12ba9bf476611`

Includes the paired Windows Explorer test EXE and Chrome package from [successful paired build #41818438528](https://github.com/thanks-cohn/chute/actions/runs/41818438528). Check `SHA256SUMS.txt` and `INSTALL-AND-EVIDENCE.md` before installation. This is a **TEST** build, not a claim that the live Windows desktop or cross-cloud integration has been fully validated.

This release is pinned to the existing tested commit rather than the later release-workflow bookkeeping commits. Keep the native companion and extension versions matched.

```

## Chute v2.6.1 — November 3 Working Pair

- Release ID: `433527238`
- Tag: `chute-v2.6.1-main-upgrades-2026-11-03-working`
- Commit: `8fc7a3f698632ffa42f2f14db59fa5be7d271e86`
- Published: 2026-11-04T04:53:00Z
- Original release: https://github.com/thanks-cohn/chute/releases/tag/chute-v2.6.1-main-upgrades-2026-11-03-working

### Original release description

```markdown
## Chute v2.6.1 — November 3 confirmed working pair

**Windows companion:** `Chute-Setup.exe` — exact build from Actions run 41770688623.
**Chrome MV3 extension:** `Chute-Chrome-Working-2.6.1.zip` — exact matching build from run 41770688602.
**Source tag:** `chute-v2.6.1-main-upgrades-2026-11-03-working`.
**Pinned commit:** `8fc7a3f698632ffa42f2f14db59fa5be7d271e86`.
**Source development branch:** `chute-main-2.6.1-upgrades-2026-11-03`.

This is the **user-confirmed working Windows executable and matching Chrome worker**, with passing Windows installation/native host, Linux and worker boot checks (41770688697).

**After this checkpoint**, main also received a Shelf-only patch to suppress internal Open status messages and load thumbnail previews from visible icon containers, plus cleaner vector fallback icons. That Shelf patch is part of main; it does not modify the pinned companion executable. For those UI fixes, load the extension folder from current main instead of the older bundled Chrome ZIP.

Do not confuse this build with the older public `chute-windows-v2.6.1-rc1`.
Back up your installed Chute.exe and %USERPROFILE%\Chute before replacing anything.

```

## Chutey — Working Worker + Explorer (November 4 TEST)

- Release ID: `433711977`
- Tag: `chutey-worker-1142026`
- Commit: `018917e261dc1d6482e89d4bfb464667713c6dc3`
- Published: 2026-11-04T09:00:18Z
- Original release: https://github.com/thanks-cohn/chute/releases/tag/chutey-worker-1142026

### Original release description

```markdown
## Chutey November 4 — working worker + Windows Explorer test pair

- Tag: chutey-worker-1142026
- Snapshot commit: 018917e261dc1d6482e89d4bfb464667713c6dc3
- Verified matching EXE and Chrome extension build source: a6214d494e4db89f765717b85ac03f69391b454a
- Successful Actions run: https://github.com/thanks-cohn/chute/actions/runs/41795692460
- Source snapshot folder: worker-1142026/ (not installed by Chrome)
- The release includes the compiled Windows Explorer test companion, a matching Chrome extension ZIP, a source-snapshot ZIP and SHA256 checksums.

This is a working **P0-A Windows Explorer TEST prerelease**, not a new stable latest or a claim that local write, clipboard, full directory transfer, or all live-site drag paths are implemented.

Install the Windows test EXE and unpacked Chrome extension as a matched pair. Back up existing Chutey data before replacing installed binaries, avoid running different Chutey extension versions simultaneously, and preserve the prior stable release.

```

## Chute for Windows v2.6.1 RC1

- Release ID: `379586825`
- Tag: `chute-windows-v2.6.1-rc1`
- Commit: `deb9bdbaba594e493092f498916cdfd269c6cd3b`
- Published: 2026-08-31T07:51:10Z
- Original release: https://github.com/thanks-cohn/chute/releases/tag/chute-windows-v2.6.1-rc1

### Original release description

```markdown
﻿# Chute for Windows v2.6.1 RC1

Test companion for Chute extension 2.6.1.

This build keeps the fixed Chrome Web Store extension ID authorized and also discovers loaded unpacked copies of the Chute repository, whatever valid extension ID Chrome assigned them. Discovered Chute IDs are persisted into the native messaging host allow-list and refreshed while the companion is running.

The CI smoke test creates a random unpacked Chute ID, verifies that it is accepted by the installed native host, kills Chute.exe, and verifies that the native host revives the local bridge on 127.0.0.1:17891.

No Python installation, administrator account, or Windows Service is required.

This executable is currently unsigned, so Windows SmartScreen may display an Unknown Publisher warning.

```

## Chute for Windows v2.6.0 RC1

- Release ID: `378058346`
- Tag: `chute-windows-v2.6.0-rc1`
- Commit: `0498cf592df26a6f7ea911a2a0f45310ddd83e3b`
- Published: 2026-08-27T19:05:52Z
- Original release: https://github.com/thanks-cohn/chute/releases/tag/chute-windows-v2.6.0-rc1

### Original release description

```markdown
﻿# Chute for Windows v2.6.0 RC1

Windows companion for Chute 2.6.0.

Download Chute-Setup.exe and double-click once. Chute installs for the current Windows user, creates %USERPROFILE%\Chute, and starts the local bridge on 127.0.0.1:17891.

Chute also registers a narrow Chrome Native Messaging host under the current user. The extension uses it only to wake/restart the local Chute bridge and to perform an explicit user-requested complete uninstall. The native host does not carry basket files; normal Chute data remains on the loopback bridge.

No Python installation, administrator account, or Windows Service is required.

The installer also registers Chute in the current user's Windows uninstall list. Local Chute history is preserved by default during uninstall unless the user explicitly chooses to delete it.

This executable is currently unsigned, so Windows SmartScreen may display an Unknown Publisher warning.

```
