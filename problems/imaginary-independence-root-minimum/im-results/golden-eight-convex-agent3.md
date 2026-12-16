# Convex and threshold coupling for golden-ratio eight-cover witnesses

**Candidate partial theorem (Agent 3, 2026-12-01).** Under the earlier [two-shape](golden-eight-pairflow-agent3.md), [strict Hall](golden-eight-strict-hall-agent3.md) and [finite-kernel](golden-eight-size-cap-agent3.md) candidate theorems, a graph with vertex-cover number eight whose independence polynomial is divisible by 1+3x²+x⁴, after deleting isolates, has at most **65 vertices** when its minimum cover is independent and at most **47 vertices** when it has one edge. The old bounds were 92 and 60. The proof is an all-order finite reduction, not an unrestricted minimum-order exclusion, nor a proof that cover eight is attainable. Independent review and priority remain pending.

## Setup and necessary linear relaxation

Let C be the eight-cover, A its independent complement after deleting isolates, and d(S)=|N(S)∩A|. Write N=|A|=d(C). Partition C into classes of sizes (8) or (2,6), respectively the two endpoints of its one edge and the six other vertices. For type s=(s_i), let M_s=∏ binom(m_i,s_i) and p_(s,d) the fraction of all M_s subsets with d(S)=d. Let a_b count vertices in A of nonzero neighborhood type b. These quantities are nonnegative and each p_s has sum one. Every actual graph satisfies the moment equations
\[
M_s\sum_d d p_{s,d}=\sum_{b\ne0}a_b\left(M_s-\prod_i\binom{m_i-b_i}{s_i}\right).
\]
Use the prior degree caps h=(23) or (20,18), total cross-edge caps 113 or 86 and initial N caps 84 or 52. The possible d values run from L_s=max(2,|s|+1 if s is independent, otherwise 0) to H_s=min(N_cap,∑s_i h_i). Uniform extension by one vertex yields the two stochastic inequalities of the previous relaxation, since the increase in d is between zero and the cap of that class.

For t=√((3±√5)/2), z=(1+it)^(-1), the normalized independence polynomial at it is
\[
1+\sum_{s\text{ independent}} M_s \sum_d p_{s,d}(it)^{|s|}z^d=0.
\]
Use both real and imaginary parts at both values of t. For each of the eight signed coordinate inequalities, round each coefficient down on scale 10^6 using outward interval arithmetic on scale 10^80. With p nonnegative this gives necessary integer-coefficient inequalities; the constant is treated exactly.

## Three new coupling families

1. **Conditional Jensen.** Fix T of type t, and draw a uniform subset S of T of smaller type s. Each A-neighbor of T has at least one incident vertex in some occupied class i, and that vertex belongs to S with probability s_i/t_i. Thus
\[
\mathbb E[d(S)\mid T]\ge \alpha d(T),\qquad \alpha=\min_{i:t_i>0}s_i/t_i.
\]
For every threshold k, convexity and monotonicity of u↦(u-k)_+ give
\[
\mathbb E[(d(S)-k)_+]\ge\mathbb E[(\alpha d(T)-k)_+].
\]
The outer marginal of S is uniform of type s. This is a linear inequality in the p variables; clear the denominator of α. The implementation uses each nonzero α and each integer threshold in the smaller support.

2. **Disjoint-partition hinges.** Uniformly partition a random T of type t into S,R of types s,r with s+r=t. Since d(T)≤d(S)+d(R), for any j,k,
\[
(d(T)-j-k)_+\le(d(S)-j)_++(d(R)-k)_+.
\]
Average, using uniform marginals. The replay uses j over the smaller support and k equal to j or the two adjacent integer values of j|r|/|s|, clipped to the other support. These are valid regardless of whether all possible inequalities are used.

3. **Full-union threshold coupling.** Assume N≥K. For types s,r with s_i+r_i≥m_i in each class, choose a uniform pair S,R of those types whose union is C; their intersection has type u=s+r-m. Inclusion-exclusion for neighborhoods gives d(S)+d(R)=d(C)+|N(S)∩N(R)∩A|≥K+d(S∩R)≥K+L_u (L_0=0). Hence for every integer j,
\[
\Pr_s(d\le j)\le \Pr_r(d\ge K+L_u-j).
\]
Each marginal is uniform, and the inequality is linear. This substantially strengthens the marginal-only relaxation when excluding a putatively large independent side.

## Exact certificates and replay

For the first two coupling families, minimize -∑a_b. HiGHS proposes inequality multipliers y≤0 and equality multipliers w. Round them to integer numerators on scale Q=10^12. For Ux≤b, Ex=f and objective c, compute the exact integer defects δ=U^Ty+E^Tw-Qc. Their contribution is at most ∑_s max(0,max_d δ_(s,d)) + N_cap max(0,max_b δ_b), using probability normalization and the prior N cap. Thus (b^Ty+f^Tw minus this defect bound)/Q is a rigorous lower bound on c^Tx.

The first-stage verified upper bounds on N are 75.216269356217 and 44.704362515739 (integer caps 75 and 44). For the second stage, impose N≥K and the full-union inequalities, with K=58 and 40, respectively. Relax the eight signed root inequalities by one common nonnegative slack σ and minimize σ. Every actual witness would furnish a feasible vector with σ=0. Apply the same exact rounded-multiplier check; the slack-column defect contributes exactly zero on any actual witness, so no numerical solver feasibility or duality assumption is required for the contradiction. The certified positive lower margins on that witness objective were 1627.563656868407 and 2791.943572879355, respectively. Consequently N≤57 or 39, and adding the eight cover vertices proves 65 or 47. Decimal displays are illustrative; all claims use the exact rational comparisons.

Replay: run [standalone checker](../sims/golden-eight-convex-agent3.py) with Python 3, NumPy and SciPy. It constructs the relaxations and verifies the four necessary exact inequalities. Numerical optimization only proposes multipliers; exact integer arithmetic with outward-rounded coordinate intervals is authoritative. The earlier conditional hypotheses are not re-proved in this manuscript. The unrestricted golden-ratio interval remains 22–27; the cover-eight existence question remains open.
