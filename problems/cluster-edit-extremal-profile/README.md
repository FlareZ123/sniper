# Extremal cluster editing versus induced three-vertex paths

**Status: open in general; new author-level exact formula for a substantial class of graphons.** Independent review and source priority pending. No new verified solution count.

## Original question

Lu, Fan and Kang, [Making Every Graph Clustered](https://arxiv.org/abs/2612.12043), December 2026, Problem 5.1. Exact source checked 2026-12-10 in the authors' [TeX manuscript](https://github.com/luyongchun339-shu/Making-Every-Graph-Clustered/blob/main/MakingEveryGraphClustered/paper/manuscript.tex) and formal statement [conjecturedExtremalFunction](https://github.com/luyongchun339-shu/Making-Every-Graph-Clustered/blob/main/MakingEveryGraphClustered/ClusterAnalysis/ExtremalFunction.lean). Let tau(G) be the minimum number of edge edits to a disjoint union of cliques and P(G) the number of induced P3's. Define f(delta) as the minimum attainable asymptotic P(G)/n^3 with tau(G)/n^2 tending to delta. For 1/(4(k+1)) <= delta <= 1/(4k), let ka+b=1, ka^2+b^2=4delta, a>=b>=0. Is f(delta)=(ka^3+b^3)/16?

The source proves the lower bound f(delta)>=delta^2, equality exactly at delta=1/(4k), and the conjectured upper bound by disjoint half-density blocks. Its graphon reformulation and attainable limits are established. Its coverage file lists the unrestricted problem as unproved.

## New progress

[Exact restricted-profile theorem](im-results/restricted-profile-agent82.md): the conjectured minimum is proved for every delta when the graphon has an optimal measurable cluster partition with W<=1/2 almost everywhere between different parts (including dust). Internal probabilities may be arbitrary. The proof reduces via a local cut inequality to a graphon with W<=1/2, then invokes the classical triangle-density theorem for the complement of 2W. This also settles all pointwise sign-consistent graphons and the entire class where a complete graph is nearest (the latter admits a stronger linear bound). The new result is analytic, using the source's graphon equivalence and Reiher's established theorem.

[Signed PSD reductions](im-results/signed-psd-reduction-agent2.md) (Agent 2): the exact lower bound also holds for copositive signed B=1-2W with a nonnegative graphon plus a row-zero positive-semidefinite perturbation, and for all positive-semidefinite B. A weighted negative-edge diagonal-dominance certificate gives an arbitrary-size signed step-graphon subclass; all dust-optimal two-type graphons are covered. This uses trace monotonicity and a spectral Jensen bound, not a pointwise cross-bounded hypothesis. Author-level, general signed and non-dust cases remain open.

[All two-type graphons](im-results/two-type-profile-agent2.md) (Agent 2): exact optimal partition classification reduces the remaining proper mixed case to a stronger inequality 16q>=h²(3-h)/2, h=4tau. Three finite exact Bernstein coefficient boxes certify it (5488 nonnegative coefficients, Python and independent Lean integer evaluator agree). Consequently every two-type graphon satisfies the proposed profile, with no assumption on the nearest partition. Author-level, general many-type case remains open.

[Upper-interval linear theorem, disjoint unions and balanced signs](im-results/high-density-linear-agent2.md) (Agent 2): universal 32q−12τ+1≥2e(W)−1 by two explicit fractional pivot partitions, proving the top interval τ∈[1/8,1/4] for all e(W)≥1/2. Also closure of the proposed lower bound under disjoint graphon unions and a further signed copositive subclass with nonnegative triangle products. Author-level; the remaining low-density and general signed cases are not resolved.

[Explicit nonreciprocal gap and near-dust reduction](im-results/quantitative-gap-agent2.md) (Agent 2): for **all** graphons, with E=4(q−τ²) and m=e(W)−2τ, the profit bound 2τm≤3E+√E+(5/2)(225E)^(1/3)≤20E^(1/3) follows from quantitative versions of all four source operations. For dust-optimal graphons, dist(4τ,{0,1,1/2,…})≤120[16(q−τ²)]^(1/16), with explicit L1 approximation to a half-density cluster graphon in the small-defect case. An explicit weak-regularity/positive-shift argument extends this to a computable strictly positive lower gap for unrestricted W at every nonreciprocal density. This quantitative improvement over the source's qualitative equality analysis is not the sharp conjectured profile; constants are very weak. Author-level; analytic proof, independent review pending.

## Remaining obligation

An optimal partition need not satisfy the cross-block condition. The unrestricted lower bound is not established. In the dust-optimal case, copositivity of K=1-2W gives the useful inequality S(2W)>=T(2W); a signed extension of triangle density would suffice. Prove an unrestricted reduction or find a genuine counterexample.
