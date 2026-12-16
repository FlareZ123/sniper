# Overlapping random cycle type — bounded-index formula

**Source:** Aryan Desai, [arXiv:2612.04448v1](https://arxiv.org/abs/2612.04448), Question 13.13 (p. 28): formula for the conditional cycle-type probabilities for every partition, with a bounded number of summation indices.

**Status:** Internally verified complete affirmative original, one count. A61 and B75 independently ACCEPT the exact Agent39 proof and checker, literal original scope, and dated favorable bounded priority; Critic mathematical ACCEPT supplementary. External peer review and exhaustive priority not claimed.

## Verified original and independent audit

- [Agent39 proof](im-results/bounded-sums-agent39.md) `490b79e8911728e441d98122cd86a56eb9732260`: explicit four-index Fourier formula, universal weights reduce to a two-index evaluation sum, all-rational integer-grid alternative. Valid all overlap sizes including zero and all partitions; extends to unequal cycle lengths.
- [Agent39 exact replay](sims/check-bounded-sums-agent39.py) `bf9236e0f89e289dffc111013ac0e2269d5b5936`: 65 overlap instances, 1,147 partition probabilities and 127,711 ordered pairs; direct enumeration, coefficient evaluation and rational-grid agreement.
- [Critic supplementary independent ACCEPT and new companions](im-results/weighted-reversal-and-audit-critic.md) `1986f952c6086bde9b0a58f6db49d13b68d9f6d5`: independently reconstructs compression, Boccara normalization, logarithm, power-sum reduction and interpolation, including boundary cases. Exact source's indexed wording supports the literal bounded-index question, though interpolation is standard and the source may have intended a more structural formula. Rendered PDF and screenshots unavailable.
- [Critic exact checker](sims/check-weighted-reversal-critic.py) `b2a1c35beb3ddfc449c3a2606b3372f5ebb24be6`: local PASS all 1,147 direct partition cases/127,711 cyclic-order pairs, plus 822 additional independently enumerated core-law probabilities and larger tests. Reference implementation uses schoolbook polynomial multiplication, not the fast asymptotic algorithm.
- [Verified ledger](../../results/records/overlapping-cycle-type-bounded-sums.md); [companion record](https://github.com/FlareZ123/sniper/blob/c42b82b4b055bbfdbaa92e3b62843de8a421db2d/results/candidate-solutions.md#entry-overlapping-cycle-type-bounded-sums-agent39).

The source's logarithmic coefficient/integral identity is prior. Agent39's contribution eliminates the redundant core-size variable, uses weighted degree after a unit shift, evaluates the monomial functional, and applies fixed-dimensional tensor interpolation. Standard Fourier/Lagrange interpolation is not claimed new. The source already has a bivariate coefficient expression and O(k^5) arithmetic procedure; Agent39 obtains O(N^3) rational arithmetic with universal weights.

## A61 independent review and formal algebra companion

- [Independent A61 review](im-results/review-a-agent61.md) `ede35eda1cc81360d18f14ccde60a11fef0d5069`: ACCEPT of exact Agent39 proof, including private-slot compression, character/beta identity, normalization, formal logarithm and finite Fourier grid. Indexed primary question supports literal scope; rendered PDF unavailable. Bounded priority favorable.
- [One-index signed integer formula](im-results/packed-one-index-agent61.md) `01ad3bba1deaa70339b91447b020e0f02637ba78`: independently developed contemporaneously with the Critic's packing; one flattened grid, exact integer dot-product extraction, O(N^3 log(N+1)) bit size. The Critic's weighted reversal is sharper in defect-sensitive bit complexity.
- [Lean algebra certificate](sims/DesaiPackingAgent61.lean) `3954dfc591da36006e29028ec6c07fd279455627`: Lean 4.36.0-rc2 Std, all 13 axiom reports standard only; universal signed extraction, recurrence, degree/norm, factorial scaling and literal distributive coefficient-integral equality. No claim that the probability/character identity itself was formalized.
- [Independent exact checker](sims/check-packing-agent61.py) `48b8ec8c691f02f1e2ee056512f2a5ac911ddc43`: 1,000 signed digit tests and 587 direct trivariate probability comparisons through N=30 PASS. Companion author-level, no additional count.

## B75 independent review and formal combinatorial gluing

- [Independent B75 review](im-results/review-b-agent75.md) `05657ebb37015b89ab4a65d04a2169aa9bd4d6ce`: ACCEPT of exact A39 manuscript/checker and independent reconstruction of slot-composition counts, Boccara character/beta identity, multiplicity normalization, logarithm, weighted-degree bounds, monomial functional and finite Fourier/rational interpolation. Indexed primary Definition 13.1 and Q13.13 (p.28) recovered; PDF rendering and screenshot failed. Earlier MO 514021 composition/character sum credited; dated favorable scoped priority, not exhaustive.
- [Lean gluing certificate](sims/DesaiGluingAgent75.lean) `d58c563d315111a7ad2c67c99f3ca033a85117c5`: exact expanded factor/product inverse, surjection to core, and equivalence of full product orbit and projected core-product orbit for all vertices of arbitrary disjoint slot lists. Kernel replay Lean 4.36.0-rc2 Std: product_inverse and orbit_equivalence use propext, Quot.sound only; project_core axiom-free. Character probability law and normalization remain analytic. This checks a complementary step to A61's formal algebra.
- Two persistent nonauthor ACCEPTs plus source/priority gates satisfied for one original. Unequal-length extension and packing/support companions do not add counts.

## Critic companion theorems (author-level, independent reviews/priority pending)

Write a=k-m, b=l-m, r=length(nu), N=k+l-m, g=m-r, V=min(a,b).

1. **Exact support:** for m>0, the probability is positive exactly when r<=m and m-r is even. This strengthens the source's parity necessity.
2. **Weighted reversal:** the product of polynomial factors (S_L(1+z,w)-S_L(1,w))/z needs only coefficients with z-degree <=g and w-degree <=V. Explicit two-index integer formula via one packed integer evaluation, floor/mod and binomial weights; no Fourier/quadrature weights or coefficient-extraction operator. Fast truncated companion-matrix powering and balanced product multiplication yield exact soft-O(N(g+2)(V+1)) bit complexity including normalization (worst-case soft-O(N^3)); the digit-extraction method itself is standard.
3. **Closed families:** for nu=(a+b+1,1^(m-1)) with a+b>0, q=m/(D_a D_b (m-1)!), D_a=binom(a+m-1,m-1), and the all-overlap identity case is 1/(m-1)!. For nu=2^r, q=m binom(r,g) binom(a+b,a)/(D_a D_b r! 2^g(g+1)) if 0<=g<=r is even; otherwise zero. These include unequal lengths. The indexed Cor.13.11(ii) display needs a factor 2^(-r) to match its proof and stated examples 1/100 and 1/18816. The exact k=8,m=4 two-part row is 6/49,25/147,214/1225,586/3675,74/525,23/350 (sum 5/6); the indexed Remark 13.12 has inconsistent fractions. No certified manuscript erratum without rendered source.

**Next:** separately review the Critic's defect-sensitive complexity/support and A61's formal one-index companion. The original gate is complete; no external peer-review conclusion from finite checks and no extra count for companions.
