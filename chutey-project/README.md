# Tinker & Co. — Chutey Project Archive

**Record ID:** TC-CHUTE-RG-20261220-002 · **Snapshot:** 2026-12-20 · **Owner:** Software Engineering & Release Management

This directory is the corporate release-control and recovery archive for [Chute / Chutey](https://github.com/thanks-cohn/chute).

## Retention policy

**KEEP PUBLIC:** [Chute v2.6.1 — November 3 Working Pair](https://github.com/thanks-cohn/chute/releases/tag/chute-v2.6.1-main-upgrades-2026-11-03-working), the user-confirmed Windows companion and matched Chrome extension.

**ARCHIVE CANDIDATES:** `chute-test-20261104-0529-CST`, `chutey-worker-1142026`, `chute-windows-v2.6.1-rc1`, and `chute-windows-v2.6.0-rc1`.

Do not delete or withdraw original published releases until uploaded release assets have been copied here and independently verified. This repository is **public**; copied binaries will also be public.

## Contents

- [RELEASE-REGISTRY.json](./RELEASE-REGISTRY.json) — full original release bodies; release IDs, immutable tag/commit markers, asset IDs, URLs, byte sizes and digests.
- [RELEASE-NOTES.md](./RELEASE-NOTES.md) — original release descriptions rendered for human auditing.
- [SHA256SUMS.txt](./SHA256SUMS.txt) — expected checksums for all 19 uploaded assets, grouped by destination path.
- [scripts/backup-assets.sh](./scripts/backup-assets.sh) — a Linux-compatible reproducible download and hash verification procedure.
- `stable/<tag>/` and `archive/<tag>/` — **reserved for the actual files**, not populated by this documentation commit.

## Archive status

| Control | State |
|---|---|
| Five published releases inventoried | COMPLETE |
| Full source commit SHA resolved for each tag | COMPLETE |
| 19 original uploaded asset names, IDs, sizes and digests recorded | COMPLETE |
| Release descriptions preserved as text in this repository | COMPLETE |
| Uploaded executable and ZIP bytes committed into this repository | **NOT COMPLETED** |
| Independent binary hashes verified from downloaded files | **NOT COMPLETED** |
| Original historical releases removed | **NOT PERFORMED** |

**Do not report a completed backup based on metadata alone.** Once the asset-copy operation succeeds, amend the registry and append an integrity report with commit SHA and evidence.

For policy and decision history, see [the corporate governance record](../../engineering/release-governance/chute/2026-12-20-release-consolidation.md).

## Integrity rule

The register contains GitHub-reported asset SHA-256 values. They are authoritative expected values for download verification, but until each downloaded byte stream has been hashed, they are **not** independent confirmation of archival integrity.

## Linux release status

A complete validated Garuda / Linux companion is not identified by this release set. Do not label Windows test packages as Linux releases.
