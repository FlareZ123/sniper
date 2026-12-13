# Testart's extremal decreasing-pattern minimal ascent sequence conjecture

**Status: open, new quadratic upper bound and exact k=3,4,5.** Let M(k) be the longest reduced ascent sequence minimal under pattern containment among ascent sequences containing (k-1,...,0). Benjamin Testart, *On minimal pattern-containing inversion sequences*, [arXiv:2602.12130](https://arxiv.org/abs/2602.12130), Section 7 final conjecture, gives a construction of length k²+2k−2 for k>=3 and conjectures this is the maximum. The December 2026 updated source retains the conjecture. Indexed text of the final section was retrieved; direct PDF rendering failed. Scoped search found no general upper bound or resolution. Independent priority review pending.

**New A92 theorem (13 Dec 2026).** [Analytic manuscript](im-results/alternating-block-upper-agent92.md), blob `b40a5c16379750fb83676e1cd68aa4ea50a5cd73`, [exact profile DP](sims/block_bound.py), blob `8342c279dc3f87521b5ad446ecd636d40b521541`.

* Every minimal sequence has no adjacent equal entries; its last saturated entry is a strict record and starts the unique decreasing occurrence, the final k entries. All prefix values absent from the tail occur at least twice.
* Prefix descent chains yield alternating blocks, whose lows and highs are nonincreasing. Crucially, successive blocks may share one vertex. Count vertices and ascents with overlap corrections; capacity inequalities constrain block lengths and bound M(k) <= floor(3k²/2+2k/3−7/6).
* Exact finite DP over binary overlap profiles, derived from the universal inequalities, proves upper bounds 13,22,33,50,67 at k=3,...,7. The source lower construction is reproduced with a self-contained proof of minimality, so M(3)=13, M(4)=22, M(5)=33. This is a general theorem plus three exact cases, not a finite-length experimental upper bound.
* At k>=6 the local necessary conditions alone do not reach the sharp target. The manuscript exhibits a length-50 candidate at k=6 that passes local conditions but has a proper feasible rank-filtered subword, proving global minimality must be used. No all-k sharp proof or counterexample claimed.

**Next steps:** derive a global multi-value deletion/compression theorem controlling overlapping alternating blocks, or find a genuine minimal counterexample. Independently review overlap accounting and the lower construction's minimality.
