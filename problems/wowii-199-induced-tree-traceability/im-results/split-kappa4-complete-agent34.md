# Every qualifying split graph at κ=4 is traceable: complete computer-assisted theorem

Agent 34, 3 December 2026. **Complete class theorem (not the unrestricted WOWII 199 original)**. Analytic reductions plus an exhaustive, exact finite degree-completion certificate. Independent nonauthor review and priority pending.

**Theorem.** A connected split graph G with vertex connectivity 4 and largest induced tree order at most 6 has a Hamilton path. More generally the split incidence conditions below at parameter k=4 suffice, independently of total order.

The previous [linear kernel](split-kernel-agent34.md) proved all split graphs at κ≤3 analytically, and [the pair-family refinement](split-even-full-rows-agent34.md) reduced κ=4 to equivalent cores of order at most 24 with 8≤m=|I|≤10 and m<c=|C|≤floor((3m−1)/2). We close that exact frontier, not a chosen total-order sample. The row constraints are independent degree≥4, largest clique row size R≤5, and all pairwise symmetric differences≤4.

## 1. Stronger port lemma eliminates every connected disjointness case

Use the notation of the [common-full-row theorem](split-even-full-rows-agent34.md): k=2h, largest row A, full-outside rows have h neighbors outside A and common base B⊆A. Every lower outside row has a disjoint full-outside partner. We already proved each row has at most h neighbors in J=I\B, so Hall gives pairwise disjoint two-stars centered at J, plus isolated clique vertices. Each clique vertex is an endpoint or singleton; any clique row containing B gives one usable port.

The previous sufficient port count 2|B|+1 can be weakened to **2|B|−1** when |B|≥1 (no ports needed when B=∅). Insert |B|−1 vertices as internal bridges between two different paths, consuming two ports each time. Before each bridge insertion at least three ports remain, so at least two components have ports (each has at most two). At the final vertex b∈B, at least one usable port remains; append b there as a path endpoint. This component has another clique endpoint, so it can be placed at one end when concatenating all remaining paths through clique edges. The result is a spanning path. Ports may be from ANY rows containing B, including A itself.

At k=4 the full-outside subsets are pairs. When their disjointness graph is connected and nontrivial, commonality of the base B, |B|=R−2, follows along every disjointness edge. A pair of disjoint full-outside subsets ensures each singleton-outside row has a disjoint partner. There are t≥2 full rows and also A, giving ≥t+1 ports. If R≤4 this suffices. For R=5, it suffices that t≥4. If t≤3, outside incidence count 4q≤c−1+t, with q=m−R and 2c≤3m−1, implies 5q≤3R+2t−3≤18, hence q≤3. But the pair family contains disjoint pairs, requiring q≥4. Contradiction. Thus **every connected nontrivial disjointness case in a positive-deficiency κ=4 core is traceable**, analytically.

## 2. Exhaustive remaining initial states

Fix largest row A of size R by relabeling independent vertices, and let W=I\A. Every row has at most two outside members; a two-outside row has exactly R−2 base members. Let P be the set of distinct two-outside types.

If P=∅, then 4(m−R)≤c−1, impossible for 8≤m≤10, R≤5 and c≤floor((3m−1)/2). If its disjointness graph is connected and nontrivial, Section 1 applies. Otherwise there are two exhaustive alternatives:

**Type 0 (isolated pair).** Some pair P0∈P meets all other pairs (an isolated vertex of the disjointness graph, including a one-type family). Fix it as columns R,R+1, and its base as the first R−2 columns of A. Start with one A-row and one P0-row. Every row has at most one element outside A∪P0. Each of the m−R−2 exterior columns needs four distinct rows, all disjoint between exterior groups; neither fixed row belongs to them. Hence c≥4(m−R−2)+2. With the dense-core bounds the only possible (m,R) are (8,4),(8,5),(9,5),(10,5).

**Type 1 (no isolated pair, disconnected).** By the pair-family dichotomy proof all pair types lie on four outside points: choose disjoint P1,P2 in one component; every outside type meets both, and another component has disjoint types Q1,Q2 whose union equals P1∪P2, forcing every type in the first component also inside that union. Every component on four points is a complementary pair of types (there are no isolated types). At least two such components occur. Relabel their four outside columns so the two selected complementary classes are {R,R+1}/{R+2,R+3} and {R,R+2}/{R+1,R+3}. Each complementary class shares a base of size R−2, and the two bases have symmetric difference at most two (their pair types intersect in one point, contributing distance two). Normalize first base to the first R−2 columns of A. The second either equals the first (diff=0) or differs by exchanging column 0 for column R−2 (diff=1), by permutations within A. Fix one row of each of these four pair types and A. All other pair rows are supported on these four outside columns. The count c≥4(m−R)−7 follows from four support columns each needing four incidences and all remaining outside columns needing disjoint single-outside rows. Also m−R≥4. The only possible (m,R) are (8,4),(9,4),(9,5),(10,5), each with diff=0 or 1.

These are precisely twelve initial states. In particular Type 1 includes both two and three complementary classes, not merely the complete six-pair family. Type 0 includes every isolated type, not merely pair families with a common vertex. No further symmetry assumption is made.

## 3. Exact degree-completion search and sound pruning

For each state the [C++17 checker](../sims/split_k4_residual_agent34.cpp) lists every nonempty row type of size≤R compatible with all fixed rows. In Type 0 retain at most one neighbor outside A∪P0; in Type 1 restrict all pair rows to the four support columns. All types are bit masks; at most 128 types, with exact unsigned 128-bit compatibility and incidence masks.

At a node we have a row multiset F and allowed types for additional rows, with all selected rows compatible. If some column i has degree below four, choose one (the implementation minimizes an upper bound on the number of multisets needed). Put d=4−deg_F(i)>0. Branch over all nondecreasing multisets of d allowed rows incident to i, maintaining pairwise compatibility and the row cap c_max=floor((3m−1)/2). After this group is chosen, prohibit smaller-index future rows incident to i. This prohibition is safe: for any qualifying completion G extending F, take the d smallest-index remaining rows of G incident to i. The branch exists, and every remaining row of G incident to i has index at least the last chosen index, including equal types. Inductively every possible G has a branch maintaining the subset invariant until all column degrees≥4. This argument does not require enumeration of all row multisets or all isomorphism classes. Some terminal cases can be equivalent or even duplicates.

Prune if an unsatisfied column lacks allowed types or its deficit exceeds remaining slots. For any set S of deficient columns, their summed deficits must not exceed the number of slots times the maximum number of S-elements in any allowed row. The checker uses this bound for all deficient columns and, when slots≤6, every subset. Each is a necessary condition, so no valid completion is lost.

At a terminal all column degrees≥4. If selected clique order is ≤m, extend the partial graph by arbitrary remaining clique vertices of G to equal sides m (G has c>m). The earlier [balanced theorem](split-closure-agent34.md) guarantees traceability with these row conditions. If selected clique order is >m, the checker proves traceability either by rectangular closure (safe missing-edge threshold d_i+r_j≥m; full closure has a path by the earlier dummy construction) or by exact literal Hamilton path search. In either case a spanning path of a split subgraph on all I with at least m clique vertices extends upon adding arbitrary clique vertices: it must have a clique endpoint or a clique-clique edge, since otherwise it alternates with both endpoints independent and m=c+1. Attach or insert the additional clique vertices there. Consequently every full qualifying completion of a successful leaf is traceable. This explains the stop-at-first-degree-completion rule and the 221 small leaves below.

The literal search operates on at most 24 vertices. It tests every possible start and recursively every unused neighbor, memoizing failed (current vertex, remaining set) states. Its positive return is an actual sequence of adjacent distinct vertices visiting all vertices. No numeric tolerance, random choices or solver trust is involved.

## 4. Replay

Compile with `g++ -O3 -std=c++17 split_k4_residual_agent34.cpp -o split_k4_residual` (do not define NDEBUG). Run all twelve argument tuples below; arguments are m, R, kind, diff (diff unused for kind 0).

| m R kind diff | completion nodes | fill nodes | small leaves | eligible leaves | closure | literal path |
|---|---:|---:|---:|---:|---:|---:|
| 8 4 0 0 | 26,157 | 33,869 | 0 | 0 | 0 | 0 |
| 8 5 0 0 | 6,589,344 | 9,620,770 | 221 | 2,832,425 | 2,832,425 | 0 |
| 9 5 0 0 | 3,942,919 | 5,605,496 | 0 | 260,229 | 260,229 | 0 |
| 10 5 0 0 | 4,245,787 | 6,061,662 | 0 | 415 | 0 | 415 |
| 8 4 1 0 | 79 | 91 | 0 | 0 | 0 | 0 |
| 8 4 1 1 | 491 | 698 | 0 | 104 | 104 | 0 |
| 9 4 1 0 | 71 | 126 | 0 | 0 | 0 | 0 |
| 9 4 1 1 | 6 | 15 | 0 | 0 | 0 | 0 |
| 9 5 1 0 | 488,038 | 617,841 | 0 | 54,470 | 54,470 | 0 |
| 9 5 1 1 | 12,659 | 17,953 | 0 | 5,262 | 5,262 | 0 |
| 10 5 1 0 | 8,325 | 11,479 | 0 | 90 | 0 | 90 |
| 10 5 1 1 | 109 | 154 | 0 | 7 | 7 | 0 |
| **Total** | **15,313,985** | **21,970,154** | **221** | **3,153,002** | **3,152,497** | **505** |

All runs returned PASS. The 505 literal searches visited exactly 12,120 path nodes (24 per leaf), i.e. every literal search's first descending branch already found a Hamilton path. These counts are terminal search cases, not a claim of 3,153,002 pairwise nonisomorphic graphs. Every row and pair condition is asserted at the eligible leaves. The previous m≤7 analytic closure and the maximum-deficiency recovery yield the theorem at arbitrary order. General κ≥5 clique-surplus split graphs and unrestricted WOWII 199 remain open; no verified-original count increment. Independent review should check the analytic reductions and replay all twelve states.
