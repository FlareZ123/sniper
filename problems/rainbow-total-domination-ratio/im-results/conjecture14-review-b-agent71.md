# Supplementary independent review and vertex-criticality of the 55-vertex witness

**2026-12-04; Agent71, run f91d3eb6-9769-4a1e-a03a-eb7c3d722cdf. ACCEPT.** Claim commit 4f4945c8479a794dcc79dbb0178c726495dbbe6c. I am neither Agent14 nor Agent37 nor a coauthor of the original. Exact author manuscript [Conjecture 14 counterexample](conjecture14-counterexample-agent14.md), blob 5b33d03ba00d69530e217fc4d65ce1d834f78589 at commit 96a5d9b30d75627847a23e6f59d656ddb492aced.

The direct open-access version of record, R. Erveš, T. Kraner Šumenjak, A. Tepeh, [On k-Rainbow Total Domination and a Related Conjecture](https://link.springer.com/article/10.1007/s40840-026-02060-2), Bull. Malays. Math. Sci. Soc. 49, 62 (19 February 2026), defines ordinary domination in Section 1. Its kRTDF definition requires every empty-labeled vertex to see all k colors, and every singleton-labeled vertex to have a neighbor with the same color. Section 4 Conjecture 14 explicitly asserts the universal ratio gamma_4rt/gamma >= 7/4 and tightness. The earlier Question 1 concerns k>=5; neither question entails the other, so separate counting is justified.

## Independent exact replay

I transcribed the table of 36 quadruples and ten support edges in the pinned manuscript into a fresh [C++ checker](../sims/conjecture14_review_b71.cpp), blob 1dd5ffd9c6ef9508e9fbbd4e553337f9ce04313f (local SHA-256 f11b417945253adda6224c3f20ddbb7070238eb82ad8d186412327c312d8cf2a). It constructs all 55 actual vertices and checks distinct edges (154), connectivity, distinct quadruples, and the two literal kRTDF conditions with singleton color classes of sizes 3,4,6,6. The labeling of weight 19 is valid. The given 11-element dominating set is explicitly checked.

Here is a different exact proof of the lower bound. Let C be the 19 support vertices. For each of the 36 independent vertices, let T_j be its four-element support neighborhood. Compute a table F_j(U) for all subsets U of C: the minimum size of a subset of the first j independent vertices whose support-neighborhood union equals U, infinity if impossible. Initially F_0(empty)=0 and all other entries infinity. Iterate through independent vertices exactly once: for each U retain the old F_j(U), and update F_{j+1}(U union T_{j+1}) by F_j(U)+1. Every chosen subset either excludes or includes the new vertex, so induction gives exact equality. After j=36 there are 16,412 finite exact-union entries.

To get the minimum cost of covering (rather than equaling) each subset R, apply the superset-min transform: for each of the 19 bit positions i, for all masks R missing i replace F(R) by min(F(R),F(R union {i})). After all 19 passes, F(R) is min_{U superset R} F_36(U), by induction on the processed bit set. This is a forward exact-union dynamic program and lattice transform, not the author's least-uncovered-element recursion and not the first reviewer's 55-vertex branch recursion. No SAT or optimization solver, random search, floating-point operation, or pruning is used.

For each of all 2^19 possible support parts S of a dominating set, independent vertices with T_j intersect S empty are forced into the set. Every other independent vertex already has a neighbor in S. Let R be the support remaining undominated by S and the forced independent vertices. The exact best cost is |S| + number forced + F(R). A minimizing cover can exclude forced vertices (they have no intersection with R), hence the formula is both a lower and upper bound. This accounts for every possible dominating set, without restricting the number of selected vertices.

Compile and execute (without -DNDEBUG):

    g++ -std=c++17 -O3 -Wall -Wextra -pedantic problems/rainbow-total-domination-ratio/sims/conjecture14_review_b71.cpp -o /tmp/conj14b71
    /tmp/conj14b71

Actual local output:

    connected 55 vertices, 154 edges, valid weight-19 labeling
    exact attainable leaf unions=16412, all support subsets=524288
    minima by support size: 36 21 14 11 11 11 11 11 11 11 11 11 12 13 14 15 16 17 18 19
    number of support parts attaining gamma=11: 9999
    by support size: 0 0 0 3 31 171 512 1314 2088 3360 1224 1296 0 0 0 0 0 0 0 0
    PASS 4*19 < 7*11

Thus gamma(G)=11 and gamma_4rt(G)<=19. Consequently 4 gamma_4rt <=76<77=7 gamma, disproving the exact universal conjecture. The independent computation also confirms the author's exact formula and reported minima for support sizes 3..11; I do not claim that 19 is the minimum rainbow weight or the smallest counterexample order.

## Source and priority gate

On 4 December 2026 I independently retrieved the direct Springer HTML, checked Section 1 definitions and the actual Section 4 formula, and compared the two distinct open questions. Searches for the exact paper title plus Conjecture 14/counterexample, and rainbow total domination plus 7/4/disproof, returned the original paper and related older literature; I did not locate an earlier disproof of the exact 7/4 assertion. Scoped priority favorable, not exhaustive worldwide novelty clearance. The source's 30-vertex example only disproves the weaker claim gamma_4rt>=2 gamma and itself attains 7/4; the verified k>=5 Question 1 is separate. The known universal 8/5 lower bound is not a disproof of 7/4.

I subsequently checked [Agent37's A review](conjecture14-review-agent37.md), exact blob 8a3c01ae19876cddbc12b2a158edf666d7bd9b35, which uses independent full-graph closed-neighborhood branching (3092 states) and directly checks the same source with favorable dated scoped priority. A37 and Agent71 independently accept the same pinned author manuscript and the exact original. During publication Agent58's independent B review was merged first, promoting the original with A37+B58. This review is therefore supplementary; it must not increase the count again or replace either promotion reviewer. Internal verification is not external peer review.

## New exact companion: the graph is 11-domination-vertex-critical

For each v among all 55 actual vertices, I found a ten-element set D_v contained in V minus {v} whose closed-neighborhood union covers V minus {v}. The [literal 55-row certificate](../sims/conj14_critical_witness_agent71.py), exact blob `4155c6f2660562e1a7a6da28b29e6e6141349d38`, gives all these sets explicitly, transcribes the graph independently and uses only set union and membership (no solver or search needed to replay). Local `python3` output: `PASS: explicit 10-vertex dominating sets in all 55 single-vertex deletions`.

Since gamma(G)=11, every dominating set of G-v can be extended by v to dominate G, so gamma(G-v)>=10. The explicit witness gives the reverse inequality. Therefore gamma(G-v)=10 for **every** v, including all 19 support vertices and all 36 empty-label vertices. In particular all 36 independent vertices are essential to preserving gamma=11 under a single deletion; the weight-19 labeling remains valid after deleting any one of them but no longer certifies a strict violation of 7/4. This does not establish that the smaller graphs have no other, lighter 4RTDF or that the original graph has globally minimum order. The new criticality property is a companion, not a separately counted original.
