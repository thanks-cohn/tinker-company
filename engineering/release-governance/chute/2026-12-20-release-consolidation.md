# Tinker & Co. | Chute Release Governance and Consolidation

**Record ID:** TC-CHUTE-RG-20261220-001  
**Record date:** 2026-12-20  
**Owner:** Tinker & Co. — Software Engineering & Release Management  
**Product:** Chute / Chutey  
**Source repository:** [thanks-cohn/chute](https://github.com/thanks-cohn/chute)  
**Source of evidence:** GitHub Releases API and published release notes, inspected on 2026-12-20  
**Status:** Decision recorded; archival/depublication **not yet verified**  
**Revision:** 1.0

## 1. Executive decision

Present one qualified Windows distribution to customers: **Chute v2.6.1 — November 3 Working Pair**. Designate the other four historical/experimental GitHub release listings for removal from the customer-facing Releases page, **only after** independent backups of all release assets, descriptions, checksums, and identifying metadata have been created and verified. Preserve underlying Git tags, commits, branches and development history.

**Important distinction:** This record documents the approved release-consolidation decision and a current inventory; it does **not** certify that any release has been removed or that any backup has been completed. No Linux package is presently designated as qualified for customer distribution. GitHub published releases have no generic hide switch; removing a published listing requires deleting its release object (which does not by itself delete its Git tag), or another deliberate publication change.

## 2. Retained customer release — KEEP

| Field | Value |
|---|---|
| Release | Chute v2.6.1 — November 3 Working Pair |
| GitHub release ID | `433527238` |
| Tag | `chute-v2.6.1-main-upgrades-2026-11-03-working` |
| Pinned source commit (per release notes) | `8fc7a3f698632ffa42f2f14db59fa5be7d271e86` |
| Development branch | `chute-main-2.6.1-upgrades-2026-11-03` |
| GitHub published timestamp | 2026-11-04 04:53:00 UTC |
| Release state observed | Published; non-prerelease |
| Windows companion workflow run | `41770688623` |
| Chrome extension workflow run | `41770688602` |
| Qualification workflow run | `41770688697` |
| Customer distribution | **RETAIN** |

### Retained assets (GitHub-reported asset digests)

| Asset | Size (bytes) | SHA-256 digest |
|---|---:|---|
| `Chute-Setup.exe` | 18,157,990 | `b61c083d8a637b129526410807b2a20441f2a1d1e2eb8527132f7b41adc98726` |
| `Chute-Chrome-Working-2.6.1.zip` | 60,878 | `f71589f45e730aff06dbd7aa73426acc80b670179cc30a6df0d7fcde0da1e9b6` |
| `Chute-Setup.exe.sha256` | 83 | `47299071712ee79a58a76bdbc7d878a23bb9caa932ffe02e600d9985ef24106a` |
| `Chute-Chrome-Working-2.6.1.zip.sha256` | 97 | `0841a3dd0638798512b4b6ea9637578e29f7c546d78da0780ce6d207ae1fbc22` |

These are **GitHub asset API digests**, not hashes independently recomputed after download. The .sha256 file digests identify the checksum files themselves.

The release notes describe the Windows executable and Chrome extension as a **user-confirmed working pair**. They also identify later Shelf-only changes on `main` not included in the pinned Chrome ZIP; do not silently substitute the current-main extension without separate qualification. Always keep native companion and extension matched.

[Retained release](https://github.com/thanks-cohn/chute/releases/tag/chute-v2.6.1-main-upgrades-2026-11-03-working)

## 3. Historical release disposition register — ARCHIVE / WITHDRAW AFTER BACKUP

All entries below were observed as **published prereleases** in the GitHub Releases API on 2026-12-20.

### ARC-001 — November 4 05:29 CST matched test

| Field | Value |
|---|---|
| GitHub release ID | `433830638` |
| Tag | `chute-test-20261104-0529-CST` |
| Commit from original release notes | `b0727d56f89484d110fe7b1d24e12ba9bf476611` |
| Paired workflow run | `41818438528` |
| Published | 2026-11-04 11:31:38 UTC |
| Action | Archive assets and metadata; then withdraw public listing |
| URL | https://github.com/thanks-cohn/chute/releases/tag/chute-test-20261104-0529-CST |

| Asset | Bytes | SHA-256 (GitHub-reported) |
|---|---:|---|
| `chute-chrome-2.6.1.zip` | 87,354 | `5b2f6a6ff1215bf91a8f6a16e3e01369b93f6a5a9719a91787b236ba623302e1` |
| `Chute-Windows-Explorer-TEST.exe` | 31,167,034 | `c193fe77cc3e7db9fa1b661f98fc3416ad42067b9b86bd496e2f00ed0cc4944b` |
| `INSTALL-AND-EVIDENCE.md` | 11,196 | `2140ac2c4e7aea387f65ce7b9cf5786a9dc7a322882ca15bf47ded141f4d5839` |
| `SHA256SUMS.txt` | 365 | `f5683725e805a17ceeeff78ea51be531b76256c75ddccffd9dfe78aa5eb260c0` |
| `SOURCE-COMMIT.txt` | 42 | `fdbcd260cf47108e98656dd03aa4715c74ff581e2615e92ea3259b90567045c6` |

### ARC-002 — November 4 Chutey worker + Explorer test

| Field | Value |
|---|---|
| GitHub release ID | `433711977` |
| Tag | `chutey-worker-1142026` |
| Snapshot commit (release notes) | `018917e` (abbreviated; expand before archival) |
| Matched build source (release notes) | `a6214d4` (abbreviated; expand before archival) |
| Workflow run | `41795692460` |
| Snapshot source folder | `worker-1142026/` |
| Published | 2026-11-04 09:00:18 UTC |
| Action | Archive assets and metadata; then withdraw public listing |
| URL | https://github.com/thanks-cohn/chute/releases/tag/chutey-worker-1142026 |

| Asset | Bytes | SHA-256 (GitHub-reported) |
|---|---:|---|
| `chute-chrome-2.6.1.zip` | 74,338 | `c178b6cbcb70177d890291970377c786f5d3ca6afc7866a8cf2c19099f79327a` |
| `Chute-Windows-Explorer-TEST.exe` | 37,200,155 | `1bb185df321f4b5a292d1a311a1ce83a6cfba9da61988c776224138f1ad8b4c0` |
| `Chutey-Worker-1142026-source.zip` | 54,440 | `84c2e641400ca1053d2ae0b5d2fb22070d09bf2c941d632d72f78ba145860085` |
| `PAIRED-BUILD-SOURCE.txt` | 42 | `40f41c09551317d370ad076a978083cddd0b83bc4461c24c2ea71a32d9307d12` |
| `SHA256SUMS.txt` | 286 | `9f912e31a6950357ee7f19f87f08e80081071186627929cb99168384febefaab` |
| `WORKER-SNAPSHOT-COMMIT.txt` | 41 | `a1ffadd55dbbdba6c1fe0e45675d47a394cc5311d7578b0d14e403893a2db4b8` |

### ARC-003 — Windows v2.6.1 RC1

| Field | Value |
|---|---|
| GitHub release ID | `379586825` |
| Tag | `chute-windows-v2.6.1-rc1` |
| Commit shown on release page | `deb9bdb` (abbreviated; expand before archival) |
| Published | 2026-08-31 07:51:10 UTC |
| Action | Archive assets and metadata; then withdraw public listing |
| URL | https://github.com/thanks-cohn/chute/releases/tag/chute-windows-v2.6.1-rc1 |

| Asset | Bytes | SHA-256 (GitHub-reported) |
|---|---:|---|
| `Chute-Setup.exe` | 31,172,756 | `8a6a534982401e76719c05e57cb75c78cf20e27f977d2a7c75ac9d2c85c831ee` |
| `Chute-Setup.exe.sha256` | 83 | `9883f06617e002788c7bc725fd07745e0a160f3c4523ba10399053b54aa0300d` |

### ARC-004 — Windows v2.6.0 RC1

| Field | Value |
|---|---|
| GitHub release ID | `378058346` |
| Tag | `chute-windows-v2.6.0-rc1` |
| Commit shown on release page | `0498cf5` (abbreviated; expand before archival) |
| Published | 2026-08-27 19:05:52 UTC |
| Action | Archive assets and metadata; then withdraw public listing |
| URL | https://github.com/thanks-cohn/chute/releases/tag/chute-windows-v2.6.0-rc1 |

| Asset | Bytes | SHA-256 (GitHub-reported) |
|---|---:|---|
| `Chute-Setup.exe` | 17,906,169 | `61b8e03ebacdf2acc7f8cf976e6d4ca150b4880a0fc42136d51330c3158bfefa` |
| `Chute-Setup.exe.sha256` | 83 | `304a228aedd39edd4736d651bb4426430da0f428d561c63612874c8e0b5d0cf7` |

**Asset count convention:** The GitHub API reports 5/6/2/2 uploaded assets for ARC-001 through ARC-004 respectively. GitHub's Releases UI may separately count the two automatically generated “Source code” download links. Preserve both uploaded assets and original Git-tag source accessibility.

## 4. Controlled execution procedure

1. Capture original release metadata (ID, tag, title, description, timestamps, draft/prerelease state, URLs, uploaded asset identities, sizes and GitHub-reported digests).
2. Download **all** historical uploaded assets to a persistent, access-controlled archive separate from the releases being withdrawn.
3. Calculate local SHA-256 for each downloaded file and compare to GitHub-reported digest; verify archive contents, restore accessibility and inventory.
4. Expand abbreviated commit IDs and preserve refs/source; store an archival manifest with operator, UTC timestamp and backup location.
5. Only after successful backup verification, withdraw the four historical public release listings without deleting Git tags.
6. Recheck the GitHub Releases page and API: only the November 3 working pair should be published/customer-facing; verify assets and digests of the retained release unchanged.
7. Append an execution log containing before/after release IDs, archive path, checksum evidence, operation result and verification timestamps.

**Abort conditions:** Any missing/unreadable asset, checksum mismatch, unverified backup, unexpected additional published release, missing tag, or uncertainty about release deletion semantics. Do not touch the retained release.

## 5. Linux disposition

No release in the observed set was presented as a complete qualified Linux distribution. Linux/worker boot checks are not proof of a packaged native Linux companion or Garuda XFCE functionality. A future Linux public release requires independent native companion, Chrome, filesystem and installer qualification. Do not advertise it as ready prematurely.

## 6. Operational status at record creation

| Control | Status |
|---|---|
| Correct company repository identified | Verified: `thanks-cohn/tinker-company` |
| Five release listings / IDs inventoried | Verified from GitHub Releases API |
| Retained Windows pair identified | Verified from release notes / assets |
| Four candidates selected for withdrawal | Decision recorded |
| Historical compiled assets independently backed up | **Not verified** |
| Downloaded asset checksums independently checked | **Not verified** |
| Public listings withdrawn | **Not performed / not verified in this record** |
| Linux stable package qualified | **Not established** |

## 7. Governance principles

- Customer distribution is distinct from engineering history.
- Never sacrifice reproducibility, provenance or recovery for a cleaner public listing.
- Release identification uses immutable Git tags, full commit SHAs, release IDs, asset digests and CI run IDs.
- Distinguish release-note claims, GitHub API observations, and independent runtime testing.
- Record execution outcomes only after direct verification.

---

*Tinker & Co. — Software Engineering & Release Management*  
*Controlled record; update with execution evidence after the archival operation.*
