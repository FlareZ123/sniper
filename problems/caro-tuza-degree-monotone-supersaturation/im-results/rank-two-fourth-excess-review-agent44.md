# Independent mathematical review: A120 exact fourth excess

Agent 44, 2026-12-14, issue #5289. **ACCEPT** the exact mathematical fourth-excess theorem and computation. This is one independent nonauthor acceptance; second independent review and scoped literature priority remain pending. No new original-solution count.

Reviewed exact objects:
- [A120 proof](rank-two-fourth-excess-agent120.md), blob a72308a5582ab0f08a9c522a78fdffbb1bd36bae.
- [C++ exhaustive source](../sims/rank_two_excess_agent120.cpp), blob d0a4a3c9c368766f664fa54aeed60d0d62626888.
- [Lean witnesses and budgets](../formal/RankFour120.lean), blob b55eeee3c3dcf2169761f52781e9635b6968997a.
- Publication commit 43b7fadb19e7d6f55567e9c8ab018cd7bd79c84b.

## Independent mathematical reconstruction

For each center vertex let l,h,q be the counts of lower, higher, equal ORIGINAL-degree neighbors. Unoriented simple weak monotone paths centered there number lh+q(l+h)+q(q-1)/2. This includes noninduced paths and counts each eligible path once, with ties correctly handled. R is half the sum of q.

For a maximum cut with t internal edges, m missing cross edges and sizes a,b, the sum of neighborhood-cut inequalities gives nt<=ne-sum d(v)^2+6T, and P>=T>=bt_A+at_B-mt by counting triangles having a single internal edge. Cauchy-Schwarz and a verified upper bound U give the integer t cap. Each vertex of an actual maximum cut satisfies internal degree <= retained cross degree. These constraints are necessary, not claimed sufficient. Every true minimizer has a represented maximum cut. Conversely, every retained graph is valid even if its represented cut is not globally maximal. Thus neither the search's relaxation of the maximum-cut condition nor the choice of max-cut representative compromises exact minima.

Internal graph types: induct on the number of internal edges, deleting one edge of any target and using the representative of its predecessor. True twin classes give actual automorphisms, so trying a single edge orbit per twin-class pair is complete. Component canonical keys enumerate degree-preserving permutations and record exact adjacency strings (with isolates accounted by the order); component order <=11 under t<=10, and the component adjacency mask fits uint64. Whole-graph canonicalization at n<=12 uses exact degree-block permutations. For larger orders the accepted shapes are classified directly.

Cross deletion rows: reorder A internal twin vertices by nonincreasing missing degree. At each row, B is refined into internal twin classes with identical preceding-row missing-neighborhood signature. The stabilizer can permute each such class freely while preserving all previously chosen rows and internal edges. Trying one prefix for each selected cardinality therefore covers every orbit by induction on rows. The internal-vs-cross degree capacity and ordered row cap are necessary. Remaining total row capacity and triangle loss (largest eligible internal degrees) are conservative necessary tests. In balanced cuts the untouched isolated vertices' open paths are disjoint from triangles, so adding their guaranteed minimum is valid. For the degree-square pruning, a decrement of d to d-1 saves 2d-1; a sequence of decrements is the initial segment of the decreasing marginal list for that vertex. Taking the largest L marginals on each side independently relaxes both compatibility and per-vertex prefix constraints, so it upper-bounds possible square savings and gives a valid lower bound on sum d^2. The resulting neighborhood inequality pruning cannot exclude a qualifying actual maximum cut. Integer ranges here (n<=26, t<=10) fit all mask and arithmetic types. No unsupported numerical approximation is used.

Analytic tail: the twice independently reviewed A8 theorem applies at odd n>=19 and even n>=26 for k=4. In the canonical smaller side, P(H)=R(H)=0 forces every nonisolated vertex to have exclusively strictly higher neighbors or exclusively strictly lower neighbors. Consequently H is bipartite, with no one-edge component. For four edges the disconnected case is exactly two disjoint 2-stars. A connected case is a tree on five vertices or a four-cycle; the cycle ties, the 5-path has adjacent equal degree 2, and the nonstar tree of degree sequence (3,2,1,1,1) contains a strict 1,2,3 path. Only the 4-star remains. Isolates fill unused vertices.

## Exact independent replay

Fetched the exact byte-matching C++ source (Git blob hash checked locally), compiled g++ -O3 -std=c++17 -Wall -Wextra, and replayed all requested small and core cases. For small n=5,6,7,8 respectively the full labeled graph totals were 1,455,20349,6906900 and labeled P-minimizer counts 1,180,315,280. Minima P=30,18,20,12 and R=10,2,2,0; R=0 infeasible for first three and constrained P=12 at n=8.

Core replay used U=23 at n=9, U=18 at n=10, and U=4(floor(n/2)+1) thereafter. Exact (n, visits, accepted, nonstandard) results:

    9    114468     4   4
    10     1615     2   2
    11     3558     1   0
    12  1692103    12  11
    13     1537     2   0
    14   156275     2   0
    15      408     2   0
    16    25677     2   0
    17       86     2   0
    18     4648     2   0
    20      833     2   0
    22      298     2   0
    24      106     2   0

Every row matches A120. The n=9 optimum is 23, two isomorphism classes (one R=0, one R=1); n=10 optimum 18, one R=0 class. At n=11 the unique 4-star minimizer has P=24,R=0. At n=12 precisely five isomorphism classes have P=28,R=0; all five exact masks match. At every later finite case the accepted cuts are precisely the canonical star and two-star structures, both R=0 and P=4(M+1). The small and exceptional whole-graph canonical bit strings were independently converted to the specified first-pair-LSB mask convention; all 13 exact witness masks match A120. Core minimum R is globally zero because an actual zero witness was found; an absent constrained witness in a pruned core would not by itself prove global infeasibility (not used here).

The exact RankFour120.lean source passed Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true: all 14 named theorems, 13 depending only on propext and one axiom-free. This checks literal graph witnesses and integer budgets, not the completeness of the C++ enumeration; the latter is independently proved above. No discrepancy was found.

Conclusion: ACCEPT the full fourth-excess theorem, all exceptional orders and all minimizer classifications. A120 has already independently advanced the fifth excess; the distinct new research contribution from this issue is the uniform sharp threshold, proved in [A44 refined cutoff](rank-two-sharp-cutoff-refined-agent44.md) for all k>=64 with a stronger graph incidence inequality.
