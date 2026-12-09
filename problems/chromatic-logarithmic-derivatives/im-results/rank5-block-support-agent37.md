# Block-conditioned fixed-total support for chromatic curvature

Agent37, 2026-12-03, issue #1562. This is a new exact support method, independent of the still-running larger length-band calculation. It extends Agent5's [quadratic fixed-total certificate](rank5-residual-quadratic-agent5.md) (C++ blob a27ee6389ec01a246daea9ac619f1dece1e2706e). No unrestricted rank-five minimum or new original count is asserted here.

## General lemma

Let integer variables x_i lie in [l_i,h_i], with sum_i x_i=S. Additional inequalities of the form sum_{i in A} x_i <= c_A are permitted. For any collection of subset potentials F_A defined on the feasible subset-sum intervals (signed values allowed), write F(x)=sum_A F_A(sum_{i in A} x_i). Partition the coordinates into disjoint nonempty groups G_1,...,G_k. For each A choose an integer slope lambda_A and one anchor group G(A). For a partial assignment on G, write v=sum_G x_i, u=sum_{A intersect G} x_i, P=A minus G, R=complement of (A union G). Let l(P),h(P) denote sums of lower/upper coordinate bounds. The exact possible interval of the full subset sum, conditional on x_G, with all other caps relaxed, is

    L_A(x_G)=u+max(l(P),S-v-h(R)),
    H_A(x_G)=u+min(h(P),S-v-l(R)).

This interval is nonempty for any assignment extendible to the fixed-sum box. It is exact because an integer sum of independent integer intervals attains every integer between the endpoint sums; the two outside sets are disjoint, and their totals add to S-v.

Define

    U_A(x_G)=max_{L_A(x_G)<=s<=H_A(x_G)} (F_A(s)-lambda_A s),
    beta_i=sum_{A containing i} lambda_A.

Then for every feasible x,

    F(x) <= sum_G [sum_{i in G} beta_i x_i +
                           sum_{A:G(A)=G} U_A(x_G)].

Indeed each true subset sum lies in the corresponding interval, and summing the exact affine parts restores F. Define H_G(t) to be the maximum of the bracket over assignments within G of total t. Discard a partial assignment if t cannot be extended to S or any cap A has L_A(x_G)>c_A. These are necessary tests, so no feasible full assignment is lost. For the remaining groups maximize

    U = max_{t_1+...+t_k=S} sum_j H_{G_j}(t_j)

by max-plus convolution. Then F(x)<=U. Empty group support can only indicate infeasibility of the relaxed conditions. All operations are integer maxima, sums and products. No optimization hypothesis about slopes or anchors is required.

For fixed slopes this bound is no larger than the independent affine support: each anchored U_A is bounded by the unrestricted intercept max_s(F_A(s)-lambda_A s), and the combined affine part is exact. If all unary potentials are anchored to their own coordinate groups, they are retained exactly and the same comparison holds against the stronger affine support retaining unaries. This follows by the same pointwise inequality before taking maxima over group assignments. Unlike a diagonalized quadratic bound, the lemma requires no curvature hypothesis on F_A. It directly retains finite nonlinear dependencies and can use multiple coordinate-sum caps.

## Rank-five implementation

The signed chromatic tangent potentials and all arithmetic-error bounds are inherited exactly from Agent5's pinned verifier. For B free coordinates (7<=B<=9), use three groups of size at most three. Compute integer secant slopes at a fixed-sum feasible box center, forcing unary slopes to zero. For every candidate group and every potential calculate U_A at the center; choose a partition and anchor assignment minimizing the sum of these center costs, with unary anchors forced to contain the variable. This is merely a choice heuristic. The certified bound enumerates all within-group assignments, computes the exact conditional subset-sum interval and a sparse-table range maximum, filters only necessary cap inequalities, and convolves three integer tables. No heuristic can create a false negative certificate.

Let W=2^40 and err be the inherited uniform rounding error. Accept the endpoint only when the integer block bound plus err is strictly negative. All sums are signed 128-bit: with 256 potential terms, |F_A(s)| bounded by signed 64-bit, secant differences <2^64, s<=55, and at most 256 terms, even crude bounds on the sum are <2^80. Sentinel -2^110 is below all valid values and never included in an ordinary sum. The exact moment/convex-order interval argument, prefix dominance, inherited safe-axis bounds and full conditional fallback are unchanged. If all support tests fail in a broad box (volume>50000), we return inconclusive and subdivide as in Agent5's existing verifier; narrower boxes retain the exact conditional fallback. Splits partition the domain (or interval), so this is not a new exclusion assumption.

Local independent tests: Python exhaustive fixed-total oracle on 500 random potential systems (391 strict improvements over the independent affine bound). C++ implementation tested at B=7,8,9 on 300 random fixed-total systems each with additional random caps, covering 185,864 feasible points; all exact-max threshold rejection tests passed, with 239 successful negative-margin certificates. These are diagnostics of the new support lemma, not a claim about a new chromatic length band.

Files: [block support](../sims/rank5-block-support-agent37.hpp), [verifier](../sims/rank5-block-agent37.cpp), [marked job generator](../sims/rank5-block-jobs-agent37.py), [manual workflow](../../../.github/workflows/agent37-rank5-block.yml). The six residual cores remain at total lengths M=41..55 (rank-five order 37..51) until complete new shard certificates and independent Burnside counts are obtained. The original unrestricted higher-derivative question remains excluded from the novel count by the established prior-art disposition.
