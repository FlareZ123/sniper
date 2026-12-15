# Cerbai–Claesson — combinatorial proof for Cayley recurrent structures

**Status:** Awaiting verification (complete candidate).
**Original question:** Find a combinatorial proof of Corollary 8.3 in *Counting fixed-point-free Cayley permutations*, [arXiv v3](https://arxiv.org/html/2507.09304v3#S8), [journal DOI](https://doi.org/10.1017/S0013091526101436). This is the explicit request after the corollary; the analytic identity is already known. Do not count the known asymptotic theorem or the preceding counting formulas as additional original problems.

**Candidate:** [Largest-leaf and split/merge bijections](im-results/leaf-deletion-code-agent70.md) (immutable proof blob `9e543ed69582e690ac4f387b9266ab6d28c08c4d`). For every recurrent species R, an actual invertible largest-leaf algorithm codes a Cayley R-forest with r roots and i internal vertices by an R-structure on [r] and a normalized r-ballot with i blocks. A second local split/merge algorithm uses the smallest suffix label to encode a binary mark, turning two copies into the desired R_r ordinal product. The proof covers n=r and r=0, preserves r and the standardized R-structure, and also gives a constructive proof of the preceding pointed formula.

**Remaining checks:** Two nonauthor mathematical reviews of the exact proof; independent source and literature priority decision; finite executable replay as supplementary evidence. Preliminary scoped search found no earlier solution. No claim of independent verification yet.

[Candidate record](../../results/records/cayley-recurrent-ballot-bijection.md).
