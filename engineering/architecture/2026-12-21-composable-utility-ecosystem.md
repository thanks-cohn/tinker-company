# Tinker & Co. — Composable Utility Ecosystem

**Record ID:** TC-ECOSYSTEM-20261221-001  
**Date:** 2026-12-21  
**Owner:** Tinker & Co. — Product Strategy & Software Engineering  
**Status:** Company direction and engineering baseline; implementation requires product-specific qualification  
**Revision:** 1.0

## 1. Mission

Build a universal family of affordable, exceptionally useful software that makes everyday computing and ordinary life easier. Reach people across professions, ages, languages, budgets and operating systems rather than concentrate exclusively on browser extensions.

**Customer promise: Buy one application for its standalone value. Every compatible application you add should make the applications you already own more useful.**

A free product must be genuinely sufficient for its advertised purpose. Owning four or five additional affordable products should feel like acquiring a substantially more capable personal computing environment, not paying repeatedly for fragmented features. The long-term aspiration is a portfolio of hundreds of excellent tools with meaningful interoperability, not hundreds of shallow installations.

## 2. Product and commercial doctrine

- Solve a coherent category of human problems. Combine related capabilities into one outstanding product; do not create a separate paid utility for every button.
- A product must justify its own purchase independently of the ecosystem. Aim for a one-time price around $3–$6 when economics permit; preserve already established product pricing and terms (including ReDown's $6.99 offer), and validate sustainable costs before promising perpetual services.
- Keep Chute / Chutey and its core worker free, with voluntary support consistent with the owner's proprietary-freeware direction. Do not turn the existing free product into a crippled trial.
- Make free tiers independently useful; make paid tiers compelling through additional real capabilities, automation and convenience, never artificial damage to free workflows.
- No additional interoperability toll for combining capabilities the customer already owns. Authorization and entitlement checks remain enforced at execution. Free capabilities remain free when called through another authorized product.
- No forced bundle, mandatory ecosystem installation or hidden account requirement. Support permanent access to the purchased local software version where feasible; distinguish version ownership from any future costly hosted service.
- Local processing, offline functionality, small hardware requirements, honest privacy practices, portable files, localization and accessible design take precedence over unnecessary dependencies.
- Pursue growth through genuine utility, repeat purchasing, quality and optional cross-product discovery rather than intrusive ads or lock-in.
- Keep proprietary implementation rights reserved unless the owner explicitly authorizes a different license. A documented interoperability contract is not permission to redistribute proprietary implementations.

**Economics:** gross revenue = paying customers × mean purchases per paying customer × mean realized price. At a hypothetical $4 mean price, five purchases generate $20 gross per customer; ten generate $40. These are arithmetic scenarios, not forecasts. Track fees, refunds, taxes, support, localization, maintenance and infrastructure separately. A product count or combinatorial integration count is never proof of demand.

## 3. Products are independently useful applications and typed engines

| Product / proposed domain | Standalone promise | Reusable capabilities |
|---|---|---|
| Chute / Chutey | Reliable drag-and-drop, shelf and content movement | Authorized staging, transfer, artifact handoff |
| ReDown | Authorized media acquisition | Inspect permitted sources, acquire media, report result |
| Snipar | Complete image capture, editing and fidelity workspace | Inspect, transform, convert, compress, redact, compare images |
| Document Studio | Scan, OCR, compose, sign, merge and manage documents | Document creation, extraction, rendering, compression |
| Media Studio | Trim, convert, join and prepare video | Transcoding, frame extraction, muxing, metadata |
| File Surgeon | Organize files, find duplicates and reclaim storage | Inventory, hash, compare, plan and apply file operations |
| Text Studio | Clean, transform, extract and organize text | Typed text transforms and extraction |
| Device Bridge | Authorized cross-device transfers and sharing | Pairing, staged transfer, transport |
| Audio Studio | Edit, clean, record and convert sound | Audio processing |
| Data Studio | Import, clean, convert and analyze structured data | CSV/JSON/tabular transforms |
| Language Studio | Translate and practice communication | Language operations with explicit local/remote boundaries |
| Automation Studio | Create and run personal workflows | User-authored native workflow orchestration |
| Digital Vault | Private documents and assets | Authorized encryption, storage and recovery |

These rows describe direction rather than a claim of shipped functionality. Combine complementary categories where user tests demonstrate a better product; do not force duplication. Preserve current Snipar free/editor and entitlement architecture and ReDown authorized-use constraints. Image capabilities such as OCR, background removal, target-size compression, upscaling, metadata removal and batch processing are candidates to qualify, not promised completed features.

Subsequent product families should expand into money management/shopping, home and kitchen, job seeking and work, freelancer and small-business administration, education, skilled trades, travel/transport, family and pets, accessibility, hobbies and creative work. Prioritize standalone customer value, reusable capabilities, real market differentiation and low recurring cost. Safety-sensitive, medical, financial and engineering tools require appropriate domain validation; do not imply professional assurance from generic calculators.

## 4. The Chutey worker: a long-lived, independently installed foundation

Evolve the existing native Chute worker through small, compatible versions toward an optional universal local orchestration layer. The existing shelf, staging, storage and drag operations must keep working at each step. The worker is not a browser extension service worker; it is a separately installed native application with its own lifecycle and permissions. Do not rename or replace the current working distribution without a migration and qualification plan.

Separate these logical layers:

1. **Product UI:** independent desktop, mobile, web or focused browser interfaces.
2. **Product engine/adapter:** owns its domain operations, schemas, license policy and tests.
3. **Local worker / capability broker:** authorized provider registration, discovery, typed dispatch, artifact transport, job lifecycle and native workflow composition.
4. **Platform transports:** OS-appropriate local IPC and, only when needed, narrowly scoped authenticated browser-to-native messaging or a narrowly scoped loopback service.
5. **Optional network layer:** explicitly paired devices and authorized encrypted transport, independently designed and opt-in, consistent with the [Chute Network proposal](../proposals/chute/2026-12-21-chute-network.md).

The core supports capabilities rather than hard-coding product pairings. A new compatible native engine may add value to native workflows without modifying an unrelated existing product. Provider failures must be isolated, and a missing worker, product, license, network or new operation must degrade gracefully. A user who only wants Chutey's shelf should not have to install a global suite.

### 4.1 Design browser extensions once around stable, bounded entry points

Minimize unnecessary extension releases by investing in clear, durable, versioned API boundaries from the start. Specify a narrowly defined primary purpose for each extension, and include all browser-side behavior and the relevant operation-specific routing and validation in its submitted package. The native worker and standalone applications can improve their own implementations independently within that contract.

For Chutey's existing shelf and transport purpose, evaluate explicit entry points for compatibility handshake, shelf listing, authorized item import, item retrieval/staging, transfer status, cancellation and drag preparation. Maintain the existing wire contract until the real implementation has been audited and adapters tested. For Snipar and ReDown, design their own limited operation groups consistent with their respective image and authorized-media purposes. These are candidate contracts, not the current API inventory.

- Negotiate protocol and supported operation versions; keep old clients functional without an update when compatible. Treat optional fields as optional; do not reinterpret old fields.
- Stable requests should describe permitted data and domain operations, not arbitrary commands, dynamically downloaded logic, scripts, executable plugins, selectors, browser actions or a generic native-operation proxy.
- Separate native-wide discovery and invocation APIs from the extension-facing allowlist. A newly discovered native engine is not automatically callable or visible from an existing browser extension. Native workflows may use user-approved capabilities without turning an extension into an unrestricted controller.
- An installed worker update may improve implementation, reliability, performance, OS support and compatible native-side behavior within the disclosed extension contract. New independent native features belong in their own native UI/clients until extension integration is explicitly reviewed and, where required, submitted.
- Do not claim that every future functionality change can avoid extension review. A change affecting extension logic, permissions, purpose, user data flows, advertised features or review-visible behavior must receive a release/compliance assessment; update the extension and submit for review when required. Do not use native messaging, external servers, feature flags or data-driven interpreters to conceal new extension functionality or circumvent review.
- A stable interface is an engineering goal, not a loophole. Chrome's [Manifest V3 requirements](https://developer.chrome.com/docs/webstore/program-policies/mv3-requirements) and [Program Policies](https://developer.chrome.com/docs/webstore/program-policies/policies/) require ascertainable functionality and restrict externally loaded execution logic. Recheck applicable store and OS rules before every release. Independently installed software is not an exemption for extension behavior.
- Publish clear companion requirements and reviewer instructions, including reproducible install/test steps, missing-worker behavior, privacy data flows and test access to paid functions without real charges whenever relevant.

**Boundary example:** an extension can continue requesting a documented file-staging operation while the native worker improves staging integrity and operating-system support. A separate native application can use a newly installed OCR engine. Automatically granting that OCR engine a new browser capability through generic worker discovery is not part of the original extension contract and must receive a separate compliance assessment.

## 5. Capability protocol baseline

Use machine-readable contracts (JSON Schema; OpenAPI where HTTP is used). Keep platform-independent domain operations distinct from transport implementation. Version both protocol and individual capability schemas. Public developer documentation may describe the contracts without distributing proprietary source.

Candidate native broker operations: provider registration, permitted capability discovery, capability version negotiation, invocation, job progress/status, cancellation, artifact access and structured diagnostic reporting. Browser-facing adapters expose only their explicitly reviewed subset, never the full broker.

Each provider manifest declares a stable product identifier, provider/version identity, operation identifiers, input/output schema versions, resource bounds, side effects, required permissions, entitlement class, locality (local or remote), cancellation support and compatibility range. Names are semantic and domain-specific, e.g. `image.resize`, `image.compare_quality`, `document.create`, `artifact.stage`. An identifier is not authorization.

Illustrative native-side request (design only):

```json
{
  "protocol": "tinker.capabilities/1",
  "request_id": "req-example",
  "capability": "image.resize",
  "capability_version": "1",
  "inputs": {
    "source": { "artifact_id": "artifact-example" },
    "width": 1920,
    "preserve_aspect_ratio": true
  }
}
```

The authenticated transport establishes the caller; a client-supplied identity or entitlement assertion is not trusted. Responses carry the request/job ID, status, typed outputs or a stable error code, retryability and sanitized diagnostics. Persist job and output before reporting completion when durability is promised. Handle idempotency, cancellation, timeout, retries with backoff and resource limits. No unrestricted shell, arbitrary URL fetch, filesystem path execution or executable payloads in this interface.

Artifacts use opaque authorized handles referencing worker-controlled data, accompanied by MIME type, byte length, content hash when appropriate, timestamps, ownership/access scope and lineage. Move large bytes through bounded streams or explicitly granted file handles, not giant JSON payloads. Verify actual content before trusting type or length; preserve originals, metadata policy and reversible operations where feasible. Treat user filenames, hashes, content and thumbnails as potentially private. Version workflow recipes and record execution provenance without retaining sensitive payloads in logs.

## 6. Trust, data and ownership

- Local-only by default; explicitly consent to external application communication, device pairing and cloud processing separately. Minimize data collection and preserve user control of artifacts.
- Use authenticated OS-appropriate IPC; if loopback HTTP is necessary, bind locally, enforce per-client credentials, origin checks, anti-CSRF/replay protections and scoped tokens. A localhost address or browser origin alone is not a trust boundary. Restrict native-messaging host IDs to authorized extensions.
- Provider identity and code provenance must be verified. Use least privilege, narrow per-capability permissions, isolated workers where practical, expiration and revocation, bounded queues, cancellation and quota controls. Never expose arbitrary host commands or unrestricted privileged filesystem access.
- Verify entitlement at the provider or trusted entitlement authority, not merely in UI or a caller's manifest. Support legitimate offline access to licensed local features through a documented signed-license policy. Do not unlock paid functionality for unlicensed users through another application.
- Use explicit confirmation and dry-runs for irreversible operations. Stage results atomically; preserve original assets; handle disk-full, permission errors, corrupted inputs, restarts and incompatible versions without silent data loss.
- Signed, verifiable installers and safe rollback procedures are release obligations. Supply-chain checks, dependency/license inventory, sanitized diagnostics and vulnerability remediation are baseline engineering work.
- Network capabilities must remain optional; no silent community storage or data sharing. Network proposals are subject to dedicated cost, privacy and abuse review.
- Publish understandable privacy notices, permission rationale, supported versions, compatibility matrix, export/backup and uninstall behavior. Never claim that a proposed feature, release, fix or verification is already complete.

## 7. Compounding customer value in practice

These are candidate native workflows, subject to actual capability support and user permission:

| Workflow | Compatible engines | Customer outcome |
|---|---|---|
| Prepare a visual report | ReDown (authorized source) → Media Studio (extract frames) → Snipar (resize/compare) → Document Studio (compose PDF) → Chutey (stage) | A shareable document from one user-started native workflow |
| Screenshot to searchable document | Snipar (capture/import, redact, OCR where supported) → Document Studio → Chutey | Fewer manual transfers; private content stays local |
| Receipt to bookkeeping archive | Document Studio (scan/OCR) → Money/Business Studio (categorize) → File Surgeon (organize) | A complete record with user review before categorization |
| Job application kit | Career Studio → Document Studio → Snipar (prepare permitted images) → File Surgeon | Reusable, export-ready materials |
| Cross-device project delivery | Snipar or Document Studio → Chutey/Device Bridge | Authorized staged artifact on a paired device |

With five compatible products there are ten pairwise combinations and 26 subsets containing at least two products. With 100, there are 4,950 pairs. These are mathematical possibilities, not validated integrations. Prioritize real workflows with meaningful measurable benefit over theoretical combinations.

## 8. Implementation roadmap: preserve the current products

| Stage | Work | Exit gate |
|---|---|---|
| 0 — Baseline | Audit actual Chute worker transports, versions, storage, permissions, endpoint inventory and existing extensions; inventory Snipar/ReDown interfaces and licensing. | Evidence-backed capability matrix and contract inventory; existing releases and user data unchanged. |
| 1 — Stable worker | Resolve installed-service reliability first, including storage probes and sanitized underlying errors; regression-test actual service accounts, filesystems and OS-specific packaging. | Existing shelf/drag/upload behavior succeeds on supported real installations; rollback and data preservation proven. |
| 2 — Compatibility contract | Define schemas, version handshake, artifacts, bounded jobs, permissions, entitlement policy and adapters around existing behavior. | Old extension/new worker, new clients/compatible old worker, missing-worker and unauthorized calls tested; no existing endpoint silently repurposed. |
| 3 — First native cross-product proof | Discover and invoke a narrow authorized Snipar image operation using a staged artifact; preserve original and verify output; surface diagnostics. | End-to-end local flow; lossless/quality assertions; cancellation, restart and entitlement enforcement. |
| 4 — Connected product family | Add document, media and file engines using the same contract; expose native workflow UI with optional discovery. | Measured user benefit, compatible versions, third-party contract tests, per-product store review. |
| 5 — Expansion | Extend to more domains, platforms, languages and separately reviewed network features; consider a public SDK and third-party provider program. | Documented partner trust model, cost controls, accessibility and qualification before release. |

Do not block safe existing product releases on speculative ecosystem work. Do not rewrite proven modules merely to adopt a proposed architecture. Each implementation work order should start with an inspection of the actual repository and relevant tests; the present record is not a code audit.

## 9. Release and investment criteria

Before approving a new product or paid capability, answer: What recurring problem does it solve? Who benefits beyond our existing customers? Why is its price justified even against free alternatives? Which existing engine can it reuse? Which new typed capability does it contribute? What two useful cross-product workflows become possible? What does it cost to support for years? Can it run safely offline? What would make it fail approval or compromise trust?

Track real conversion, refunds, retention, cross-product attach rate, workflow completion/time saved, capability reuse, integration compatibility, support incidents, crash/storage integrity, localization coverage and net contribution per purchase. Treat market size as a hypothesis to test, not a guaranteed return.

Use the existing [Chute release governance record](../release-governance/chute/2026-12-20-release-consolidation.md); preserve its backup, qualification and provenance requirements. See the [engineering checklist](ECOSYSTEM-WORK-ORDER-CHECKLIST.md) for acceptance criteria on each future work order.

## 10. Scope of adoption

This document records the company direction requested by the founder. It does not itself implement the worker, change existing repositories, authorize a store-policy workaround, change prices or licenses, certify releases, or publish new customer-facing claims. Product repositories must explicitly adopt/link the baseline in their own engineering instructions and progressively implement it through tested work orders.
