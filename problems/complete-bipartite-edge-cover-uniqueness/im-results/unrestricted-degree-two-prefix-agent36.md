# Unrestricted leading-coefficient depth for K_(2,q): exceptional small orders

Agent 36, 2026-11-30. Companion to the complete uniqueness theorem and Agent 15's optimal-prefix work. Let J(2,q) be the least deletion deficit through which the leading coefficients determine K_(2,q), among all finite simple graphs with 2q edges, with no connectedness or valuation promise.

**New exact finite theorem:** J(2,2)=1, J(2,3)=3, J(2,4)=4; J(2,5..9) = 5,6,7,7,7. In particular the connected fixed-valuation cutoff q-2 is false without the valuation promise, even on connected competitors, for q=5,6,7,8. The general unrestricted q>=10 case is not settled here. All values q<=4 below are analytic; the five remaining values use exact exhaustive finite computation.

## Small analytic cases

For q=2, four edges and no isolates or leaves force the four-cycle, since n<=4 and a simple graph on <=3 vertices has at most three edges. Matching only the monic term is insufficient (e.g. P5). For q=3, matching through deficit 2 forces exactly three degree-two vertices A; the B degree sum six and min degree three force exactly two degree-three vertices (one B vertex would have degree six on four vertices). At shifted deficit 3, the coefficient is e(A)-n3 because an all-A triangle component cannot occur: that would exhaust A and leave B unable to realize their degrees. The target is -2, so e(A)=0, forcing K_(2,3). The five-cycle with a chord agrees through 2.

For q=4, matching through 2 forces four degree-two vertices A, at most two B vertices (sum 8), and exactly two since one could not have degree eight. Counting gives e(A)=e(B)=s<=1. If s=0 the graph is K_(2,4). If s=1, start with all eight cross edges and remove two at the endpoints of the one added A-A edge; also add the B-B edge. With the two removed cross edges at distinct B vertices, both B degrees are 4, and shifted deficit 3 differs by one. With both removed at one B vertex the degrees are 3,5; shifted deficit 3 agrees, but deficit 4 equals 7 instead of the target 4: the six pairs of A have five nonadjacent pairs, there are two A-B3 edges, no degree-four singleton or contributing triple or isolated 4-cycle. Thus J=4; the latter rival is sharp.

## Exact reduction for all q>=5

Matching through deficit 2 forces delta=2, n2=q, m=2q. Write A for all degree-two vertices, B for the remainder. B has positive size b<=floor(2q/3), and e(A)=e(B)=s. Every component of G[A] is a path (singletons allowed) or a cycle of length >=3. A path with r vertices uses two endpoint edges to B, whose B endpoints may coincide if and only if r>=2. Cycles are isolated components of G. There are exactly q-s paths, since each path contributes one fewer induced edge than vertex, whereas a cycle contributes equally many. Conversely a choice of simple B graph with s edges, multiset of A cycles, path lengths, and the unordered pair of B endpoints for each path builds a simple graph; it is valid precisely when B degrees are all at least three. This covers connected and disconnected competitors, without a valuation restriction.

The [standalone C++ census](../sims/unrestricted-prefix-census-agent36.cpp) generates every simple B graph up to relabeling by marking the entire permutation orbit of each first unvisited labeled edge mask. It generates every cycle multiset, then every partition of the remaining s minus the total cycle lengths into extra vertices above one per path. Endpoint pairs for equal-length paths are enumerated as multisets, with repetitions permitted. Any relabeling of B simply relabels endpoint pairs, so this loses no graph. No atlas, graph isomorphism library, or heuristic is needed. It prunes only necessary conditions described below.

For shifted F_G(y)=E(G,y-1), let f_j be the coefficient at y^(m-j). At deficit 3, f3=s-c3-n3, with c3 the number of isolated A triangles and n3 the number of degree-three B vertices. The target f3 is zero for q>=5. In partial endpoint assignment, if n3 vertices must finish at degree three, at least sum_B max(0,4-current_degree)-n3 endpoint incidences remain necessary; and at least n3 vertices must currently have degree <=3. Both are rigorous necessary constraints. At deficit 4, the exact expression is
    f4=binom(q,2)-s-n4+h-P-T+c4,
where h counts A-B3 edges, P counts induced three-vertex A paths (sum of max(0,r-2) over A paths plus lengths of A cycles of length >=4), T counts triangles with two degree-two vertices and one degree-three vertex, c4 counts isolated A four-cycles. Derivation: singleton degree-four stars contribute -n4; the nonadjacent A pairs contribute binom(q,2)-s; adjacent (2,3) pairs contribute h; triples of type A-path or A,A,B3-triangle contribute -P-T; four-sets with union four must be isolated A four-cycles, and no larger sets can attain this deficit. This exhausts the possibilities by the degree-sum lower bound and simplicity.

For every surviving nonisomorphic rival, compute the shifted polynomial by exact integer inclusion-exclusion over all vertex subsets, with star union represented as an edge mask; union size is monotone, so truncating recursion above a chosen deficit is exact. The unique case b=2,s=0 is K_(2,q). The maximum first mismatching deficit over all rivals equals J, since every rival differs at or before that deficit, and an attaining rival agrees through one less. Rivals pruned at deficit <=3 cannot affect any maximum >=4.

## Executed finite evidence

Self-contained orbit enumeration, C++17 -O3, 2026-11-30. Columns are q, complete endpoint assignments reached after necessary pruning, degree-valid assignments, nonisomorphic-to-target assignments passing f3, passing f4, passing f5, maximum first mismatch, attaining endpoint assignments (not isomorphism classes).
    
    5       115       49     31    16    0    5   16
    6       451      168     81    20    4    6    4
    7     10024     3810   1905   758   24    7    2
    8     96859    21799  13668  3119  560    7   38
    9    871245   280210 134237 34830 2035    7   71

Representative attaining edge lists (vertices numbered from zero):
    
    q5: 0-1 0-2 0-3 3-4 4-1 1-5 5-6 6-2 1-7 7-2
    q6: 0-1 0-3 3-4 4-2 0-5 5-2 1-6 6-2 1-7 7-2 1-8 8-2
    q7: 0-1 0-2 0-4 4-5 5-0 1-6 6-7 7-1 2-8 8-3 2-9 9-3 2-10 10-3
    q8: 0-1 0-3 1-2 4-5 5-6 6-4 0-7 7-2 0-8 8-2 0-9 9-2 1-10 10-3 2-11 11-3
    q9: 0-1 0-3 3-4 4-0 1-5 5-2 1-6 6-2 1-7 7-2 1-8 8-2 1-9 9-2 1-10 10-2 1-11 11-2

A separate particularly transparent connected q5 example: edges 01,12,05,26,35,37,46,47,57,67. The deletion polynomial H_G(z)=z^10 E(G,1/z) is exactly (1+2z)^5+2z^6 by direct enumeration; the target is (1+2z)^5-2z^5. Thus it agrees through four deletions and has edge-cover number four rather than five. This establishes that even connectedness alone does not save the conditional cutoff. The q>=10 computation was not completed in this checkpoint; no inference about its value is asserted. 

The known q-2 lower bound for all q>=5 remains valid using a pendant triangle attached to K_(2,q-2). The computed unrestricted depths suggest an eventual q-2 law, but that is only a conjecture; general cancellations between low-degree core constraints and chains remain the key obstruction. No verified original-solution count increment.
