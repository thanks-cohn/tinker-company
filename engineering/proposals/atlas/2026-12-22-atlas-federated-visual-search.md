# Atlas — Unified personal workspace and federated visual search

**Date:** 2026-12-22  
**Status:** Product direction; proposed, not implemented or qualified.  
**Owner:** Tinker & Co.  
**Rights:** Company use only; all rights reserved. See [repository notice](../../../RIGHTS.md).

## Product vision

Atlas is a browser-native personal home base for local and cloud digital possessions: galleries, bookmarks and graph-based organization, files, media playback and workspaces. Its flagship feature is personal reverse image search: **Drop an image. Find it anywhere you own it.** The initial offering searches authorized local files and S3-compatible cloud collections through completed indexes, not the public internet. Atlas is storage-agnostic, local-first and cloud-capable. A lightweight Chromium-capable OS is a possible future distribution environment, not a requirement.

## Initial scope

- Local folders granted by the user; S3-compatible storage including AWS S3 and Cloudflare R2 through scoped credentials. Multiple providers and buckets supported as a design goal.
- Exact duplicates and ranked visual similarity; drag-and-drop query, source and availability indicators, authorized retrieval.
- Background, incremental, resumable indexing; progress, pause, cancellation, resource and cost budgets.
- Local hot index with optional encrypted, portable snapshots and incremental replication across user-selected clouds. Search completed indexes without fetching every original. Retrieve original bytes only when needed.
- Native-quality media playback where browser codecs and hardware permit; range requests for remote MP4, no mandatory transcoding. Browser filesystem access is permission-bound; optional native worker for broader authorized access.
- Graph, gallery and conventional file views over common content identities; preserve provenance, versions and storage locations.

## Architecture

Use provider adapters, stable asset identities distinct from storage paths, versioned fingerprint records and a local searchable database (SQLite or equivalent). Record source identity, object version/change token, size, dimensions, algorithm versions, availability and deletion state. Do not treat S3 ETags as universally valid content hashes. Use SHA-256 for exact bytes, pHash/dHash/aHash/wHash for perceptual matching, optional color and crop-resistant descriptors; later evaluate semantic embeddings. Normalize orientation and color consistently; bound decode dimensions and memory. Use exact lookup, Hamming-distance ranking and benchmarked binary indexes; introduce ANN only as justified. Multiple hashes improve coverage but do not guarantee matches.

Cloudflare Workers, Queues and scheduled triggers are candidate optional compute infrastructure: bounded jobs, retries, checkpoints, idempotency, backpressure and dead-letter handling. Read images near storage when economical; benchmark decoding, CPU/memory limits, requests and egress before choosing a deployment. Large inputs may require native or container compute. No continuous full-library rescans. No cloud processing without explicit consent.

Replicate versioned manifests, checksummed snapshots and deltas; reconcile conflicts and tombstones, authenticate updates, encrypt sensitive indexes and backups, test restoration and revocation. Never store credentials in replicated indexes. Fingerprints and metadata are private. Local search should work offline against available indexes; an indexed but offline original is discoverable, not necessarily retrievable.

## Economics and qualification

Five conventional fingerprints (32-byte SHA-256 plus four 8-byte hashes) total 64 bytes/image, or 64 MB per million images before metadata, index overhead and replicas. A 256–1024 byte record assumption implies 256 MB–1.024 GB per million before thumbnails/embeddings; illustrative, not measured. Track initial scan and incremental cost, egress, request charges, memory, search p50/p95, recall/precision across edits and duplicates, corruption recovery, cancellation and permissions. Instant search is an objective for completed indexes, not initial ingestion or a guaranteed latency. Validate costs before pricing; optional hosted compute must be sustainable. Preserve existing product prices and free features.

## Future: authorized personal device federation

After the initial local/cloud release, allow explicit pairing of additional home computers, NAS and remote personal devices. Each contributes its own incremental index; originals remain in place. Use authenticated encrypted transport, scoped grants, device revocation, per-source access control, deletion propagation and offline availability indicators. No automatic LAN scanning or unrestricted remote file access. Consider video/audio/document fingerprints later. Network federation is planned, not a launch dependency.

## Ecosystem boundaries

Atlas is independently useful. Chutey handles authorized transfers; Snipak handles image editing and fidelity; ReDown handles authorized acquisition; Chutey Worker remains an independently installed optional native service. Use versioned, purpose-limited capabilities and authorized artifact handles; open a result in Snipak, export a new image or explicitly authorize write-back, and stage through Chutey. No forced installation, arbitrary native dispatch or store-policy bypass. Follow the [company baseline](../../architecture/2026-12-21-composable-utility-ecosystem.md) and [acceptance checklist](../../architecture/ECOSYSTEM-WORK-ORDER-CHECKLIST.md). Existing historical references to Snipar refer to Snipak; do not rewrite historical records here.

## Delivery gates

1. Local index and exact/perceptual search with representative benchmark and permission tests.
2. S3 adapters and incremental indexing with least-privilege credentials and cost controls.
3. Optional remote indexing and recoverable encrypted index replication.
4. Atlas workspace and reviewed cross-product integrations.
5. Separately qualified paired-device federation.

No implementation, release, trademark clearance or performance guarantee is implied by this proposal.
