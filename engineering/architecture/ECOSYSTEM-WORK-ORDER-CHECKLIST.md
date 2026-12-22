# Tinker & Co. — Required Ecosystem Work-Order Checklist

**Record ID:** TC-ECOSYSTEM-20261221-002 · **Date:** 2026-12-21  
**Applies to:** proposed new utilities, companion/worker changes and interoperability work orders  
**Authority:** [Composable Utility Ecosystem](2026-12-21-composable-utility-ecosystem.md)

Every Codex work order should include this checklist or explicitly identify non-applicable items with a rationale. For existing products, first inspect the real repository and preserve working features, prices, licenses, data and backward compatibility. This checklist is a planning and qualification standard, not proof that existing products satisfy it.

## Proposal

- [ ] Define the standalone user problem, cohesive feature bundle, target market and value compared with credible free alternatives.
- [ ] Record existing pricing/free functionality and ownership terms; do not change them without explicit authorization.
- [ ] Identify reusable engines and 1–3 valuable multi-product workflows. Avoid unnecessary new installations.
- [ ] Inventory existing APIs, schemas, permissions, trust boundaries, compatibility constraints and tests before adding interfaces.
- [ ] Separate extension-facing capabilities, native product capabilities and broker-only capabilities.
- [ ] Determine the narrowly scoped stable entries that genuinely belong to the product's primary purpose. No wildcard dispatcher, arbitrary executable input, remotely interpreted browser instructions or hidden feature expansion.
- [ ] Provide versioning, backwards-compatible defaults, provider discovery for authorized native clients, typed schemas, artifact ownership, job/cancel/error semantics, resource limits and provider-side entitlement checks.
- [ ] Specify behavior when the worker/provider/license/network is absent; preserve standalone/free workflows.
- [ ] Assess local IPC authentication, least privilege, consent, data flow, encryption, quotas, file safety and update provenance.
- [ ] State expected ongoing maintenance and hosting expense; ensure low-ticket pricing is sustainable.

## Chrome and other distribution channels

- [ ] Map each browser capability to its declared single primary purpose, manifest permissions, listing and reviewer-visible behavior.
- [ ] Bundle required browser-side logic in the extension. Keep extension operation allowlists fixed and reviewable; do not expose broad native broker access.
- [ ] Verify current policies: [Chrome MV3 requirements](https://developer.chrome.com/docs/webstore/program-policies/mv3-requirements), [Chrome Web Store policies](https://developer.chrome.com/docs/webstore/program-policies/policies/), and relevant OS/store requirements.
- [ ] Document whether changes are internal to an independently installed native app or affect the reviewed browser product. Re-submit the extension when required; never use the worker to circumvent review.
- [ ] Include reviewer setup and reproducible workflows, including paid feature test access without real payment when applicable.
- [ ] Document account, permission, data processing, pricing, offline and companion requirements accurately.

## Qualification

- [ ] Run old-client/new-worker and compatible new-client/old-worker tests; prove rollback and missing/incompatible capability behavior.
- [ ] Verify authorization rejection, entitlement consistency, malformed input, denied permissions, cancellation, retries, disk-full, OS errors, process restart and concurrent resource limits.
- [ ] Verify new artifacts and originals, format/fidelity requirements, atomic persistence and durable records where promised.
- [ ] Test actual supported installed environments/service identities, not only laboratory mocks; report unsupported OS/version combinations.
- [ ] Prove at least one independently useful user flow plus one meaningful authorized cross-product flow where relevant.
- [ ] Record builds, commit SHAs, hashes, test results, limitations, reviewer notes and migration/rollback instructions. Do not declare untested features or platforms production-ready.
- [ ] Preserve archive/release governance; record discrepancies and approval decisions before distribution.

## Suggested work-order format

1. Goal and customer value.
2. Current implementation evidence (paths, versions, tests, gaps).
3. Invariants and explicit exclusions.
4. Interfaces and compatibility matrix.
5. Security, privacy and entitlement design.
6. Compliance and distribution impact.
7. Incremental delivery stages and acceptance tests.
8. Evidence, rollout/rollback, known limitations and owner decisions.
