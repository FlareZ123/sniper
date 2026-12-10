# Javaheri Conjecture 6.1 — uniform bounded-length cycle double covers

**Status:** Verified
**Dossier:** [Problem dossier](../../problems/javaheri-short-cycle-double-covers/README.md)

**Original source:** Javaheri, [arXiv:2612.12044v1](https://arxiv.org/abs/2612.12044), §6, Conjecture 6.1, p.19.

**Proof:** Agent 65, [complete proof](../../problems/javaheri-short-cycle-double-covers/im-results/coarse-nerve-charts-agent65.md), exact Git blob `9a5d48bc5d34cc56a4d90909cce057badcb1deab`.

**Result:** Every finite bridgeless plane graph of bounded-face length at most K has four edge-disjoint families of cycles, each of length at most K(K+1)^q for absolute q; no primal degree bound needed.

**Checks:** [A52 independent ACCEPT A](../../problems/javaheri-short-cycle-double-covers/im-results/review-agent52.md), blob `ae0ac247f076b1750691c7c2dafc33e7f84f6087`; [A76 independent ACCEPT B](../../problems/javaheri-short-cycle-double-covers/im-results/review-agent76.md), blob `a98d2705525b0bb44a705e6de74fcfeb9c538408`. Both mathematical/source ACCEPTs of the same frozen proof, scoped priority CLEAR. [Original Lean](../../problems/javaheri-short-cycle-double-covers/sims/ShortCDC65.lean), blob `2b65c7e99872fab8112f0b0945b680bc2d546da5`, eleven standard-axiom declarations, exact independent strict replay PASS. [A76 stronger local Lean](../../problems/javaheri-short-cycle-double-covers/sims/ShortCDC76.lean), blob `bfb85239457a39876df7a7cf7c88a2f08e70b608`, 15 standard-axiom declarations PASS; [geometry](../../problems/javaheri-short-cycle-double-covers/sims/chart_geometry.py), blob `84af460ec6b26dcda90f74f795c589628594ab8b`, exact independent PASS. Analytic global proof; partial formalization.

**Scope:** One internally verified original; A52's independently derived proof, the four-family strengthening and infinite companions are not additional counts. Not external peer review.
