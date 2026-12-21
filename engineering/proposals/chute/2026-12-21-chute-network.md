# Chute Network Proposal

**Record ID:** TC-CHUTE-NET-20261221-001  
**Date:** 2026-12-21  
**Owner:** Tinker & Co. — Software Engineering  
**Status:** Proposed · design only  
**Product:** Chute (Chutey mascot)

## 1. Purpose

Give a user one shelf of authorized files across browsers and computers. Each computer retains a local Chute worker and basket. Workers exchange file metadata and fetch actual bytes when needed. An optional later community storage program could provide encrypted replicas on consenting participants' machines.

Example: save an image in Chrome on Windows at 2:14 PM. Open Brave on Garuda and see the image with its original save time and Windows device label. Drag it into an editor after the Linux worker retrieves and stages the file locally.

## 2. Architecture

| Component | Responsibility |
|---|---|
| Browser extension | Display shelf, request authorized listings and previews, initiate transfers and local drag-out. |
| Local worker | Own files, local cache, timestamps, device credentials, transfer queue and OS integration. |
| Discovery service | Optionally coordinate authorized devices and file availability using minimal metadata. |
| Peer transport | Transfer files between paired workers over authenticated encrypted connections. |
| Optional storage peers | Hold encrypted replicas under explicit quota and retention agreements. |

The shelf is a view of worker-managed files. Browser cache may hold disposable previews. Clearing browser cache must not delete saved files. Preserve the existing local-only workflow when networking is disabled.

## 3. Metadata and timestamps

Record a stable file ID, source device ID, filename, MIME type, byte size, content hash, original saved time in UTC, content modification time and revision. Track local download time, last successful availability check and replica locations separately. Render times in the viewer's timezone. Preserve original timestamps as application metadata even when filesystem timestamp restoration is unavailable.

Use SHA-256 for content integrity and deduplication within an authorized library. Avoid exposing raw hashes to unrelated users because they can reveal whether known content exists. Define conflict handling and deletion tombstones before enabling automatic sync. A file ID identifies the logical item while a hash identifies a particular revision's bytes.

## 4. User experience

1. Save a file locally as today.
2. If sharing is enabled, publish its metadata to the user's paired devices.
3. Show the item on other shelves with a device label, original save time and availability indicator.
4. On drag-out, fetch and verify the bytes, stage them locally, then allow the OS drag. If staging cannot finish during a drag gesture, show a download action and enable dragging once ready.
5. Optionally retain the local copy. Show transfer progress, failures and retry controls.

An offline source makes an uncached item unavailable until a permitted replica comes online. Cached items remain usable. Distinguish metadata-only, downloading, cached and unavailable states.

### Proposed settings

- **Local only** — default; no network sharing.
- **Paired devices** — share selected libraries with explicitly approved devices.
- **Keep offline copies** — optional automatic synchronization with disk limits.
- **Contribute storage** — future separate opt-in with disk, bandwidth and retention limits and an immediate pause control.

Developer mode may expose diagnostics and experimental settings. It must not silently enroll a device in community storage.

## 5. Private network prototype

Start with Windows and Garuda workers connected through the owner's Tailscale network. Tailscale Serve can proxy a loopback service over private HTTPS. Restrict access with tailnet grants and verify the calling device in the application. Do not expose the current localhost upload API directly to the tailnet. Use a separate authenticated protocol endpoint and pair devices explicitly.

The existing browser-to-local-worker connection remains local. Browser extensions use their permitted local endpoint; the worker handles remote transfers. This keeps remote credentials out of browser content scripts and preserves OS-specific drag behavior. Verify existing Chrome and Linux worker compatibility against the actual code before implementation.

## 6. Security and privacy

- Pair devices with explicit approval and revocable per-device credentials.
- Enforce library authorization on every listing, preview and file request. Treat filenames, thumbnails and timestamps as private data.
- Use authenticated encrypted transport and validate server identity. Origin checks alone are insufficient authentication.
- Reject path traversal, arbitrary filesystem paths, oversized transfers and unexpected content. Verify hashes before exposing staged files.
- Limit transfer concurrency and disk usage. Use atomic writes and clean up abandoned partial files.
- Provide a way to revoke devices, stop sharing and remove cached copies. Explain that revocation cannot erase copies already downloaded by another device.
- Keep diagnostic logs free of credentials and file contents. Document what metadata leaves the device.

## 7. Community storage, later

A community pool requires a separate design review. Encrypt files client-side with keys controlled by the owner before sending replicas to untrusted peers. Use authenticated encryption, per-object keys and integrity verification. Storage nodes receive opaque objects and limited routing metadata. Keep encryption keys away from storage peers.

Define placement, replication, repair, availability targets, quotas, consent, abuse reporting, legal obligations, cost limits and deletion/retention behavior. Replicas may persist until peers reconnect or retention expires. Explain those limits before enrollment. Consider a managed relay for unreachable peers only after estimating bandwidth costs and setting abuse controls.

Tailscale is suitable for the owner's private prototype. Independent customers do not automatically share a tailnet. A public service would need its own enrollment, discovery and authorization design or a separately evaluated network provider.

## 8. Delivery milestones

| Phase | Deliverable | Acceptance evidence |
|---|---|---|
| 1 | Local metadata schema and shelf states | Original save time and file identity survive restart; old local files remain accessible. |
| 2 | Paired Windows/Linux workers | Approved devices list selected files; unpaired requests fail; offline state is accurate. |
| 3 | On-demand transfer and drag-out | Cross-device file hash matches; interrupted transfer retries safely; local drag works on both OSes. |
| 4 | Optional sync and recovery | Quotas enforced; edits and deletions reconcile; restart and reconnect tests pass. |
| 5 | Community storage feasibility | Threat model, consent design, cost estimate and small isolated encrypted-replica trial reviewed before rollout. |

## 9. Open decisions

- Whether discovery is peer-to-peer or uses a minimal coordination service.
- How to resolve simultaneous edits and how long to retain deletion tombstones.
- Whether previews are generated locally or transferred with metadata.
- Which file types and sizes are supported in the initial transfer trial.
- Whether public storage participation offers enough benefit to justify operational and privacy costs.

## 10. Scope of this record

This proposal records a direction for review. No worker, extension, network service, release or payment setting is changed by this document. Begin with a private two-device prototype and keep existing local functionality available.
