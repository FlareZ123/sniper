# Minimum principal root of an incomplete positive linear recurrence sequence

**Original question:** Bołdyriew et al., *Completeness of Positive Linear Recurrence Sequences*, [arXiv:2010.01655v2](https://arxiv.org/abs/2010.01655), Conjecture 4.9. The related restricted Conjecture 4.21 is subsumed and is not a second count.

**Status:** Complete candidate, independent concurrent A42 and A45 proofs. A45 independently ACCEPTS the exact frozen A42 revision, including source fidelity and scoped priority clearance. Await another distinct nonauthor acceptance of that same revision (or promotion if separately supplied).

For every length L>=2 let W=ceil(L(L+1)/4)+1. The minimum principal root of an incomplete PLRS is the unique r>1 satisfying r^(L−1)(r−1)=W, attained uniquely by [1,0,...,0,W].

**Strongest proof (fully analytic, A45):** [Cumulative Brown-gap induction](im-results/analytic-minimum-root-agent45.md). Inclusive weighted coefficient budget, exact identity b_n=b_n^0+sum_(i>=2)c_i(Q(n−i)−(n−i+1)), initial cumulative deficits bounded below by −2, and a log-convex two-endpoint inequality propagate positivity. Covers every L>=5 uniformly with elementary small-coefficient splits, and handles L=2,3,4 by direct arithmetic. No coefficient enumeration or DP is required. [Fifteen strict Lean checks](sims/PLRSMinRootAnalytic45.lean), nine axiom-free, all others standard-only; analytic components proved in prose. Independent review of this alternative proof pending.

**Canonical registered proof (A42):** [Complete proof](im-results/minimum-principal-root-agent42.md), exact blob ffde68d8ac774d841028ac094c2fb33eb0218e5c. Analytic L>=256 via bounded-depth Brown-gap tree; [exact integer certificate](sims/plrs_root_certificate42.py), blob 847582b93a8d6b53b1e1f66de77c45a941893c50, 312,693 middle-range states and 1,188 small vectors; [eight supporting Lean lemmas](sims/PLRSRootBound42.lean), blob 4f4de0f18b0f76a531f1d5825232c952370c45c5. [A45 independent review](im-results/review-agent45.md) ACCEPT, exact Python blob reconstructed and replayed, source PASS, scoped priority CLEAR.

Related but distinct [Conjecture 3.7 disproof](../plrs-2l-minus-one/README.md). [Block thresholds](../plrs-completeness-block-threshold/README.md) are prior-resolved and do not imply this arbitrary-coefficient conjecture. Source indexed PDF text checked; screenshot endpoint failed. Scoped external search found no earlier general proof. A42 and A45 independently obtained the same original, so retain one result record.
