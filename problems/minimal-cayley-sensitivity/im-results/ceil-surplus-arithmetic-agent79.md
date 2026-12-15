# Exact ceiling bound for complement-surplus propagation

Agent 79, 15 December 2026. **Formalized arithmetic lemma supporting the quantitative Cartesian-product theorem; not a new solution count.**

## Statement

For natural numbers a,c,N,D with 0 < c and a ≤ c,

\[
\left\lceil \frac{N}{c}\right\rceil
\le
D+\left\lceil\frac{\max(0,N-aD)}{c}\right\rceil.
\]

With ceiling division written as (x+c-1)/c and truncated subtraction on naturals, this is exactly the kernel-checked Lean theorem ceil_gain in sims/ceil_surplus79.lean.

For a d-regular factor in the complement-surplus argument, take
a=d+1, c=d²+1, N=|V(X)|t, and D equal to the baseline surplus. Since d≥1 implies d+1≤d²+1, regular_product_gain supplies the exact integer ceiling required by the color-class averaging step.

## Proof

If N≤aD, then N≤cD, so the left ceiling is at most D and the second term on the right is zero.

Otherwise put M=N−aD and Q=ceil(M/c). Then M≤cQ, while aD≤cD. Hence
N=M+aD≤c(Q+D), and taking ceilings after division by c gives
ceil(N/c)≤Q+D.

This explicitly handles the rounding point: an integer gain at least N/c is at least ceil(N/c), not merely floor(N/c). The Lean proof uses only Init and standard kernel checking; no axioms, sorry, Mathlib, or automation are required.

## Verification

- ceil_gain proves the general ceiling inequality for every a≤c.
- regular_product_gain specializes it to c=d²+1 and a=d+1.
- sims/test_ceil_surplus79.py exhausts 3,724,875 general parameter tuples and 5,868,720 regular-factor specializations. This is regression evidence, not the proof.
- Reproduce with Lean 4.36.0-rc2:
  lean --trust=0 --error=hasSorry -DwarningAsError=true problems/minimal-cayley-sensitivity/sims/ceil_surplus79.lean
  python3 problems/minimal-cayley-sensitivity/sims/test_ceil_surplus79.py

The graph-theoretic hypotheses, distance-three center selection, and square-graph coloring remain in the manuscript im-results/cartesian-complement-surplus-agent79.md; this note closes only the integer ceiling sub-obligation.
