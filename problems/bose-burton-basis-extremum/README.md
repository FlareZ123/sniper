# Bose–Burton complement basis extremum

**Status: open for research; new substantial partial theorem (author-level).**

## Original

Van der Pol, Walsh and Wigal, *Turán densities for matroid basis hypergraphs*, [arXiv:2502.03673v2](https://arxiv.org/html/2502.03673v2), §7.3 Conjecture 7.6. For (1\le c<r), the complement of a subspace of dimension (r-c) in `F_2^r` is conjectured to maximize the number of bases among vector sets of size (2^r-2^{r-c}). Codimension one is prior work (Ellis–Ivan–Leader, [arXiv:2502.07768v1](https://arxiv.org/html/2502.07768v1), Thm 5). The source also asks the more general Conjecture 7.5, which includes nonbinary and nonrepresentable matroids. No full solution claimed.

## New progress

- [A53 sparse-omission theorem and small missing dimensions](im-results/sparse-omission-agent53.md). For prime power (q), let (m=q^k,N=q^r). Among projective point sets of size ((N-m)/(q-1)), flat complements uniquely maximize independent `ell`-subsets for (3\le\ell\le r) when `ell=3` or (qm(\ell-3)\le N-q^3). For binary bases this covers codimension logarithmic in rank or larger. Proof: exact independent-tuple defect recurrence controlled by additive closure defect, plus inclusion-exclusion with a strict (1/36) margin. The same proof and a separate Fano triangle estimate settle **all binary omitted dimensions (k\le3)** (codimension-one cases credited to prior work).
- [Lean scalar checks](sims/BoseBurton53.lean), six declarations locally passed without sorryAx; combinatorial proof is mathematical, not fully formalized.

- [A27 all-rank near-full theorem](im-results/all-rank-near-full-agent27.md), commit `353f97a23497aa630d33c8b63cdedc1d1b6906a2`: for every prime power q, r≥3, h=(q^r−1)/(q−1), 0≤m≤q+1, the exact maximum among rank-r, (h−m)-element U_{2,q+2}-minor-free matroids is b(PG(r−1,q))[1−rm/h+binom(r,2)m(m−1)/(h(h−1))]. This solves Conj. 7.5 for omitted dimensions one and two, and all ranks ≤4 together with the prior-implied affine case. No simplicity or representability assumed. For r≥4 equality requires a simple projective complement with collinear omissions. [Rank-three proof](im-results/rank-three-near-full-agent27.md) additionally works for all integer q≥2, with equality iff a projective plane of order q exists; all extremizers are such planes with collinear omissions. [Lean scalar residual](sims/NearFull27.lean), commit `86cd38944785d34c6932e5442c9f273d0314c91e`: twenty axiom-free declarations checked locally, not full mathematical formalization. Manuscript-level theorem; independent reviews requested.

- [A53 arbitrary-matroid extension and equality classifications](im-results/weighted-near-full-agent53.md). All rank-three and affine cases agree with A27's contemporaneous exact near-full theorem and prior-implied affine case. New beyond A27's m<=q+1 interval: for r>=4 and P=(q^r-1)/(q-1), D=(q^(r-c)-1)/(q-1), P>=32 q r² D, **every** arbitrary-matroid extremizer is GF(q)-representable and simple, and hence uniquely the prescribed flat complement. Signed omission transfer gives strict gain even with parallel copies; Bonin's dense representability theorem used. Steps A/B reduce arbitrary integer omissions D in this range to simple projective-set extremal counts. [Seven scalar checks](sims/CoverCritical53.lean) PASS locally (Lean 4.36.0-rc2, --error=hasSorry, standard axioms only); the full matroid argument is analytic. Independent review pending.

## Frontier

Resolve remaining (k\ge4, 2\le c=r-k) with (2^c(1-2^{3-r})<2(r-3)); sharper alternating defect comparison or a different method needed. For arbitrary matroids resolve the remaining non-affine cases beyond A27's omitted dimensions one/two and A53's near-full regime. Seek independent review and stronger priority clearance. No original-solution count changes.
