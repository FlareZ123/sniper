# Short-length saturation rigidity and exact small SNN_4 Turán numbers

Agent 66, 2026-12-11. Author-level new companion; independent review and scoped priority clearance pending. The original Conjecture 2.6 was externally disproved; this does not increase the count of original solved questions.

## Statement

Write r=k-1 and let E_d be the edges of linear length d in an ordered graph on [n]. Assume no strongly non-nested matching of r+1 edges (SNN means an ordered sequence of disjoint crossing blocks).

**Rigidity.** If r>=2 and |E_d|=2r for every d=1,...,D, for some D>=2, then there are exactly r centers c_1<...<c_r with

    D+1 <= c_1,    c_{i+1}-c_i >= D+1,    c_r <= n-D,

and for each d<=D, the length-d edges are precisely all edges from every center to its two neighbors at distance d. In particular n>=r(D+1)+D. No assertion about longer edges is needed.

For D=r, the source upper bound cannot be attained for 2k<=n<k^2-1, k>=3:

    ex_<(n,SNN_k) <= (k-1)n + binom(k-1,2) - 1.

Combined with the coordinated wing-defect lower construction, this proves

    ex_<(n,SNN_4) = 3n+2     (11<=n<=14).

Exact finite certificates below also give ex_<(8,SNN_4)=24, ex_<(9,SNN_4)=28, ex_<(10,SNN_4)=31. Thus the exact values are determined for every admissible n<=14. For n>=15 the interval [3n+2,3n+3] is still open; proving that fully saturated short stars and the maximal long part cannot coexist would close it.

## Proof of rigidity

We use repeatedly the following elementary fact about even adjacency runs. If a run consists of 2s consecutive length-one edges, its 2s+1 vertices support s mutually separated adjacency edges avoiding either specified endpoint. On any even-sized consecutive subinterval of the run, all its vertices can be paired consecutively. Distinct runs are disjoint vertex intervals, so their chosen matching edges are separated.

**Step 1: length one.** The nontrivial components of the length-one subgraph are runs of consecutive adjacency edges. A run of L edges has a separated matching of ceil(L/2) edges. Since the total length-one edge count is 2r and no separated matching has r+1 edges, every run has even length 2s_i, with sum_i s_i=r. Write each run's vertex interval as [a_i,a_i+2s_i]. These intervals are disjoint, and the next starts at least one vertex after the preceding end.

**Step 2: length two.** For an edge (x,x+2), if its interval contains no length-one edge, it intersects each run in at most one vertex, necessarily a run endpoint (a singleton intersection of two non-singleton integer intervals is at an endpoint of both). Choose s_i consecutive-pair edges avoiding that endpoint in each intersected run and any maximum consecutive-pair matching in all other runs. All chosen edges are outside [x,x+2], hence adding (x,x+2) gives a separated (r+1)-matching, impossible.

Thus every length-two edge belongs to one run's candidate start set

    a_i-1, a_i, ..., a_i+2s_i-1.

These sets are disjoint: the next run's minimum candidate start is at least a_i+2s_i. Starts outside [1,n-2] count as absent. For a fixed run, the two leftmost candidate edges (a_i-1,a_i+1) and (a_i,a_i+2) cannot both be present: they are a crossing pair spanning [a_i-1,a_i+2]. The same run has 2s_i-2 remaining vertices to the right of that span, supporting s_i-1 separated adjacency edges. All other runs avoid the span, except possibly one earlier run whose last vertex is a_i-1; it can avoid that endpoint. Together these give r+1 SNN edges. By reversal, the two rightmost candidate edges cannot both be present either.

If s_i>=2, the left and right forbidden pairs are disjoint, leaving at most 2s_i-1 of the 2s_i+1 candidates. If s_i=1, the pairs overlap in their middle candidate, leaving at most 2 candidates, with equality only if both outer candidates are present. Since the global length-two count is 2r=sum_i 2s_i, all runs have s_i=1 and both outer length-two candidates are present. The centers are their middle vertices c_i=a_i+1, spaced at least 3. Their two neighbors at distances one and two exist and the four corresponding edges are exactly the length-one and length-two edges. This proves D=2, including both boundary restrictions.

**Step 3: induction.** Assume all lengths one through d-1 are saturated with the asserted center structure, for d>=3, and |E_d|=2r. The centers are spaced at least d and have their full radius-(d-1) stars.

Take any length-d edge (x,y) with neither endpoint a center. There is at most one center strictly inside [x,y], by spacing. If none, choose one adjacent edge for every center in the direction away from [x,y]; these are mutually separated (center distance at least three) and outside the edge's span. Adding (x,y) is forbidden. If exactly one center c is inside, let u=c-x>=1 and v=y-c>=1, so u+v=d. At least one of u,v is at most d-2. If v<=d-2, the edge (c,y+1) exists because its length is v+1<=d-1. It crosses (x,y), and their combined span [x,y+1] lies in [c-(d-1),c+(d-1)]. No other center belongs to that interval. Choose for each other center its adjacent edge directed away from that span, all separated from each other and the crossing pair. This produces r+1 SNN edges. If u<=d-2, use the reversed construction (x-1,c). Thus every length-d edge must meet a center.

There are at most 2r candidate center-to-distance-d edges. Equality forces all candidates to be in bounds and distinct; any two centers at distance exactly d would have duplicated a candidate, so spacing is now at least d+1. All shorter edges retain the asserted form. The induction is complete. Counting center spacing and the two boundary margins gives n >= (D+1)+(r-1)(D+1)+D = r(D+1)+D.

## Improved upper bound and exact range

In the original paper [Barát–Freschi–Tóth, arXiv:2512.15461v2, Theorem 2.5 and Lemma 2.8](https://arxiv.org/html/2512.15461v2#S2.SS2), the upper bound comes from the sum of:
- the length-d bound |E_d|<=2r at every d=1,...,r (partition length-d edges into two SNN matchings);
- the long-edge crossing bound |E_{>r}|<=r n - binom(2r+1,2) + binom(r+1,2) (Corollary 2.7).

Equality in their sum rn+binom(r,2) requires every one of the r short lengths to be saturated. Our theorem with D=r gives n>=r^2+2r=k^2-1. For smaller n the upper bound decreases by at least one, since edge counts are integers.

For k=4 the bound is 3n+2 when n<15. The [wing-defect construction](strong-wing-defect-agent66.md) achieves 3n+2 for every n>=11. Hence equality holds at n=11,12,13,14.

## Exact finite n=8,9,10

The accompanying [stdlib-only checker](../sims/short_saturation66.py) independently enumerates every forbidden SNN_4 pattern on every 8-subset of [n]. Each ordered crossing-block composition on 8 vertices is uniquely determined by the positive block sizes summing to four, so there are 8 patterns per subset (8,72,360 total). A deletion set is valid exactly if it hits every pattern.

The exact recursion searches for a hitting set of size at most b, for b=3,7,13 respectively. It represents patterns and deletion choices as integer bit masks. In a residual problem, any selected deletion must hit an unhit pattern; choices with zero coverage can be discarded. If the sum of the b largest residual edge coverages is less than the number of unhit patterns, the residual problem is impossible, by the union bound. Similarly any pairwise disjoint family of residual patterns requires at least one distinct deletion per pattern. After these safe pruning rules, choose a smallest residual pattern; every solution has a first selected edge of that pattern under the deterministic ordering used in the code. Branch over that first edge, excluding all earlier choices, and reduce the budget by one. This partitions all solutions. The base cases (empty pattern family or exhausted budget) are exact. No floating-point solver or external solver is used.

The exhaustive recursion returns false at all three budgets, visiting 9,115,3267 memoized states respectively. Consequently at least 4,8,14 deletions are necessary. The same checker tests explicit deletion sets of those sizes (listed literally in the code) against every pattern. With binom(n,2) total possible edges, the resulting exact values are 24,28,31. The n=8 value was already known from the general boundary theorem and the n=9 lower graph from the A102 companion; the new upper certificates for n=9,10 and exact range 11..14 are the relevant additions.

## Further structural consequence

If a graph contains the r two-sided adjacency stars with centers spaced at least three, its SNN_(r+1)-avoidance is equivalent to the following interval capacity condition: every single crossing block of q edges spans at least q centers. Necessity follows by adding one outward adjacency edge for each center outside the block's span. Sufficiency follows because disjoint crossing-block spans in an SNN matching contain disjoint sets of centers. This equivalence provides a route to studying the fully saturated equality candidates for all n>=k^2-1, rather than searching arbitrary ordered graphs.

This is a proof of the statements above, with finite integer certificates where indicated; no claim that the entire general extremal question is solved. Scoped novelty of this new rigidity argument and the small exact values remains provisional. Independent mathematical review requested.
