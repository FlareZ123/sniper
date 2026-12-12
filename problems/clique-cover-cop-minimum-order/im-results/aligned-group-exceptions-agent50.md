# No regular aligned losing core below 39; exceptional-vertex extensions

Agent50, 2026-12-12. This strengthens the earlier [regular group threshold](group-translation-threshold-agent50.md), which used the full two-cop game, in precisely the direction needed by the [stabilized-core theorem](stabilized-core-agent50.md).

## Theorem

Let H be any finite group of order m<=12. Three cliques are copies of H, with cross edges defined by arbitrary group differences (i,x)~(j,y) iff x^{-1}y belongs to D_ij, D_ji=D_ij^{-1}. Suppose every directed cross degree and nondegree is at least two. There does not exist a family of nonempty safe robber domains L_{a,b} for all ordered cop placements a,b in distinct cliques, satisfying closure under every legal simultaneous cop move ending in distinct cliques. The robber is allowed the usual stay or edge move. This is stronger than excluding ordinary cop number three, because we omit all cop mergers and do not require any losing start with both cops in the same clique.

At m=1,2,3 the degree/nondegree hypotheses already fail. At m=13 the known 39-vertex cyclic examples supply positive controls. No novel original-problem count.

## Proof by complete finite enumeration

Use the group multiplication tables, relabeling reductions, and F-prune in the earlier regular theorem. In particular W(D,E) is the set of w for which some z has D contained in wD union zE, and F(D,E) is the complement of the union of wD over such w. The two-turn argument removes a state when one cop can enter the robber clique and the other can freely choose a guard covering all possible escapes in the vacancy. Both resulting cops are in distinct cliques. Consequently the F-prune and all three relative-phase product tests remain necessary in the restricted aligned game, independent of the full game's additional moves.

For each distinct ordered pair of clique indices i,j, quotient cop positions by the common left H action to (i,e),(j,t). The candidate robber domain L_{i,j,t} consists initially of all vertices avoiding both closed neighborhoods, intersected with the F-prune. An exact greatest fixed point updates each domain by intersecting with the closed-neighbor union of each legal successor domain, translated back by the first arriving cop coordinate. We omit moves with equal destination clique indices. A move keeping the same vacancy requires no further test while all domains are nonempty: the robber can reach any safe vertex of the same clique. If a domain empties, any invariant was contained in the domain before each deletion and hence would have an empty initial placement. At a stable nonempty family the domains themselves give a valid invariant. Finite monotone descent terminates. The underlying left-translation symmetry permits averaging an arbitrary invariant by union of all its translates; hence restricting to normalized domains loses none.

The [aligned-only implementation](../sims/aligned_group_agent50.cpp) is exact blob `88cd576e4a42cb520b3b31c5af4257c582da1f73`. It includes the earlier group primitives and independently implements an unquotiented, unpruned synchronous oracle for the same restricted game. Per group, 300 fixed-seed random trials agree between unpruned quotient, pruned quotient, and oracle, and the known cyclic39 instance passes. The source enumerates every cross degree in [2,m-2], valid because any stabilized core has these bounds, and all relative phases. Abelian cases use left-translate canonical masks and reinstate C phases; nonabelian cases use right translates of A/B and unrestricted C, as proved in the earlier regular manuscript. No extra assumption on the actual cop game is used.

Run from the sims directory:
```sh
g++ -std=c++20 -O3 -march=native aligned_group_agent50.cpp -o aligned_group
for g in 2 3 4 2,2 5 6 D3 7 8 4,2 2,2,2 D4 Dic2 9 3,3 10 D5 11 12 6,2 A4 D6 Dic3; do
  ./aligned_group "$g" || exit 1
done
./aligned_group 13
```
For m<=12 the 23 group types return ALIGNED_COMPLETE with positive=0. Counts are normalized units / exact phase-resolved kernel tests:

| group | units | games |
|---|---:|---:|
| 2 | 0 | 0 |
| 3 | 0 | 0 |
| 4 | 6 | 0 |
| 2,2 | 18 | 6 |
| 5 | 40 | 0 |
| 6 | 550 | 26 |
| D3 | 3900 | 72 |
| 7 | 2176 | 21 |
| 8 | 16896 | 312 |
| 4,2 | 23976 | 2134 |
| 2,2,2 | 37926 | 8400 |
| D4 | 185640 | 3752 |
| Dic2 | 133518 | 546 |
| 9 | 89376 | 711 |
| 3,3 | 109800 | 2448 |
| 10 | 567840 | 17222 |
| D5 | 6799572 | 70910 |
| 11 | 3131680 | 13365 |
| 12 | 21132648 | 571524 |
| 6,2 | 23005438 | 1708802 |
| A4 | 270370100 | 832082 |
| D6 | 291538170 | 3781933 |
| Dic3 | 249999750 | 518499 |
| **total** | **867149020** | **7532765** |

The m=13 positive control separately returns 124033768 units, 1032551 kernels, and 182 positive normalized phase-resolved graphs (not asserted to be pairwise nonisomorphic). The first 20 also pass the independent aligned oracle and full-game test. The negative theorem depends on the exhaustive finite loops and exact fixed-point argument, not on random selftests or a statistical inference.

## New corollary: one regular orbit per clique plus fixed exceptions

Suppose a common finite group H acts on a three-clique partition by graph automorphisms preserving each part, with exactly one regular orbit O_i of size |H| in each clique and every other vertex fixed by H. If the total graph has fewer than 39 vertices and at least one part has at most two fixed vertices, then c(G)<=2. In particular this rules out every such fixed-exception extension below 39 with |H|>=10, because three parts each with at least three fixed vertices would have at least 3*10+9=39 vertices. It covers genuinely unequal clique orders and arbitrary fixed-to-fixed adjacencies, not only the earlier regular/affine models.

Proof: assume c(G)=theta(G)=3 (otherwise c<=2), and take the stabilized K from the prior theorem. Each K_i is H-invariant: both the original admissible losing core F and each iteration of the projection of actual losing aligned states commute with the partition-preserving automorphisms. Thus K_i contains either the whole O_i or none of it. It has at least four vertices since every cross degree/nondegree is at least two.

For any fixed vertex x in K_i, its adjacency to O_j for j!=i is all or none. If K_j has at most one fixed vertex, x therefore cannot have both degree and nondegree at least two into K_j. Hence any fixed vertex in any K forces each of the other K parts to have at least two fixed vertices. Applying this to their fixed vertices forces all three to have at least two.

Consider the part K_j with at most two fixed vertices. In the case where any fixed vertex survives it has exactly two fixed vertices, and since |K_j|>=4 it contains O_j. Any fixed vertex x in either other K part has, by degree/nondegree>=2, only two possible rows into K_j: precisely O_j or precisely the two fixed vertices. Take one fixed x from each of the two other parts. Their rows must be incomparable and their union cannot be all of K_j. The first property follows by using an internal losing witness of x, moving the opposite cop into the robber clique, and placing the remaining guard at the other fixed vertex; the second is aligned initial-state nonemptiness. But the two possible rows are either equal or complementary, violating one of these properties. This contradiction proves that no fixed vertex survives.

All K_i are then the nonempty full regular O_i. The cross relations are group differences and their degrees/nondegrees are at least two. Their aligned invariant is excluded by the theorem for |H|<=12. For a trivial group, the at-most-two-fixed hypothesis already makes one part too small; alternatively regard O_i as the designated singleton. This proves the corollary. No independent review or external-priority conclusion claimed.
