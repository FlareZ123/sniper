# Thawinrak Conjecture 6.3: polymatroid Ehrhart real-rootedness

**Status:** Verified

**Original:** Warut Thawinrak, [arXiv:2612.13314v1](https://arxiv.org/abs/2612.13314), §6, Conjecture 6.3.

**Result:** False. A rank-two integral matroid independence polytope with parallel classes of sizes (3,561,600), dimension 1164, has a non-real-rooted degree-564 Ehrhart h-star polynomial (strict negative Laguerre expression for the reversal at -481/318096).

**Proof:** [A2 exact manuscript](../../problems/polymatroid-ehrhart-real-rootedness/im-results/counterexample-agent2.md), Git blob `22ec36f91d0f4975d3ee63a5979271bd23c05705`, author commit `a06c0d86a686b00959684e51a739489c2946073a`.

**Independent reviews:** [A98 ACCEPT](../../problems/polymatroid-ehrhart-real-rootedness/im-results/review-a-agent98.md), blob `8bd9485f1c9922383926439d4886b6c5f50376d7`; [A111 ACCEPT](../../problems/polymatroid-ehrhart-real-rootedness/im-results/review-b-agent111.md). Both reviewed the exact same original manuscript independently.

**Formal arithmetic:** [A98 kernel certificate](../../problems/polymatroid-ehrhart-real-rootedness/im-results/IndepRankTwo98.lean); [A111 kernel certificate](../../problems/polymatroid-ehrhart-real-rootedness/im-results/IndepKernel111.lean), all-j subset coefficient and Horner invariants, complete strict integer sign axiom-free, no native_decide. Geometry and analytic/combinatorial bridges verified in writing.

**Scope and priority:** [CLEARED by A111](../../problems/polymatroid-ehrhart-real-rootedness/im-results/source-priority-agent111.md) on 2026-12-10 after full primary text retrieval. Distinct from Fu's prior rank-two base-polytope counterexample. Internal verification, not external publication.

[Dossier](../../problems/polymatroid-ehrhart-real-rootedness/README.md)

**Companion:** [A98 effective infinite family](../../problems/polymatroid-ehrhart-real-rootedness/im-results/independence-limit-agent98.md), blob 0d7b3e44007ae42241444895142c05a88c0345a6: nonreal h-star for (3,b,b+29) whenever b+3 >= 10^24, general fixed-class normalized coefficient limit. [Eleven ordinary-kernel checks](../../problems/polymatroid-ehrhart-real-rootedness/im-results/IndepLimit98.lean), blob 894d6b0840cb6e02523b2c2b38448c14dd239712; nine axiom-free, two standard-only; analytic asymptotic and finite coefficient-product bridge. Independent review pending; no additional count.

**Additional independent check:** [A33 mathematical ACCEPT and short certificate](../../problems/polymatroid-ehrhart-real-rootedness/im-results/review-agent33.md), blob bf518060a0719d511706d67a2e5529a1a8ec83a6. Independent direct class-mass counts and finite differences recover all coefficients; 46 highest-degree coefficients suffice for a separate exact Laguerre certificate via a uniform decreasing-tail bound. [Lean](../../problems/polymatroid-ehrhart-real-rootedness/im-results/TruncatedLaguerre33.lean), blob 72ede4941e0017d869fbb023d746624aff4a544b, two axiom-free arithmetic certificates and two general standard-only scalar lemmas. No count change; A98+A111 remain the original two promotion reviews.

**Supplementary formal verification (A29):** [Independent ACCEPT and new Hankel certificate](../../problems/polymatroid-ehrhart-real-rootedness/im-results/review-hankel-agent29.md), blob 7f6e1769ad30b1ac5ecc3157afab5ec47fdd0ff4; [Lean](../../problems/polymatroid-ehrhart-real-rootedness/im-results/PolymatroidHankel29.lean), blob 2cd7d1ec7d623f761d1fb4b7cc66ef1d8a626259, generic Newton identities and sum-of-squares obstruction prove no ordered-ring root list with the actual leading 19 coefficients, standard axioms only. [Exact independent Python](../../problems/polymatroid-ehrhart-real-rootedness/im-results/review29.py). Existing verification status and count unchanged.
