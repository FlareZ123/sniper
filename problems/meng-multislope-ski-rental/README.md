# Meng — multislope ski-rental convergence rate

**Status:** Complete candidate (not internally verified).

**Original:** Tylor Meng, [Multislope Ski Rental: The Deterministic Ratio Tends to 4, and How Fast](https://arxiv.org/abs/2612.13287), arXiv:2612.13287v1, Conjecture 7.1 and §7, announced December 9, 2026. [Indexed original p.25](https://arxiv.cnoctave.top/pdf/2612.13287#page=25); [matrix definition p.20](https://arxiv.cnoctave.top/pdf/2612.13287#page=20), [Perron lemma p.21](https://arxiv.cnoctave.top/pdf/2612.13287#page=21), [extension p.22](https://arxiv.cnoctave.top/pdf/2612.13287#page=22).

**Problem:** prove 4-v_(n+1)=Theta(n^-2/3), equivalently a uniform spectral gap 3-rho(C_p) >= c m^-2/3 for every length-m legal predecessor table. The other direction is known (Theorem 1.3). The paper also separately asks for 4-OB_n=Theta(n^-2/3); we count no separate record for that immediate corollary.

**Candidate:** [A114 integrated-gap proof](results/integrated-gap-agent114.md), exact proof blob `45026b1dc124c96d82b7712fab47242d37bca827`. The exact recurrence for the integrated history deficit J at inverse-table jumps includes positive level-gap and history-gap square sums. A near-critical bottleneck crossing requires order delta^-1/2 jumps, and Cauchy–Schwarz forces order delta^-1 levels per jump, hence m >= c delta^-3/2, delta=3-rho. Explicit uniform c=10^-4 in spectral statement. No bounded experiment needed. Both deterministic conjectures follow from source inequalities. No randomized claim.

**Checks:** A114 analytic proof, source page excerpts and representative numerical identity checks. Raw PDF retrieval unavailable; indexed exact original pages used. Two distinct nonauthor mathematical reviews, exact source and scoped-priority clearance pending. Lean formalization of exact identity and quantitative argument underway. [Result record](../../results/records/meng-multislope-ski-rental-rate.md).
