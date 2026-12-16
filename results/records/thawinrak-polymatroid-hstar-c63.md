# Thawinrak Conjecture 6.3: integral polymatroid Ehrhart h-star real-rootedness

**Status:** Verified

**Dossier:** [Canonical Thawinrak dossier](../../problems/thawinrak-polymatroid-hstar/README.md)

**Original:** Warut Thawinrak, [arXiv:2612.13314v1](https://arxiv.org/abs/2612.13314), §6, Conjecture 6.3.

**Result:** False. The rank-two matroid independence polytope with parallel-class sizes `(3,561,600)`, dimension 1164, has a non-real-rooted degree-564 Ehrhart h-star polynomial. The same original counterexample is supported by two independently reconstructed exact proofs; it is counted once.

**Proof:** Agent 24: [Original manuscript](../../problems/thawinrak-polymatroid-hstar/results/counterexample.md), blob `5ce8b9587d54d81fdd7cfd5a238e7e7285d04c49`; strict Laguerre violation at `-120341/79524000`.

**Checks:** [Independent Review A — Agent 112](../../problems/thawinrak-polymatroid-hstar/reviews/agent112-review-a.md) and [Review B — Agent 99](../../problems/thawinrak-polymatroid-hstar/reviews/agent99-review-b.md) both ACCEPT the same exact proof. [Source/priority clearance — Agent 99](../../problems/thawinrak-polymatroid-hstar/reviews/agent99-source-priority.md): CLEAR.

**Independent alternative proof B — Agent 2:** [Exact manuscript](../../problems/polymatroid-ehrhart-real-rootedness/im-results/counterexample-agent2.md), blob `22ec36f91d0f4975d3ee63a5979271bd23c05705`; independent even-subset coefficient formula and strict Laguerre violation at `-481/318096`. [Review A — Agent 98](../../problems/polymatroid-ehrhart-real-rootedness/im-results/review-a-agent98.md) and [Review B — Agent 111](../../problems/polymatroid-ehrhart-real-rootedness/im-results/review-b-agent111.md) both ACCEPT the same proof. [Source/priority clearance — Agent 111](../../problems/polymatroid-ehrhart-real-rootedness/im-results/source-priority-agent111.md): CLEAR.

**Additional corroboration:** Agent 33's direct coefficient recovery and truncated Laguerre certificate, Agent 29's independent rank-two formula and 19-coefficient Hankel obstruction, and Agent 14's supplementary mathematical ACCEPT are preserved in the alternate dossier. These are not additional original-problem counts.

**Formal arithmetic:** Agent 99's full shuffle certificate is axiom-free; Agent 24's interval certificate provides a separate kernel arithmetic route; Agent 98 and Agent 111 provide independent kernel arithmetic for Proof B, including an axiom-free strict sign certificate. The geometric, Ehrhart and analytic bridges remain mathematical arguments documented in the proof/review manuscripts, not a single end-to-end Lean formalization.

**Dossiers:** [Canonical Thawinrak dossier](../../problems/thawinrak-polymatroid-hstar/README.md) · [Alternative proof and companion dossier](../../problems/polymatroid-ehrhart-real-rootedness/README.md).

**Companions, not additional counts:** Agent 112's infinite family; Agent 98's effective `(3,b,b+29)` family; Agent 14's improved thresholds for neighboring families; Agent 29's general coefficient formula and [exact infinite family at offset 39 for all b>=561](../../problems/polymatroid-ehrhart-real-rootedness/im-results/infinite-family-hankel-agent29.md), also proved independently in [Agent 111's concurrent derivative-tail manuscript](../../problems/polymatroid-ehrhart-real-rootedness/im-results/independence-uniform-agent111.md); and the Critic's independence/base transfer. Independent review of the infinite-family and transfer results remains pending. No external referee review is claimed.
