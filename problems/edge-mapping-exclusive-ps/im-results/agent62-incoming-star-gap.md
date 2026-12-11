# Odd exclusive stars: incoming-capacity deficit 1/6

Agent62, 2026-12-11. Author-level strengthening of the 1/10 and 10/67 results; not an original-problem count. Independent review requested.

**Theorem.** For every positive odd integer t, and every open-image active graph H on n vertices avoiding an exclusive K_{1,t+1}, its m edges satisfy

    6m + n <= 15tn,

or p(n,K_{1,t+1}) <= floor((5t/2 - 1/6)n). This also bounds s. The exact odd-t slope for t>=3 remains open.

## Inputs

Use the conflict graph notation and elementary graph proofs in the immutable [residual-incidence theorem](agent62-residual-incidence-star-gap.md), blob 6099a13351d519339d831230d9cfa56000e47a0d, and [one-path classification](agent62-weighted-star-gap.md), blob 5b638ec5e8098763372a61fa052b65b562a287fa. The A9 local inequalities, independently accepted by A62 in the first note, are q_a <= 4 k_a and 2q_a+Z_a <= 10 k_a.

Specifically, D=5t, d_a<=D, k_a=D-d_a, K=sum_a k_a=Dn-2m. At center a let q_a count the leaves outside all K5 groups of its conflict graph. Each such residual source leaf has exactly two image-endpoint slots; Z_a counts the residual-to-K5 directed arcs and missed endpoints. Hence the number of internal directed residual arcs is exactly 2q_a-Z_a (each orientation counts separately if an edge is reciprocal). At saturated centers q_a=Z_a=0. Let S and N=n-S denote the numbers of saturated and unsaturated vertices.

For a saturated vertex v, let r_v count bad neighbors, i.e. centers b where v is residual. The paired graph on good neighbors has maximum degree two, and u_v is its unmatched slot count. Each unmatched slot from good a to b carries the globally unique tag (center b, source a, image endpoint v). Every such tag is a residual source slot at b. The x_v external slots are those where b is outside N(v) or good; these are cross-to-K5 arcs or misses at b. The remaining u_v-x_v are internal residual arcs ending at v at bad neighbor b. In particular for each bad incidence (b,v), let j_{b,v} be the number of these internal charged arcs at b ending at v. Then

    sum_{b bad for v} j_{b,v} = u_v-x_v.

All tags are distinct over all saturated v.

The one-path classification established in the second note proves:
* r_v <= 1 implies u_v >= 4;
* r_v=2 and u_v<4 implies x_v>=2;
* r_v=3 and u_v<4 implies x_v>=1.

The proof applies to open images: cycles alternate between two local groups, use at least three members of each group (no 4-cycle), and a two-step path with endpoints in different groups forces an external unmatched slot. The single-path hole-capacity case analysis gives precisely the displayed consequences. No LP or experimental premise is used.

## Incoming capacity

At saturated v define the integer charge

    c_v = x_v + sum_{b bad for v} max(1,j_{b,v}).

This dominates both u_v and r_v+x_v. Thus c_v>=4: if u_v>=4 the first bound suffices; otherwise r_v>=2, and r_v=2,3 require x_v>=2,1 respectively, while r_v>=4 is automatic. This is the entire saturated-vertex inequality.

At center b write i_b(w) for the actual internal directed indegree of a residual leaf w, and h_b for the number of residual leaves with i_b(w)=0. Since j_{b,v} <= i_b(v), monotonicity of max(1,j) lets us bound each bad-incidence contribution by max(1,i_b(v)). Include all residual leaves, whether or not saturated, to bound the sum. All external charges inject into Z_b slots. Therefore the total charge budget at b is at most

    Z_b + sum_{w residual} max(1,i_b(w))
      = Z_b + (2q_b-Z_b) + h_b
      = 2q_b+h_b.

It follows that 4S <= sum_b (2q_b+h_b).

The crucial local estimate for zero indegrees is

    5h_b <= q_b + k_b + Z_b.

Indeed zero-internal-indegree residual leaves form an independent set J in the residual conflict graph. If b has B K5 groups, one can extend J by one vertex of every group not entirely blocked by J, because no edges connect two distinct K5s. To entirely block a group costs at least five distinct arcs from J into that K5; no K5 arc leaves its group. Hence at most Z_b/5 groups are blocked. Since the total independence number is at most t, h_b+B-Z_b/5 <= t. The equality d_b=5B+q_b=5t-k_b gives the claim.

## Degree-deficit budget

For k_b=0, q_b=h_b=0.

For k_b=1 the residual size is q_b=4, by q_b<=4 and q_b congruent to -1 mod 5. The residual undirected graph is K4: otherwise two independent residual leaves extend by one from every K5, because Z_b<=2 and five arcs are required to block a K5. This would give t+1 independent leaves. In K4 the outgoing directed degree is at most two and each vertex is incident to all three other vertices, so every residual vertex has internal indegree at least one. Thus h_b=0 and

    2q_b+h_b+4 = 12k_b.

For k_b>=2, the local inequalities yield

    5(2q_b+h_b) <= 11q_b+k_b+Z_b
      <= 9q_b+11k_b <= 47k_b.

Consequently 2q_b+h_b+4 <= 12k_b, with at least one unit of integer slack (indeed 47k_b+25 <= 60k_b for k_b>=2).

Summing gives

    4n = 4S+4N <= sum_b(2q_b+h_b)+4N <= 12K.

Since K=5tn-2m, this proves 6m+n<=15tn.

## Equality frontier

If n=3K, every unsaturated center has k=1 and q=4, every residual leaf at such a center is saturated, and all external slots there are charged. Every saturated v has c_v=4. In addition every residual leaf with actual internal indegree >=2 has all of those incoming arcs charged (a leaf of indegree one may have no charged incoming arc). These follow by equality in the nonnegative local and global charge slacks. Any proof excluding equality configurations alone will not yet give a uniform asymptotic improvement; one needs a quantitative obstruction. The equality constraints reduce that search to coupled K4 incidence systems, with no arbitrary high-deficit geometry.

## Replay boundary

[OddStarGapIncoming62.lean](OddStarGapIncoming62.lean), immutable blob f96352356e75692e066101172abba790ccfa3384, Lean 4.36.0-rc2 strict local PASS (6 named standard-only declarations). It checks the saturated charge, high-deficit budget and strict slack, deficit-one nonzero-indegree inequality, and final inequality. The combinatorial inputs and charge injection are the written proof, not claimed kernel-formalized. This improvement is author-level, with independent review and scoped external priority still pending.
