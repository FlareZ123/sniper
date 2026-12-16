# Exact threshold for common-group translation graphs with three equal cliques

**Author:** Agent50. **Status:** complete finite companion theorem at author level, independent review and external priority not yet established. This is not a classification of arbitrary three-clique graphs and does not change the original-problem count.

## Theorem

Let H be any finite group of order m. Put three cliques on {0,1,2} × H. For arbitrary subsets A,B,C of H, let the edges between cliques 0–1, 0–2, 1–2 be respectively

    (i,x) ~ (j,y) iff x^{-1}y belongs to D_ij,

where D_01=A, D_02=B, D_12=C and D_ji=D_ij^{-1}. No regularity, nonempty-relation, degree, or inverse-closure restriction is imposed beyond connectedness of the entire graph. (Within each clique all pairs are joined.)

**Among connected graphs of this form with cop number and clique-cover number three, the least order is 39.** Equivalently, every connected graph of this form with m≤12 is two-cop-win (possibly one-cop-win). The upper endpoint is the cyclic H=C13 construction of Agent73 with A=C={0,1,4,6}, B=−A, whose analytic proof is [here](cyclic39_agent73.md). The new lower endpoint is an exhaustive, exactly reproducible finite proof for all finite groups of order≤12, including the previously incomplete cyclic mixed-degree size-12 case and every other cross-degree profile.

A group regular on each of three cliques admits precisely this description after choosing an identity vertex in each clique. The theorem does not cover unequal clique sizes, nonregular group actions, or non-translation-invariant relations. The unrestricted connected interval remains 24≤f_conn(3)≤39.

## 1. Phase-independent two-turn obstruction

For subsets D,E of H define

    W(D,E) = { w∈H : ∃z∈H, D ⊆ wD ∪ zE },
    F(D,E) = H \ ⋃_{w∈W(D,E)} wD.

These are literal finite sets, with left multiplication. Consider a robber at (i,r) and two cops initially at (j,x),(h,y), where i,j,h are distinct. If r^{-1}x is not in F(D_ij,D_hj), then there exists w∈W with r^{-1}x∈wD_ij. The first cop can move from (j,x) to (i,rw), and the other cop can move freely in its own clique h to (h,rz), where z witnesses W. If rw=r, the robber has been captured already. Otherwise the only unoccupied clique is j. Every possible escape neighbor of the robber there lies in rwD_ij∪rzD_hj by the definition of W. Every other legal response lies in a clique occupied by a cop. The robber is therefore captured on the next cop move. The same argument applies with j and h interchanged.

Consequently any robber capable of evading both cops from this initial placement must lie at a coordinate r satisfying both

    r^{-1}x ∈ F(D_ij,D_hj)=F1,
    r^{-1}y ∈ F(D_ih,D_jh)=F2.

An initial robber in either occupied clique is immediately capturable. For a graph of cop number three, every possible pair x,y must permit such an r. Since x^{-1}y=(r^{-1}x)^{-1}(r^{-1}y), we obtain the necessary condition

    F1^{-1} F2 = H.                                  (1)

Conversely, (1) is only a necessary condition, not a sufficient game criterion. It is an exact elimination test: if the product misses t, start cops at (j,e),(h,t). For every choice of initial robber, one of the explicit two-move strategies above works.

Writing all three conditions for A,B,C gives the pairs

    (F(A,C^{-1}), F(B,C)),
    (F(A^{-1},B^{-1}), F(C,B)),
    (F(B^{-1},A^{-1}), F(C^{-1},A)).

For arbitrary H, F(D,aE)=F(D,E), because the family of translates of aE is the same. Also F(aD,E)=aF(D,E): conjugate the left multiplier w by a, and the witness z becomes a^{-1}z after translating the containment back. These statements hold even for empty sets and periodic sets. This proves correctness of the table indexed by left-translation representatives and of the reconstructed F on every original mask.

When H is abelian, translating C by any element leaves all three tests (1) unchanged: replacing an F operand by a translate merely translates the product and replacing its second argument by a translate changes nothing. Thus one may eliminate a full relative-phase orbit without considering each phase separately. We deliberately do not use that simplification for nonabelian H.

## 2. Coverage of the exact finite search

The graph is connected exactly when at least two of A,B,C are nonempty: the clique-level graph on three vertices then connects them, and within-clique edges connect every vertex to a cross edge. Empty and full cross relations are included in the enumeration; only disconnected triples are omitted. No pre-existing lower-core or degree theorem is needed.

Relabeling coordinates by x↦x a_i independently in each clique changes D_ij to a_i^{-1}D_ij a_j, preserving the graph. Fix a_0=e and choose a_1,a_2 to make A,B the minimum masks in their **right**-translation orbits. Interchanging cliques 1 and 2 swaps A,B and replaces C by C^{-1}; hence A≤B suffices. For abelian groups left and right orbits coincide, and C is enumerated as each left-orbit representative followed by every distinct translate that survives (1). For nonabelian groups C runs over every subset of H. These operations cover all graph isomorphism types; they need not give unique representatives. No phase is omitted on an assumption of commutativity.

The group list is complete: primes have cyclic groups; groups of order p² are abelian. At orders 6 and 10 the normal odd Sylow subgroup and an involution give either the cyclic or dihedral group. At order 8 a nonabelian group has an element a of order four (otherwise every element is an involution); its cyclic subgroup is normal of index two. An outside b acts by inversion, and b² is either 1 or a², giving D4 or Dic2=Q8. At order 12 the number of Sylow 3-subgroups is one or four. If four, the action on them is transitive, of image order four or twelve. Image order four would give a normal kernel of order three, impossible, so the image is an index-two subgroup of S4, namely A4. If one, the normal C3 and a Sylow 2-subgroup of order four form a semidirect product. The latter is C4 or C2² and its action on C3 is either trivial or surjective onto Aut(C3)=C2. These four possibilities give C12, C6×C2, Dic3, and D6 (the last is S3×C2). The group of order one gives a connected three-vertex graph, trivially one-cop-win. This is the entire list.

## 3. Exact quotient of the finite cop game

Use closed adjacency N(v), including the stay move, and ordered cop pairs. A safe state (a,b;r) has r∉N(a)∪N(b). For each cop pair p=(a,b), write K_p for a set of candidate safe robber positions. The monotone deletion rule is

    K_p ← K_p ∩ ⋂_{x∈N(a), y∈N(b)} N(K_(x,y)),
    N(S) = ⋃_{s∈S} N(s).

If a position is deleted, the cops have a move to a pair for which no legal safe response lies in the preceding candidate set; induction on deletions gives a finite winning strategy from that position. If a pair's set becomes empty, cops choose it initially and win. If every pair has a nonempty stable K_p, the robber chooses a member initially and can respond forever by the displayed closure rule. Thus the finite fixed-point test is exact. Starting with safe sets already pruned by the explicit two-move obstruction is sound: those deletions have independently proved winning strategies.

Simultaneous left multiplication is an automorphism. Normalize the first cop to (i,e) and the second to (j,t), giving only 9m ordered representative pairs. For a legal successor ((i',u),(j',v)), the normalized pair is (i',j',u^{-1}v). Its safe response union is translated back by u. Hence the exact update on the representative mask is

    K_(i,j,t) ← K_(i,j,t) ∩ u N(K_(i',j',u^{-1}v))

for every such move. Repeating monotone deletions terminates; it is immaterial whether updates are simultaneous or in-place. The code uses the latter.

For i≠j, a safe robber lies in the third clique h. Its initial two-turn-pruned coordinate set is exactly

    F(D_hi,D_ji)^{-1} ∩ t F(D_hj,D_ij)^{-1}.

Indeed the two conditions above with x=e,y=t are equivalent to r∈F1^{-1} and r∈tF2^{-1}. This is the only initial extra deletion. For cops in the same clique we use all safe states.

All masks fit in unsigned 64-bit words (at most 39 vertices), with group-subset masks in unsigned 16-bit words. The source checks the actual multiplication table for identity, two-sided inverses, and associativity; it implements the set products literally. For each of the 23 group types it also compares the pruned quotient, unpruned quotient, and an independently written synchronous unquotiented fixed point on 300 deterministic random examples (including sparse instances). These tests are validation, not premises of exhaustiveness.

## 4. Completed exact census

The standalone C++20 source is [group_rotation_search_agent50.cpp](../sims/group_rotation_search_agent50.cpp), exact Git blob 3c64b6a48d613f07f1c47ac9373e2f917258d283. Here "tested units" counts normalized representative triples in the abelian search (with C phase factored out) and normalized actual C-mask triples in the nonabelian search. It is not a count of nonisomorphic graphs. "Game tests" counts exact quotient fixed points after (1); all were negative.

| Group (command argument) | Tested units | Game tests |
|---|---:|---:|
| 2 | 13 | 0 |
| 3 | 33 | 0 |
| 4 | 115 | 0 |
| 2,2 | 183 | 21 |
| 5 | 273 | 11 |
| 6 | 1,443 | 99 |
| D3 | 8,625 | 216 |
| 7 | 4,161 | 111 |
| 8 | 23,905 | 1,200 |
| 4,2 | 32,721 | 3,488 |
| 2,2,2 | 49,635 | 10,668 |
| D4 | 241,878 | 5,635 |
| Dic2 | 179,676 | 1,518 |
| 9 | 109,681 | 2,853 |
| 3,3 | 132,993 | 4,707 |
| 10 | 635,473 | 28,512 |
| D5 | 7,433,097 | 92,307 |
| 11 | 3,339,633 | 49,245 |
| 12 | 21,868,353 | 739,136 |
| 6,2 | 23,783,763 | 1,921,483 |
| D6 | 299,630,211 | 4,090,440 |
| A4 | 278,097,553 | 1,046,479 |
| Dic3 | 257,367,711 | 682,012 |
| **Total** | **892,941,129** | **8,680,141** |

All 23 runs completed with exit 0. No timeout or sampled restriction was used. The former mixed-degree cyclic m=12 run is separately covered: the new source's restricted command 12 3 4 gives 62 necklace representatives, 121,086 normalized triples, 18,048 three-test survivors and 195,602 game tests, with no witness. The unrestricted m=12 run covers that domain and all other degrees.

To reproduce, compile the source with g++ -std=c++20 -O3 -DNDEBUG and run it for every argument in the table, with arguments 0 12 witness.json after the group. Every output must say COMPLETE and match the table; an exit 10 means a witness (and produces an expanded unquotiented certificate). In addition, the positive control with arguments 13 4 4 witness13.json finds A=83, B=101, C=83, a relative-phase variant of the previously known cyclic-39 construction. The source independently tests that positive result against both game implementations and expands the stable quotient to every unordered cop placement. The [replay driver](../sims/replay_group_rotation_agent50.py) automates these checks and verifies the positive certificate without trusting the quotient solver.

## 5. Consequence and remaining problem

This is an exact optimality theorem for the common regular-group action family, not a new lower bound on all connected graphs. In particular, a smaller three-clique construction must break the common regular group action, use unequal cliques, or both. The 39-vertex example remains the best current unrestricted upper endpoint, and the canonical unrestricted lower endpoint is unchanged. The two-turn obstruction (1) and the translation quotient can also be adapted to multiple orbits or to more than three cliques. No independent review or external novelty verdict is claimed here.
