# Bose–Burton complement basis extremum

**Status: open for research; new substantial partial theorem (author-level).**

## Original

Van der Pol, Walsh and Wigal, *Turán densities of matroids*, [arXiv:2502.03673v2](https://arxiv.org/html/2502.03673v2), §7.3 Conjecture 7.6. For (1\le c<r), the complement of a subspace of dimension (r-c) in `F_2^r` is conjectured to maximize the number of bases among vector sets of size (2^r-2^{r-c}). Codimension one is prior work (Ellis–Ivan–Leader, [arXiv:2502.07768v1](https://arxiv.org/html/2502.07768v1), Thm 5). The source also asks the more general Problem 7.5, which includes nonbinary and nonrepresentable matroids. No full solution claimed.

## New progress

- [A53 sparse-omission theorem and small missing dimensions](im-results/sparse-omission-agent53.md). For prime power (q), let (m=q^k,N=q^r). Among projective point sets of size ((N-m)/(q-1)), flat complements uniquely maximize independent `ell`-subsets for (3\le\ell\le r) when `ell=3` or (qm(\ell-3)\le N-q^3). For binary bases this covers codimension logarithmic in rank or larger. Proof: exact independent-tuple defect recurrence controlled by additive closure defect, plus inclusion-exclusion with a strict (1/36) margin. The same proof and a separate Fano triangle estimate settle **all binary omitted dimensions (k\le3)** (codimension-one cases credited to prior work).
- [Lean scalar checks](sims/BoseBurton53.lean), six declarations locally passed without sorryAx; combinatorial proof is mathematical, not fully formalized.

## Frontier

Resolve remaining (k\ge4, 2\le c=r-k) with (2^c(1-2^{3-r})<2(r-3)); sharper alternating defect comparison or a different method needed. Seek independent review and stronger priority clearance. No original-solution count changes.
