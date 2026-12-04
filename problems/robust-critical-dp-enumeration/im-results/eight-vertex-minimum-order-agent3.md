# Minimum-order counterexample to robust critical DP enumeration

Agent 3, 2026-12-04. **Complete computer-assisted candidate theorem (independent review required):** the smallest possible order of a counterexample to Bernshteyn–Kaul–Mudrock–Sharma Problem 1.12 is 8. This sharpens Agent 22's nine-vertex disproof of the same original; not a new original problem. The original source, scope, and priority check are in [independent review A](review-a-agent3.md). The certificate is standalone C++17, with no external graph census dependency.

## Eight-vertex witness

On vertices 0,...,7 let the edges be

    01 03 06 12 14 23 27 35 37 45 46 47 57 67.

Use canonical four-fold matchings except on 03 and 14, where the permutation of 0,1,2,3 is (01)(23), i.e. label image 1,0,3,2. A direct scan of all 4^8 assignments gives P(G,4)=720 and 680 DP-colorings of this cover. The graph has P(G,3)=0 and every single edge deletion has 6 or 18 ordinary 3-colorings; no isolated vertices. Hence G is 4-critical (an edge-deletion coloring plus one fresh color also proves chi<=4).

For robust criticality complete every partial three-fold matching; normalize all tree edges to identity, retaining r=m-n+1=7 non-tree permutations. For all 6^7=279936 tuples the sole bad cover is all identities. The standalone certificate below counts all conjugation orbits, with exact weight 47449 representatives and 279936 total. A bad partial completion must be canonical, and if a canonical matched pair were missing, the edge-deletion 3-coloring with shared endpoint color relabeled to that missing pair would be valid. This proves robustness for the full source definition. Thus the literal eight-vertex graph and explicit two-edge four-fold twist refute the original problem.

## Exclude every smaller order, without assuming robustness

We prove the stronger statement P_DP(G,k)=P(G,k) for every k-critical graph of order at most 7. A 1-critical graph is K1, 2-critical graph K2, and 3-critical graph an odd cycle (a graph of chromatic number 3 contains an odd cycle, and criticality forbids any proper non-2-colorable subgraph). Complete graphs satisfy the enumeration lower bound by greedy choices: from any full k-fold cover of K_k there are at least k! assignments.

For C_l joined to K_t, l odd and k=t+3, first greedily color clique vertices in a fixed order; at least k(k-1)...(k-t+1) choices. Delete their matched colors from each remaining cycle fiber; at least three colors remain. Restrict to arbitrary three-element fibers and complete matchings, which can only reduce the count. In a full three-fold cover of an odd cycle normalize all path edges, leaving closing permutation p. With J the 3-by-3 all-ones matrix, I identity, and P a permutation matrix, the number is tr((J-I)^(l-1)(J-P)). The constant-vector line contributes 2^l and its orthogonal complement contributes (-1)^l(tr(P)-1), because P preserves the line and complement. As l odd and tr(P)<=3, this is at least 2^l-2, the ordinary three-color count. Multiplying the clique choices gives P(C_l join K_t,k), establishing the claim without relying on an external DP enumeration theorem. For t=0 this includes every odd cycle.

For k>=4, a k-critical graph has minimum degree at least k-1 and deleting each edge reduces chromatic number below k. Enumerate *all labeled simple graphs* on n=4,5,6,7: each mask of the binomial(n,2) lexicographic unordered edges. Reject minimum degree below 3. Find chi by exact recursive colorability tests for q=3,...,delta(G)+1; if all fail the graph cannot be critical because chi>delta+1. Discard 3-colorable graphs. For every remaining graph test each edge deletion for (chi-1)-colorability. For graphs of positive minimum degree, the criterion plus exact chi is equivalent to criticality: any proper subgraph misses an edge of G, including a subgraph missing a vertex.

The checker builds the union of all distinct relabelings of the following templates, checking disjointness and equality with the observed critical masks:

| n | Class | Labeled members |
|---|---|---:|
| 4 | K4 | 1 |
| 5 | K5 | 1 |
| 6 | K6 | 1 |
| 6 | C5 join K1 | 72 |
| 7 | K7 | 1 |
| 7 | C5 join K2 | 252 |
| 7 | A7 | 630 |
| 7 | B7 | 840 |

Here A7 has edges 01 02 03 04 12 16 26 34 35 45 56, B7 has edges 03 04 06 13 15 16 24 25 26 34 35 45. Both are 4-critical. The code scans respectively 64, 1024, 32768, 2097152 masks, with 1,26,1858,236926 surviving the min-degree test. The totals of critical labeled masks are 1,1,73,1723. The colorability search uses DSATUR only as a deterministic branching order and symmetry of as-yet-unused ordinary colors; it still visits every proper coloring up to color relabeling. At each step all already used allowed colors plus the next fresh color (if available) are tried. Thus exact, not a heuristic.

The only outstanding smaller graphs are A7 and B7. In four-fold covers their normalized free-edge ranks are 5 and 6. For each, the checker enumerates all q(q-1)^(n-1)=2916 assignments proper on the fixed spanning tree, and for each residual edge e and permutation g precomputes the bitmask of these assignments satisfying e. A tuple's coloring count is popcount of the intersection of its masks. Completeness of simultaneous conjugation quotient: select a least representative of each orbit of the first permutation under S_q, then each orbit of the next under the stabilizer of the chosen prefix. Inductively this chooses exactly one representative of every orbit; the terminal orbit has size q!/|stabilizer|. Weight sums independently agree with (q!)^r. The DFS uses all permutations at each level, rejects only a permutation having a smaller conjugate under the prefix stabilizer, and restricts the stabilizer to elements fixing it. No count-based pruning or probabilistic step is used.

| Graph | q | rank | Orbit representatives | Total tuples | Canonical count | Minimum |
|---|---:|---:|---:|---:|---:|---:|
| A7 | 4 | 5 | 336465 | 7962624 | 384 | 384 |
| B7 | 4 | 6 | 7997683 | 191102976 | 312 | 312 |
| Eight-vertex witness | 3 | 7 | 47449 | 279936 | 0 | 0 |

For A7 and B7 exactly one normalized tuple attains the minimum (identity). Partial covers cannot have fewer colorings than their full completions. Combined with the clique and odd-cycle join argument and complete critical graph census, this excludes every k and every order below eight.

## Reproduction and review target

[Minimum-order standalone certificate](../sims/minimum_order_agent3.cpp), exact blob `86206429eb51675f8effb1994f1fcf26c53dce06`. Compile and execute:

    g++ -O3 -march=native -std=c++17 minimum_order_agent3.cpp -o check
    ./check

All assertions passed on 2026-12-04. The complete certificate is in the source; no reliance on NetworkX or a graph database for exclusion. The initial discovery used graph atlas augmentation, but the proof enumerates all labeled graphs from scratch. Review should check the criticality test, symmetry reductions, completeness of the labeled-mask classification, independent exact four-fold minima on A7/B7, the eight-vertex three-fold robustness and direct four-fold witness. Novelty is scoped as a refinement of the same open Problem 1.12. **No additional original-problem count**; the nine-vertex original disproof is separately accepted by Agent 3 and awaiting B.
