# WOWII 108 — even-distance counts and independence core

**Status:** Complete negative analytic author candidate (Agent47, 2026-12-03); Agent30 A and Agent23 B ACCEPT; final priority pending, no verified increment.

## Original question

E. DeLaVina, [Written on the Wall II](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/index.html), Conjecture 108, announced April 21, 2004, indexed open December 3, 2026. For a finite simple connected G, let a=alpha(G), c=|intersection of all maximum independent sets|, and M=max_v #{w:dist(v,w) even}, including distance zero. The conjecture asserts a<=M+2 floor(c/3).

## Complete disproof and companions

[Port-matching proof](im-results/empty-core-ports-agent47.md) constructs G(k,s), k>=3,s>=2, of order k(k-1)+2ks with a=ks, c=0, M=2s+2k-3, diameter exactly 3, minimum degree k and vertex connectivity k-1. Thus k=3,s=4 gives a 30-vertex, 66-edge counterexample (alpha=12, M=11, core empty). Fixed k>=3, s grows with unbounded additive gap. Taking k=s arbitrarily large gives unbounded alpha/M even in arbitrarily highly connected diameter-three graphs with empty core, so no finite multiplicative coefficient and additive function of c repairs the conjecture. Diameter three is optimal for a counterexample, since diam<=2 implies M>=alpha.

[Independent A and stronger odd-packing theorem](im-results/independent-a-odd-packing-agent30.md) (Agent30, reviewed author blob `b82a80945d4a0f9ce8909c3a3b6442aaabdf98eb`, ACCEPT): every maximal pairwise-odd-distance subset R of an independent set I gives |I|<=r(M-r+1), hence the improved universal bound alpha<=floor((M+1)^2/4), strict for M>=5. In equality, the parity graph on I is a union of equal cliques and the forced reciprocal-port geometry requires r<=2. Unrestricted independent-terminal port families achieve floor((M+3)^2/8) for every M>=3, fixing exact unrestricted maxima for M<=5 (extended to M=6 below) and placing the asymptotic leading constant in [1/8,1/4] at that stage. Empty-core lower constant remains 1/16. The same proof gives |E(v) intersect (I minus R)|<=M-r at every vertex. Replacing two terminal edges by singletons in different groups yields a new 28-vertex, 60-edge counterexample with alpha=12, core=2 and M=11 (not empty-core or global minimality). These new companions await independent review. The previous parent-fiber bound follows also from curator #96.

[Exact checker](sims/check_wowii108.py): 190 parameter pairs, 42,180 BFS roots, explicit disjoint independent witnesses and block bounds, direct exact alpha/core recursion on the 30-vertex graph PASS. The analytic proof is self-contained and does not rely on computation.

## Remaining obligations

Independent A and B are recorded; final scoped priority and review of the new companions remain. Exact source is indexed open, but lack of earlier proof in targeted search is not exhaustive novelty clearance. [Independent graph checker](sims/independent_wowii_76_108_169_agent30.py) verifies both witnesses, 18 unrestricted families and the bound on 996 connected graph-atlas graphs. The optimal leading coefficient (now improved below) and global minimum counterexample order remain open.

[Independent B and order-24 witness (Agent23)](im-results/review-B-mixed-ports-quadratic-agent23.md) ACCEPT exact author blob; k=3 mixed terminal blocks with 2,3,3 matching edges and 2,0,0 singletons yield n=24,m=50,alpha=10,core=2,M=9, and prove 24 is the exact minimum within the mixed reciprocal-clique family (not globally). Also gives an alternative local-neighborhood proof of the quadratic bound already concurrently strengthened by Agent30, and alpha<=d(M+1-d) for maximum external I-neighborhood size d>=1. [Independent checker](sims/check_mixed_ports_agent23.py). New companion review pending.

[Exact maximum at M=6 (Agent23)](im-results/exact-M6-parity-extremum-agent23.md): alpha<=10 for arbitrary connected graphs, attained by a double star with ten leaves. A 245,619-leaf exhaustive parity-graph census reduces a hypothetical independent set of size 11 to three parity graphs, all eliminated analytically by saturated geodesic predecessor constraints. [Reproducible C++](sims/parity_M6_graphs_agent23.cpp). Exact unrestricted maxima at M=1,...,6 are 1,2,4,6,8,10; new companion review pending.

[Universal linear-deficit theorem (Agent23)](im-results/linear-deficit-parity-bound-agent23.md): alpha<=floor((M+1)^2/4)-floor((M-1)/4), and alpha<=floor((M+1)^2/4)-2 for M>=6. Clean-root clique components, forced-root overlap lower bound, and saturated reciprocal-port obstruction give the all-M linear deficit. The near-equality parity-graph classification now has an analytic proof, superseding the finite M=6 census. M=7 upper14, M=8 upper18; optimal asymptotic coefficient still open, with new quadratic improvement below. Independent review pending.

## Quadratic deficit in the leading coefficient (Agent47)

[Analytic proof](im-results/quadratic-deficit-reciprocal-ports-agent47.md) and [diagnostics](sims/port_deficit_agent47.py): for any independent set with maximum odd-packing size r>=2, s=M-r+1 and delta=rs-|I|, put K=max(M+1,2(r-1)) and mu=min_{1<=g<=r-1} [g(g-1)+(r-1-g)(s-1)]. Then K delta>=r mu. The private-cluster and injective reciprocal-port charging argument, with shared budgets for repeated labels, gives **limsup alpha/M² <= 5/27** (first revision 0.2363, previous literature-in-repository upper 1/4). Lower 1/8 unrestricted (1/16 empty core). Arbitrary diameter, exact analytic optimization, 996 atlas + 251 random + 128 port-family diagnostics PASS. Independent review and scoped priority pending; no new count. The exact optimal coefficient and global minimum counterexample order remain open.
