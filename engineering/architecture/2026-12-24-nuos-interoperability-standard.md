# nuOS — Interoperability, compatibility and enduring utility standard

Date: 2026-12-24. Status: proposed company architecture and commercial direction; not a ratified or implemented API specification.

Company use only. All rights reserved. Public visibility does not grant permission to use company materials or ideas; see [RIGHTS.md](../../RIGHTS.md). Any future public SDK or implementable standard requires an explicit licensing decision.

## Mission

Reduce the recurring cost of digital living by providing eight to ten independently useful, affordable, interoperable applications covering common personal and professional workflows. Build the operating environment from applications inward. nuOS is a portable computing environment above host operating systems, not initially a replacement kernel. Sell continuity rather than obsolescence: preserve user investments while incorporating successive technology waves, including AI, agents, storage and remote computing. Target demonstrated customer expenditure and unmet needs, not trends alone. Adoption and profitability are objectives, not guarantees.

## The new paradigm: a transportable desktop

The founder's dream is a fully transportable, portable desktop experience delivered through a browser and the addition of only a handful of extensions. The physical computer should become an interchangeable host rather than the permanent home of a user's digital life. A user should be able to move between compatible Windows, Linux, macOS and Chromebook environments, restore their authorized workspace, and continue working with familiar tools, documents, layouts and workflows. Remote sessions and optional native workers extend this model when browser capabilities are insufficient.

The emerging paradigm combines AI-assisted software development, mature reusable software foundations, standardized browser runtimes and stable application contracts. It changes the economics of building a productivity ecosystem: small teams can assemble substantial applications rapidly, then spend their engineering effort on security, interoperability, testing, fidelity and longevity instead of repeatedly building infrastructure from scratch.

**Early evidence (founder-reported): PaintX and Certified! were each developed to a substantial working foundation in one day.** PaintX's foundation is considered complete by the founder; Certified! is mostly complete. These milestones illustrate the potential speed of the development approach, not proof of production readiness, independent qualification or a universally repeatable one-day delivery schedule. Existing foundation licenses and upstream provenance must be respected.

The opportunity is to compound this speed through shared, stable interfaces: each new application should integrate with the existing ecosystem without requiring a new desktop, incompatible file formats or bespoke integrations with every other application. The browser and its extensions form the common delivery environment; a dependency-light JS/TS core preserves application behavior, while C, Rust and selectively C++ support native workers and desktop services where necessary.

A portable nuOS workspace should preserve application identifiers and versions, document and asset references, authorized storage connections, preferences, layout, and recoverable session state through documented, versioned workspace manifests and optional encrypted synchronization or user-controlled export/import. Credentials and device-specific permissions must not be copied indiscriminately; users reauthorize where necessary. Large or remote assets remain subject to availability, bandwidth and permission constraints. Running remote processes may require reconnection rather than migration. Browser and extension compatibility must be verified explicitly.

The commercial goal is to reduce the cost of everyday computing while making each new generation of technology accessible through the same dependable environment. Users should be able to adopt a new AI provider, storage service, professional tool or remote computing workflow without sacrificing their existing investment in applications or data. nuOS should remain useful independently of its optional online services.

## Portfolio and status

Founder-reported status, not independent release certification:

| Product | Status | Proposed interoperability |
|---|---|---|
| Certified! | Mostly done | Document/certification capabilities; confirm exact scope against implementation before specifying |
| PaintX | Existing functional foundation; premium and store qualification separate | Image import, edit, layers, export, recipes |
| Chute / Chutey | Existing; Chutey is mascot/brand | Authorized asset intake, drag/drop, transfer, worker handoff |
| ReDown | Existing | Authorized media acquisition and asset handoff |
| Frames / FrameChute | Existing work; extraction and independent packaging needed | Multi-media timelines/workspaces, synchronized playback, portable project archives |
| Snipak | Existing developer preview | Image editing, capture, authorized write-back |
| Click2Cloud | Existing project | Authorized cloud transfer; verify actual capabilities |
| Atlas | Desired / proposed | Unified local/cloud navigation, graphmarks, federated visual search |
| Document and knowledge workspace | Desired | Text, Markdown, documents, portable knowledge |
| Data workspace | Desired | Tables, spreadsheets, structured data |
| Intelligence and automation workspace | Desired | Provider-neutral AI and agent orchestration |
| nuOS desktop / developer workspace | Desired | Portable windows, workspace state, terminal and remote computing |

The eight-to-ten core application target is a product planning goal, not a requirement to merge or retire existing products. Overlapping applications may coexist. No product is represented as store-approved or fully interoperable by this record.

## Permanent architecture

Prefer JavaScript and TypeScript for application logic, browser extensions, SDKs and portable interfaces; standardized browser APIs before dependencies. Avoid new WASM, native dependencies and remote processing in ordinary browser applications unless a documented exception is justified. Native desktop apps and workers may use C for stable interoperability boundaries, Rust for memory-safe systems work, and C++ where mature libraries or performance warrant it. Web Workers are distinct from native workers. Language choice alone does not guarantee longevity.

Separate domain logic, presentation, persistence, transport and entitlement. Applications must run independently; optional services extend rather than define their utility. Use replaceable adapters for browsers, OSs, cloud providers and AI. Evaluate daedalOS as desktop shell inspiration/base, WebVM as optional WASM-based Linux execution, Apache Guacamole as optional server-backed RDP/VNC/SSH gateway, and Tailscale as optional authorized private networking. Review licenses, security, resource limits and redistribution before adoption. None is a required core dependency. Browser sandbox and host permissions remain intact.

## Proposed nuOS interoperability and compatibility standard (NICS)

Working name; version 0 design. Normative requirements become binding only upon approval of a versioned specification.

- Capability discovery: stable application and operation identifiers, supported schema versions, permissions, entitlement requirements, input/output media types and limits. Do not assume every installation exposes every capability.
- Versioned contracts: additive compatible changes within major versions; explicit negotiation, deprecation periods, adapters and migration tests for breaking changes. Preserve historical fixtures and supported readers. No silent semantic changes.
- Portable data: documented JSON schemas, UTF-8, standard media formats, versioned project manifests, content hashes and explicit ownership/provenance. Large assets use authorized streams or opaque handles, not base64 by default. Preserve originals unless user explicitly authorizes overwrite.
- Operation envelope: protocol version, request ID, caller identity, capability ID, typed parameters, scoped resource handles, deadline and optional idempotency key. Responses carry typed results or stable error codes; asynchronous operations expose progress and cancellation. Define retry semantics per operation.
- Transport independence: local in-process calls, extension messaging, native messaging, authorized local IPC and authenticated remote transport are adapters. No arbitrary command execution, unrestricted filesystem access, ambient credentials or implicit trust.
- Security: deny by default, validate at runtime, least privilege, explicit consent for sensitive actions, authenticated peers, scoped expiring grants, revocation, audit trails, origin checks, path traversal protection, resource limits and untrusted-content isolation. Agents have no greater permissions than authorized users. Destructive writes and external sharing require explicit authorization.
- Entitlements: free standalone functionality, basic file exchange, portability, and documented interface discovery remain available. Premium may unlock advanced cross-app workflows, batch orchestration and automation. Enforce entitlements at operation dispatch, not only UI. Verified purchase service may use Stripe; no secrets in clients. Preserve access to existing documents and exports if entitlement is lost. Offline licensing behavior requires explicit design.
- Determinism: specify observable behavior, rounding, ordering, serialization, errors and side effects; isolate time, randomness, network and hardware-dependent operations. Test deterministic core behavior and bounded tolerances where appropriate.
- Compatibility: machine-readable schemas and capability manifests, reference SDK, golden fixtures, contract tests across versions, cross-app integration tests, malformed-input/security tests, offline tests and reproducible builds. Maintain a published compatibility matrix internally. No compatibility claims without evidence.
- Longevity: archive source, licenses, pinned dependencies, build tools, test vectors and migration documentation. Prefer stable standards; review dependencies and exceptions. Maintain security updates and an agent-auto-upkeep workflow with human approval for release and breaking changes.

## Initial implementation sequence

1. Inventory actual APIs, project formats, permissions, licensing, dependencies and release status in every existing repository. Record gaps; do not invent capabilities.
2. Extract Frames into a self-contained build while preserving functionality and provenance. Establish its portable archive and asset contracts.
3. Define minimal shared schemas and a dependency-light JS/TS reference SDK; use adapters around existing APIs before rewriting. Pilot Chute to PaintX/Snipak asset intake, then ReDown to Frames and authorized Atlas storage handoffs. Certified! participates after scope verification.
4. Test free and premium modes, independent operation, version negotiation, cancellation, consent, offline behavior and authorized write-back. Publish compatibility evidence internally.
5. Expand to portable desktop/workspaces and optional remote infrastructure. Introduce third-party SDK governance only after rights and security review.

## Commercial strategy

Free useful applications maximize reach; affordable one-time premium upgrades (illustrative $4.99–$6.99, existing product prices unchanged) monetize advanced functionality and integration. Optional bundles, hosted synchronization, enterprise support, marketplaces and managed compute may add revenue. Meter or separately price services with recurring costs; do not promise unlimited hosted AI or storage on a small lifetime purchase. Keep basic interoperability accessible to encourage standard adoption. New offerings should reuse existing contracts and distribution, not fragment the ecosystem.

Illustrative cohort model: unique acquired users × paid conversion × average purchases per payer × average price. At 10 million users, 5% conversion, four purchases and $4.99, gross lifetime cohort revenue is $9.98M; at an assumed 65% operating margin, $6.487M operating profit. These are scenarios, not forecasts; acquisition, fees, refunds, support, security, taxes and timing matter. Pairwise integrations grow as n(n−1)/2 but value does not automatically follow. Shared contracts reduce bespoke integration work.

## Governance and acceptance

Maintain an API registry, architecture decisions, compatibility policy, ownership and security review, release gates and reproducible qualification evidence. Avoid gratuitous rewrites and preserve existing free functionality. Each product remains independently installable and maintainable. No automatic publication, pricing changes, license grants, or production deployment from this proposal. Review market demand, cost to serve, security and engineering capacity before each expansion. The long-term goal is a trusted standard that users and developers choose voluntarily, not lock-in or guaranteed market dominance.
