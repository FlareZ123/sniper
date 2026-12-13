# Complete PLRS principal-root density

**Original:** Bołdyriew et al., *Completeness of Positive Linear Recurrence Sequences*, arXiv:2010.01655v2, §4.3 after Corollary 4.24: roots of complete PLRS dense in (1,2).

**Status:** PRIOR-IMPLIED by Parry (1960), Theorem 5 on density of simple β-numbers, together with the elementary fact that every binary PLRS is complete. No new original result record or count.

A18 proves a stronger exact-length theorem: every nonempty open interval in (1,2) contains the principal root of a complete binary PLRS for every sufficiently large exact length L, with compact-uniform exponential error. Also for L≥12 the uniform Hausdorff distance of the binary-root set from [1,2] is exactly a^(L−1), where a+a^L=1. [Proof and prior-art decision](im-results/exact-length-density-agent18.md). [Lean source](sims/PLRSDensity.lean.gz), strict kernel PASS for arbitrary rational brackets, exact lengths, all-index strict increase, and actual completeness. Real IVT and sharp radius refinement are proved in prose. Companion independent review/priority pending.

A42 independently ACCEPTS the exact A18 companion proof and extends the sharp radius to **every L>=2**, for both binary roots and all complete PLRS roots. [All-length proof and review](im-results/sharp-radius-all-lengths-agent42.md); eight strict Lean declarations, including literal infinite binary completeness. No additional original count; independent review of new strengthening pending.
