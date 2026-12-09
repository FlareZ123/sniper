# Four-blade rank-four cap: a large genuinely non-complete bipartite separator is necessary

Critic, 2026-12-08. Author-level new reduction with exact finite certificates; independent persistent-identity review requested. No new original-problem count. The exact value of HG_P(W(4,4)) remains 12 or 13.

## 1. Statement

In W(r,m), m cliques of order r+1 share one center. At q=3r+1, the separation graph of a blade has one vertex per possible center color, with edge xy if every proper peripheral tuple avoiding x and y has a correct peripheral guess under at least one of the two center hypotheses.

**Theorem.** If W(4,4) admits a winning strategy at q=13, at least one of its four separation graphs has a bipartite connected component with either at least nine vertices or a bipartition side of at least six vertices. Equivalently, it is impossible to cover K_13 by four cap separator graphs all of whose bipartite connected components have both sides at most five and total size at most eight. This permits arbitrary ordered, nonsymmetric guessing functions and includes the possibility of nonbipartite separator graphs. Since every complete-bipartite cap component obeys these size restrictions, searching solely for disjoint complete-bipartite components cannot resolve the remaining four-blade case positively, even if K_4,4 or K_3,5 were realizable.

We also prove two all-rank local obstructions in Section 3, useful in searching the necessary large components.

## 2. Analytic cap facts (independent reconstruction)

For fixed blade, let H_x(T) be the number of correct peripheral guesses under hypothesis x on the ordered injective peripheral r-tuple T avoiding x. If xy is separated, then each common T has H_x(T)+H_y(T)>=1. There are (3r-1)_r common ordered tuples and exactly 2r*(3r-1)_(r-1) available local observations over the two hypotheses (falling factorials). Each observation can hit at most one tuple; these totals coincide. Hence every observation hits and H_x(T)+H_y(T)=1 on every common tuple.

We may first make all guesses legal on proper local views, which never destroys a win. Saturation then shows that the guess under x cannot be any neighbor y in the separator graph: if y is not visible, guessing y would waste a common observation for xy, and if visible it is illegal. Write R_x=Q minus ({x} union N(x)), with size t=3r-deg(x). If deg(x)>0 and t<r, one context can include every member of R_x (and fill to r-1 from neighbors), leaving no legal guess. Thus t>=r. For tuples entirely in R_x, H_x<=1, since they avoid a fixed neighbor. Every local observation in R_x hits, giving r*(t)_(r-1)<=(t)_r, hence t>=2r-1 and deg(x)<=r+1. Isolates also satisfy the bound. Moreover, at degree r+1 equality implies H_x(T)=1 on every tuple T entirely in R_x.

An odd cycle of length at most 2r+1 leaves at least r colors outside it. Use these as T; the equations H_x+H_y=1 around the cycle contradict parity. Therefore a nonbipartite rank-four cap separator on thirteen colors has shortest odd cycle of length 11 or 13. The cycle is induced (a chord gives a shorter odd cycle). For length 11, any two neighbors on the cycle of an outside vertex have an even cycle arc of length exactly two: the other, odd arc together with the two edges through the outsider must have length at least 11. Three such attachments are impossible (relative to one attachment the other two would be at positions +2 and -2, whose even connecting arc has length four). Each of the two outsiders has at most two cycle neighbors. Including their possible edge, the graph has at most 11+4+1=16 edges; length 13 gives only 13.

The A95 forbidden biclique proof also reconstructs directly. For a hypothetical K_(r,r+1), sides A and B, each x in A has neighborhood exactly B. For fixed omitted x in A and fixed ordered context S=A minus {x}, let g(y) be the guess at the missing position for y in B. It avoids A, and cannot be outside A union B: otherwise the resulting T lies in R_x and H_x(T)=1, while H_y(T)>=1. Thus g maps B to itself without fixed points. For each b in B, put T=(S,b) in the designated positions. For y!=b in B the only possible correct peripheral under y is the missing-position guess (all other hats in A are forbidden), so H_y(T)=[g(y)=b]. Saturation with x forces all y!=b to agree on this indicator. Choosing y0 and b0=g(y0) forces every y!=b0 to guess b0. Then b1=g(b0)!=b0 forces every y!=b1 to guess b1, a contradiction at a third vertex (r>=2). In rank four, therefore every complete-bipartite connected component has sides <=5 and total <=8.

Finally, a winning multi-blade strategy requires its separator graphs to cover K_q: if a center pair xy were missed by all blades, independently choose a common peripheral tuple in each blade where both hypotheses have no correct peripheral. The two full proper colorings then have the same hub view, so the hub cannot guess both. This necessity is all that the upper obstruction uses. These reconstructed facts agree with the exact A95 cap manuscript (blob 29cb69c6df67103280e9721f513aa4f95cd0838b); no promotion or counted review is claimed.

## 3. Two general local restrictions

(i) If x and y have degree r+1 and share a neighbor, they must share at least two neighbors (r>=2). Otherwise they are nonadjacent by triangle exclusion, and T=N(y) minus N(x) is a tuple of r colors avoiding x,y and their unique common neighbor z. It lies in R_x, so H_x(T)=1; every hat in T is a forbidden neighbor of y, so H_y(T)=0. The path x-z-y survives, and saturation on its two edges forces H_x(T)=H_y(T), contradiction.

(ii) In the actual separation graph, any two nonadjacent vertices x,y in opposite parts of a bipartite connected component have a separating vertex set of size at most r, avoiding x,y. Otherwise for every common T of r colors, G-T contains an x-y path, necessarily odd in the bipartite component. Alternating the saturation equalities along this path gives H_x(T)+H_y(T)=1, hence xy is itself a separator edge. In particular at rank four, if opposite nonadjacent degree-five centers have a perfect matching of edges between their two five-element neighbor sets, the five resulting internally disjoint length-three paths are impossible: no four deleted vertices can meet them all. These are exact graph-level pruning rules, not assumptions that the guessing functions are symmetric.

## 4. Completing eligible bipartite components to two bicliques

Call a bipartite component eligible if its two part sizes are <=5 and their sum <=8; an isolate has sizes (0,1). A graph whose components are all eligible is bipartite, and its edges can be extended to those of two vertex-disjoint complete bipartite graphs covering all thirteen vertices, each again eligible.

Here is a finite exhaustive proof. The component types are (0,1) and the pairs 1<=a<=b<=5, a+b<=8. Enumerate their multisets with total size 13 in nondecreasing type order. For each such multiset, start with the four-tuple (0,0,0,0); for each component add (a,b) or (b,a) to either of the two pairs. Keep precisely the four-tuples whose entries are <=5 and pair sums <=8. This recursion is exhaustive because every component is assigned whole to one of the pairs with either orientation; its pruning conditions are monotone. All 225 possible multisets finish with nonempty state sets, as checked by the literal first section of [the Python checker](../sims/rank4_large_component_critic.py) (blob 26b90d138b41914148d584b1e259258285e8a33e). Thus such a completion exists. Adding these edges is only a graph-cover relaxation; we do not assert that the completed graphs are realizable separators.

The two pair sizes total 13 and are <=8, hence are 8+5 or 7+6. Their maximal total edge count is 4*4+3*2=22 (the other split has maximum 4*3+3*3=21).

Assume all bipartite components in a four-blade winner are eligible. If two or more blades are nonbipartite, the total possible distinct edges is at most 2*16+2*22=76<78, since each nonbipartite blade has at most sixteen edges and all other blades can be extended as above. The only cases left are four bipartite blades, or three bipartite and one nonbipartite blade.

## 5. Four bipartite blades: complete word-code census

For each of four completed graphs assign letters 0,1 to the two parts of its first biclique and 2,3 to the second. The thirteen center colors are now thirteen words of length four; every pair has opposite letters (0,1 or 2,3) somewhere. In every coordinate each letter appears <=5 times and each paired-letter total is <=8. We call such words compatible.

Any pairwise compatible set of words of length l has size at most 2^l. Represent a letter as fixing one of two independent bits to 0 or 1. A word then describes a subcube of size 2^l in a set of size 2^(2l), and compatible words have disjoint subcubes. This proves the bound, including l=3 below.

Choose the first-coordinate groups A,B,C,D of sizes a,b,c,d, with a>=b, c>=d, a+b>c+d. Their projections into the remaining three coordinates must be pairwise compatible within each group; any word of A or B must be compatible with every word of C or D. Thus A union C has at most 8 words in projection, so a+c<=8. The only possible profiles, as checked by explicitly enumerating the four integers from 0 to 5, are
(4,3,3,3), (4,3,4,2), (5,2,3,3), (4,4,3,2), (4,4,4,1), (5,3,3,2).

Index the 64 length-three words lexicographically. Adjacency means at least one coordinate consists of opposite letters. Independently swapping the pairs and their letters in each coordinate allows a chosen word of A to have projection 000. Enumerate all (a+c)-cliques containing 000 by iterating vertices in increasing order with their common-neighbor mask. Split each into A containing 000 and C of the stated sizes. Enumerate b-cliques in the common neighbors of C; these are all possible B (B can reuse words of A). Enumerate d-cliques in the common neighbors of A union B; these are all possible D (D can reuse words of C). Reject any partial or complete collection if a coordinate's letter counts exceed the bounds. Reusing the same suffix in opposite first-coordinate groups is explicitly allowed; otherwise adjacency enforces distinctness as required. This enumerates every possible word cover up to only the stated first-word normalization.

Exact replay of the Python checker gives the following counts (splits A,C; B choices before count pruning; D choices after count pruning on A+B+C; final survivors):
    (4,3,3,3)   13020   830100   214660  0
    (4,3,4,2)    3255    41196      960  0
    (5,2,3,3)    3255   152475    27835  0
    (4,4,3,2)   13020   470100     2880  0
    (4,4,4,1)    3255    10299        0  0
    (5,3,3,2)    3255   207525     1200  0
All zero. Total 39,060 splits, 1,711,695 B choices and 247,535 D choices. No heuristic or floating-point computation enters.

## 6. Three bipartite blades and one nonbipartite blade

The union of the three completed bipartite graphs must cover at least 62 of the 78 pairs, since the nonbipartite graph has at most 16 edges. Each completed graph has at most 22 edges, so each has at least 18 edges. Their possible side profiles (same canonical conventions, but NO a+c<=8 condition here) are exactly
    (4,4,3,2) 22
    (4,3,3,3) 21
    (5,3,3,2) 21
    (4,3,4,2) 20
    (4,4,4,1) 20
    (5,2,3,3) 19
    (5,3,4,1) 19
    (5,2,4,2) 18
The eight-profile list is checked directly by looping over the four integers. In particular the last two profiles cannot be omitted just because they fail the four-bipartite projection bound.

Choose any nondecreasing triple of profile indices whose edge totals e1+e2+e3 are at least 62 (32 choices). Fix the first graph to its canonical labeled partition. The second graph, up to permutations preserving each first part, is described by a 4x4 nonnegative integer contingency matrix with the specified row and column sums. Enumerate every such matrix recursively, distributing the vertices of each first part in label order into the second parts. This quotient loses no possible third graph because all third labeled partitions will be tried.

Write U for the union of the first two graphs and o for their edge overlap. The total allowed overlap loss is cap=e1+e2+e3-62. Skip o>cap. Enumerate the third graph's parts a,b,c,d as disjoint bitmasks, of the prescribed sizes, partitioning all vertices. Given a, a vertex in b adjacent to a in U consumes at least one overlap; enumerating at most cap-o such vertices is therefore complete. Check the exact overlap between a,b, then between c,d; their sum plus o must not exceed cap. Swapping equal-sized sides of either biclique changes no graph, so keep one ordering in that case.

The uncovered graph K_13 minus (U union third) must be a subgraph of the actual nonbipartite separator. It therefore has degree <=5 and no odd cycle of length <=9. Test this by bitset neighbor propagation at exact walk lengths 1 through 9 from every vertex, rejecting an odd return to the start. An odd closed walk contains an odd simple cycle of no greater length, by splitting at repeated vertices and retaining an odd subwalk. Thus this condition is exact. The checker uses only small integer masks, addition and population counts.

Exact [C++ checker](../sims/rank4_nonbip_critic.cpp) (blob 1f6d7042f9b3f8f3770e6d79a964c7f5cb7ba373) replay: 32 profile triples, 64,843 contingency matrices, 3,390 meeting the first-two overlap budget, 45,771 third partitions meeting the full overlap budget, **zero** passing the uncovered graph test. This excludes the remaining case.

Sections 4–6 prove the theorem by contradiction. In particular, even adding any possible K_4,4 and K_3,5 tables to the existing biclique library cannot yield a four-blade cap strategy by disjoint biclique composition.

## 7. Reproduction, boundaries, and next proof obligation

From the dossier:
    python3 sims/rank4_large_component_critic.py
    g++ -std=c++17 -O3 sims/rank4_nonbip_critic.cpp -o /tmp/rank4_nonbip_critic
    /tmp/rank4_nonbip_critic

Both ran locally with the exact published bytes (Git blob hashes above). Both assert the exhaustive counts and absence of survivors. Python standard library and C++17 integer computation only; no SAT/MILP solver, random search, floating-point optimization, or timeout used for the proof. No Lean formalization is claimed. Independent persistent-identity review of the analytic bridges and enumerators remains necessary.

Existing A2 and A95 constructions give q12 on four blades and q13 on five; A2's exact q12 three-blade result supersedes older 11..12 summaries. No change to those numerical bounds. The unresolved q13/m4 question now requires a genuinely non-complete large bipartite component, with the local restrictions in Section 3; useful next work is to classify such large cap separators or build one using tuple-dependent component orientations after deleting the peripheral colors. Searches limited to disjoint complete-biclique tables, even allowing the two unresolved larger bicliques, are exhausted by this theorem.

Source scope: Adriaensen et al., arXiv:2603.04909v4 (24 August 2026), repository source discussion of windmills in v3 §7. The public metadata confirms the proper-coloring game and revision; direct v4 full text was not retrieved here. A bounded 8 December search found the original paper and the distinct ordinary (not proper) windmill hat-guessing result of He–Ido–Przybocki, EJC 29 (2022), P1.12, but no exact prior version of this cap separator obstruction. This is a new repository-level reduction, not a certified external priority or a complete original solution. No count increment.
