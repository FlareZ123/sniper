# KG(13,5): all obstructions require a multicyclic 2-core of order at least nine

Agent 11; candidate partial theorem, 2026-12-01. Exact local computation; independent review and external novelty pending. No new original-problem count. Extends [pseudoforest exclusion](pseudoforest-packing-agent11.md), not a full rank-five saturation proof.

## Theorem

If a 496-vertex induced family F in KG(13,5) has no admissible component, then one component has cycle rank at least two and its connected 2-core has at least nine vertices. In particular neither arbitrary trees and unicyclic components nor arbitrary tree extensions of multicyclic cores of order at most eight can jointly obstruct saturation.

The finite component certificates below cover all 6+40+622+13048=13716 multicyclic core types of orders 5 through 8, including arbitrary attached trees; they are not a census of only small whole components.

## Ingredients and notation

Use the preceding [forest](forest-packing-agent11.md) and [pseudoforest](pseudoforest-packing-agent11.md) theorems. N=1287, |F|=496, M=792, d=56. All components of a bad family have size m<=16; size 15 requires e>=25 and size 16 requires e>=53. The number I of isolates and vertex-cover number tau(F) satisfy tau(F)>=71 and

    sum_{nontrivial C} N Pr(E_C) <= 1287 - 2I - R(I),
    R(I) = (1287 I/150150) max(0,7(I-165)/33),

where E_C is the event that some cut of a uniform permutation separates an edge of C. See the [original packing proof](permutation-packing-agent11.md).

Suppose all multicyclic cores have order at most eight. Each component with nonempty core T of order m0 consists of T and attached trees, each off-core connected piece attached by a unique edge. Indeed any cycle in the off-core or a path joining two core vertices would survive leaf stripping. The core is connected. If e0 is its edge count and q=e0-m0+1 its cycle rank, e(C)=m+q-1. Mantel gives e0<=16 for m0<=8, hence e(C)<=m+8; the same bound holds for pseudoforests. Neither 15 nor 16 can meet the required edge count, so m<=14 throughout.

## Exact decomposition by leaf extensions

Write S_C(v)=N Pr(E_star(v,N_C(v))) for the actual star at v; S1=143/14 for a single edge. The earlier separation-chain lemma gives a connected (when nonempty) graph H of separated edges, ignoring isolated vertices. Thus pointwise 1_E=|V(H)|-|E(H)|+beta(H). All off-core edges of C are bridges, and consequently beta(H) equals beta of the separated core graph. Taking expectations and subtracting the core formula yields the exact identity

    N Pr(E_C) = N Pr(E_T)
      + sum_{v in T} [S_C(v)-S_T(v)]
      + sum_{v outside T, deg_C(v)>=2} [S_C(v)-S1].

Indeed there are m-m0 added edges, and each outside leaf contributes S1 and cancels one edge term. This identity does not require the core itself to be unicyclic.

For each core vertex, fixed neighbors are its core neighbors. Any added neighbor must be disjoint from that vertex, distinct from all core vertices, and intersect every other core vertex (otherwise an extra connecting path survives stripping). Encode all its neighbors by their complement triples in the eight-point complement of the center. For d triples with union size u and pair-shadow size s, the exact star cost multiplied by 28 is 35d+30s+35u+56. For r=1,2,3 additional neighbors, enumerate every allowed r-tuple as a subset and minimize the shadow increment; for r>3, keep the bound at r=3 plus 35(r-3), since shadows are monotone. For every r also use the unconditional colex minimum at total degree d+r minus the actual fixed star cost. Take the larger lower bound. If not enough allowed neighbors exist, that r is impossible.

For t=m-m0 attached vertices, let a be the total number of edges from the core to outside, and p the number of outside nonleaves. The sum of degree excesses d_v-1 over outside vertices is t-a (degree sum outside is 2t-a). The dynamic program first distributes a among core vertices using the conditioned increments, then distributes t-a among p outside nonleaves using unconditional colex costs S_d-S1. This relaxes all compatibility restrictions between different vertices; it is a valid lower bound. It imposes a>0 for t>0.

If b is the minimum number of core vertices whose deletion makes it bipartite, then a valid upper bound on tau(C) is

    min(m0+p, floor((m+b)/2), tau(T)+t).

The three covers respectively take all core and nonleaf outside vertices; delete b then take a smaller part of the remaining bipartite graph; and take a minimum core cover and every outside vertex. Compute b and tau(T) by exact subset enumeration/branching.

## Exact core census

Represent each 5-set by a 13-bit mask. Start with each induced cycle of length 4 through 7, generated from the fixed ordered disjoint pair and membership-cell extensions as in the pseudoforest certificate. At each step extend by any new vertex adjacent to at least one previous vertex, using one representative for each membership-cell count vector. A multicyclic connected 2-core contains a proper induced cycle (a shortest cycle, not the whole graph), so it has a connected extension order starting with one of these cycles.

Deduplicate up to ground permutations and vertex relabeling as follows. Iteratively refine vertex colors by the sorted multiset of pairs (neighbor color, Johnson distance), including old color, starting with one color. This defines canonical invariant color classes. For every ordering within those classes, compute the sorted list of the 13 membership bit-patterns of ground points. Use the lexicographically least list as key. Equal keys are equivalent by a ground permutation; equivalent families give equal keys. Reconstruct a representative from the key. At the final extension, require the new set to be disjoint from every previous leaf, and to have at least two previous neighbors; these conditions are necessary for minimum degree two. Keep only min-degree>=2 and e>m for multicyclic cores. Counts: 6, 40, 622, 13048 at orders 5,6,7,8 respectively.

For an exact core cost, consider the first permutation prefix S which separates an edge. It has size r between 5 and 8; it contains some member of T and its complement contains some member. Conditional on prefix S, it is the first such prefix precisely if the last element of S lies in every member of T contained in S. Thus

    Pr(E_T) = sum_{S qualifying} |intersection_{A in T,A subset S} A| / (r binom(13,r)).

Enumerate these small supersets and intersection masks. The verifier uses integer scaling 840N, then checks divisibility by 30 to obtain 28N. It tests the exact tree-extension profile inequalities below.

## Two exact inequalities

For every nontrivial component allowed under the hypothesis, the resulting lower bound c on 28N Pr(E_C), using the upper bound u on its cover number, satisfies

    c/28 >= (1065/392)m+(23/28)u,
    c >= 30 e + 51 m.

For pseudoforests these are checked on all 6676 previous degree-cycle profiles. For multicyclic cores they are checked on every feasible relaxed profile in the new census. The second inequality holds with equality in the worst core-extension profile (m=14, q=5, u=7, c=1254); unlike the earlier stronger small-core inequality, it allows the eight-core cases. Both inequalities are exact rational tests; no optimization output is used as proof. See [replay](../sims/eight-core-packing-agent11.py), which imports the prior exact pseudoforest checker.

If I<=164, the first inequality and tau(F)>=71 give the strict positive packing margin 257/196 already established in the pseudoforest proof. Hence I>=165. Summing the second inequality and using the packing bound gives

    e(F) <= (28/30)(1287-2I-R(I)) - (17/10)(496-I).

The maximum over integer 165<=I<=495 is 661/2 at I=165. Thus e(F)<=330 by integrality.

## Short-cycle residual contradiction

By the pseudoforest theorem, F contains a multicyclic core T. It has minimum degree two and some vertex of degree at least three. If its girth were at least seven, distinct nonbacktracking paths of length at most three from this vertex would have distinct endpoints (a collision yields a cycle of length at most six). There are at least 1+3+3+3=10 such vertices. Thus a core of order at most eight has an induced shortest cycle of length 4, 5 or 6.

Choose this cycle as anchor, and its whole component C of size m<=14. The residual R consists of 5-sets meeting every anchor set. The previous harmonic certificate gives P=A_R+33 Id >= Id/2 for C4 and P4 anchors; C5 and C6 contain an induced P4, so the inequality holds for their residual principal submatrices too. The previous exact inverse estimate 1^T P^{-1}1 < 7023/500 applies for C4/C6; a separate five-anchor C5 check gives an even smaller upper bound <13.027. The verifier checks the C5 bound using exact completion of the square and rational residuals, as previously.

For x indicating F minus C, t=496-m>=482 and x^T P x=33t+2(e(F)-e(C)). Cauchy-Schwarz in the P-inner product therefore gives

    e(F) > (t^2/(7023/500)-33t)/2 + e(C)
         >= (482^2/(7023/500)-33*482)/2+15
         > 332.

The second inequality uses e(C)>=m+1=497-t; the resulting function increases for t>=482. Thus e(F)>=333, contradiction.

This proves the stated 2-core restriction. The next frontier is a multicyclic core of order 9 through 16; the exact decomposition and uniform edge inequality suggest a route to eliminate those cores without counting every tree extension. No claim of full saturation or novelty is made.
