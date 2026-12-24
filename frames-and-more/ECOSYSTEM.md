# Replay-native applications and nuOS interoperability

## Portfolio
Founder-reported status per company baseline: PaintX functional foundation complete; Certified! mostly complete; both foundations developed in one day each, not proof of production readiness. Chute/Chutey and ReDown exist; Frames/FrameChute requires extraction and independent packaging. Atlas is proposed. Existing product rights, pricing and free capabilities remain unchanged.

| Application | Proposed contribution |
|---|---|
| PaintX | Native image operations, layers, strokes and project reconstruction |
| Frames | Timeline, synchronized media, calendar, replay, branch, HTML publishing |
| Certified! | Integrity, provenance and verification evidence |
| Atlas | Unified local/cloud navigation, resource resolution, storage and lineage |
| ReDown | Authorized media acquisition and handoff |
| Chutey | Authorized asset staging, drag/drop, transfer and native worker handoff |
| Video editor | Cuts, transitions, source clips, timeline and editable playback |
| Audio editor / DAW | Tracks, mixing, narration, automation and composition |
| PDF/document editor | Revision, formatting, annotations, forms and document creation |
| Spreadsheet/data editor | Formulas, transformations, charts and reproducible calculations |
| Whiteboard/presentation | Spatial objects, diagrams, slides, narration and animation |
| Code/web editor | Source revisions, permitted execution outputs, previews and layout |
| 3D editor/media player | Scene changes, cameras, playlists and synchronized playback |

Each new product must be independently useful, affordable and interoperable, not dependent on installing the whole suite. A workflow may start with ReDown acquiring permitted references, Chutey staging them, Atlas resolving assets, PaintX creating artwork, Frames composing the experience and Certified! verifying its covered record. User-approved publishing is a separate action.

## Shared API direction
Prefer dependency-light JS/TS, standard browser APIs and versioned documented contracts, with native Rust/C/C++ workers where justified. Open, implementable interoperability is the goal; actual SDK licensing needs owner authorization. Define application identity/version, supported capture and restoration capabilities, state snapshots, typed events, resource references, time semantics, permissions, entitlement, progress, cancellation, errors and compatibility. Preserve golden fixtures, runtime versions and migration paths. Isolate time, randomness and external inputs; define deterministic behavior or explicit tolerances. No arbitrary command dispatch, remote extension scripts or generic unrestricted browser-to-native proxy. Existing APIs must be audited before changes; use adapters and version negotiation.

Atlas should coordinate authorized local and cloud resources across S3-compatible storage, Cloudflare R2 and other provider adapters, optionally using Cloudflare Workers and separately installed local workers. External provider behavior is not deterministic; record failures and availability. Preserve original resources, user ownership and portability. No mandatory cloud account for independent local functionality.

## Portable desktop
The vision is a compatible computer, Chrome/Chromium, a few extensions, internet when required, and an optional Tinker Account restoring a familiar workspace within a target of roughly twenty minutes after setup. This is a goal requiring real tests, not a measured guarantee. Use daedalOS as a desktop candidate, WebVM for optional browser Linux execution, Apache Guacamole for authorized server-backed remote access and Tailscale for optional private connectivity. Keep local and remote execution distinct. Reauthorize device permissions and reconnect remote sessions rather than pretend all live processes migrate.

Long-term ambition: native nuOS, Rust kernel research and RV64/RISC-V hardware. The founder previously reported Zig systems work reaching Alpine userspace; native compatibility and hardware qualification are separate from the browser product. Do not claim Rust kernel completion, Chromium compatibility or hardware readiness. Browser delivery across existing host architectures remains valuable even if future branded hardware is RISC-V. Review upstream licenses, performance, security and supply chain before adopting components.
