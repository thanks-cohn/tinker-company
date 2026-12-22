# Repository guidance for Codex and other engineering agents

This repository is Tinker & Co.'s corporate engineering record.

Before preparing a new product, worker change, browser-extension integration or ecosystem work order, read:

1. [Composable Utility Ecosystem](engineering/architecture/2026-12-21-composable-utility-ecosystem.md)
2. [Ecosystem Work-Order Checklist](engineering/architecture/ECOSYSTEM-WORK-ORDER-CHECKLIST.md)

For Chute-related work, also read the applicable records under `engineering/proposals/chute/` and `engineering/release-governance/chute/`.

- Treat products as independently useful applications and versioned domain engines. Preserve existing free functionality, product pricing, proprietary rights, and user data unless the owner explicitly authorizes a change.
- Favor backward-compatible, purpose-limited extension entry points and independently evolving native components. Never use the worker or an interpreted remote instruction stream to evade store policies or disguise extension behavior.
- Inspect actual implementation before claiming capabilities. Keep proposed direction, verified release evidence and implementation status distinct.
- Follow the work-order acceptance checklist; document exceptions and unresolved decisions. This guidance does not automatically apply to separate repositories unless they adopt it; reference the company baseline when preparing their work orders.
- Preserve historical records and archive integrity. Use incremental changes and do not remove working release assets without separately verified authorization and backup.
