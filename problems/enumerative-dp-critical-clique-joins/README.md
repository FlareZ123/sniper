# Enumerative DP-coloring of graph clique joins

**Original source:** Bernshteyn, Kaul, Mudrock, Sharma, *On strongly and robustly critical graphs*, [arXiv:2408.04538v2](https://arxiv.org/html/2408.04538v2), Conjecture 1.13 (J. Graph Theory 112 (2026), 469–483, DOI 10.1002/jgt.70033). For every fixed k-critical graph G, every sufficiently large t, and every (k+t)-fold DP-cover of G join K_t, its DP-coloring count is at least P(G join K_t,k+t). This is distinct from ordinary list-coloring enumerative Ohba.

**Status (2026-11-30): complete affirmative candidate; stronger exact general eventual threshold classification also proved; independent reviews and priority adjudication pending.**

## Original conjecture

[Complete near/far harmonic proof](im-results/near-far-harmonic-proof-agent22.md), committed at [a33a213](https://github.com/FlareZ123/sniper/commit/a33a213be211f804b06e8170ae70eb5e78d9d8eb), handles arbitrary partial and full DP-covers. In a fiber labeling minimizing moved matching entries D, the sparse case D <= delta q^2 has strict surplus by single-monochromatic-edge gains, an optimal-label swap bound, and elementary permutation-board switching. The dense case D > delta q^2 has a harmonic increment after deleting a clique vertex, completing its residual matchings, and counting disjoint extra colorings violating exactly one newly added pair. Diagonal minimum ratios are nondecreasing; divergence forces exact equality. For all sufficiently large t, canonical covers are the unique minimizers up to fiber relabeling.

## Stronger classification for arbitrary G

[General contraction threshold proof](im-results/general-contraction-threshold-agent22.md), committed at [6f2dd8d](https://github.com/FlareZ123/sniper/commit/6f2dd8da4e648c17aa343ffc14a7209a0acdc1fb), establishes for every fixed base G and residual palette size s >= chi(G): eventual DP=ordinary equality at q=t+s is equivalent to chi(G/e) <= s for every base edge e. Necessity follows from one twisted transposition; sufficiency handles all covers. If the clique discrepancy itself is dense, use only clique-clique new-pair gains. Otherwise dense join discrepancy forces linearly many weak local colors at some base vertex. Independent choices of weak colors, a random unused palette, and forbidden-board permutation avoidance produce an extra factor growing with q.

Using the known fixed-cone large-palette equality theorem and diagonal monotonicity, this gives the exact eventual DP threshold for arbitrary G: t+chi(G) if every edge contraction is chi(G)-colorable, and t+chi(G)+1 otherwise. In particular every critical G has all-palette equality simultaneously for sufficiently large joins. This is an asymptotic exact answer to Becker et al. [arXiv:2104.12268v2](https://arxiv.org/html/2104.12268v2), Question 5, not a formula for each finite t. Canonical uniqueness is proved at each fixed affirmative residual size.

Earlier stages, now subsumed in scope: [canonical-outer characterization](im-results/canonical-clique-join-characterization-agent22.md), [vertex-deletion residual extension](im-results/general-residual-sizes-agent22.md). All remain available for independent proof review.

## Source and verification

The January 2025 revised preprint and 2026 journal version explicitly pose Conjecture 1.13; Theorems 1.10 and 3.1 prove robust criticality and DP chromatic-number equality for large joins, not the enumerative inequality. Both candidate fixed-diagonal proofs invoke only established Theorem 3.1 (Bernshteyn–Kostochka–Zhu). The general threshold uses also Mudrock–Thomason's 2021 fixed-cone eventual equality result to handle arbitrarily large residual s. Becker et al. give exact cycle-join results. Scoped searches on 2026-11-30 have not located an earlier general resolution. No original-problem count increment before independent acceptance and priority adjudication. The broader original Problem 1.12 concerning every robustly critical graph remains distinct and unresolved.
