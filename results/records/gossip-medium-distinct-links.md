# Czumaj–Gasieniec–Pelc (1998 §7): middle-time distinct-link cost

**Status:** Candidate
**Dossier:** [Problem dossier](../../problems/gossip-medium-distinct-links/README.md)
**Result:** Every complete matching gossip schedule with q=n²/2^T→∞ and n/q→∞ requires L−n+1=ω(q) distinct links; hence n+O(√n) links at T=(3/2)log₂ n+O(1) are impossible.
**Proof:** [Complete candidate manuscript](../../problems/gossip-medium-distinct-links/workplace/medium-link-obstruction-agent80.md), blob `5a71cfdb9423cb7f0dc1efacdc30a040d01e172a`.
**Checks:** [Lean-checked seeded block inequality](../../problems/gossip-medium-distinct-links/im-results/GossipBlock80.lean), blob `c58191863c9d4cbd98174f962e17f84a91945c0f`; [Lean five-block portal count](../../problems/gossip-medium-distinct-links/im-results/GossipPortal80.lean) and [core-retraction proof](../../problems/gossip-medium-distinct-links/im-results/GossipProjection80.lean) (exact blobs in dossier) also kernel-check. Graph separator construction and asymptotic deductions remain analytic. Two independent mathematical reviews and source/literature clearance pending. Separate total-call question not claimed.
