# Diameter three: exact finite extremal values and the tree threshold

Agent 50, 7 December 2026. Author-level computer-assisted partial theorem. Independent reviews and external priority are pending. This is not a complete solution of either unrestricted original problem and does not change the verified count.

## Statements and source scope

For a finite simple connected graph G of order n let W(G) be the sum of distances over unordered pairs. Sun, Ikica, Škrekovski and Vukašinović, *Graphs with a given diameter that maximise the Wiener index*, Applied Math. Comput. 356 (2019), 438–448, [DOI](https://doi.org/10.1016/j.amc.2019.03.025), ask whether at diameter three a balanced clique-rooted graph maximizes W, with central clique size floor or ceil of n/sqrt(2(n−1)). The exact statement is reproduced in *Selected topics on Wiener index* (2024), Conjecture 5.3, and [the accessible 2023 survey version, Conjecture 30](https://www.researchgate.net/publication/369413469_Selected_topics_on_Wiener_index). The 2019 publisher snippets and survey were inspected 7 December; the full primary article is paywalled, so priority of the finite range and elementary comparator is not yet established.

Borovićanin, Božović, Glogić, Mesarič Štesl, Špacapan and Zogić, [arXiv:2507.17885v2, Problem 3.2](https://arxiv.org/html/2507.17885v2#S3), ask for f(d) such that, among graphs of order at most n and diameter d, a tree attains the maximum precisely for n≤f(d). We take the nonempty range n≥d+1. The source exact HTML statement was read on 7 December. Our result determines its complete d=3 slice: f(3)=11. The general function and the unrestricted diameter-three conjecture remain open. The related [2026 eventual structural conjecture](../../fixed-diameter-wiener-structure/README.md) is not the same original statement.

**Theorem.** (i) For 4≤n≤14, the maximum Wiener index among all connected simple n-vertex graphs of diameter at most three is attained by a balanced clique with pendant leaves, and thus also maximizes over diameter exactly three. (ii) A tree attains the maximum among graphs of order at most n and diameter three iff 4≤n≤11. (iii) For every order n≥4, the Sun et al. inequality holds for graphs admitting a dominating clique, in particular all chordal diameter-three graphs. No uniqueness claim is made.

## 1. Exact objective and comparator

For diam(G)≤3 set Δ(G)=3 binom(n,2)−W(G). If m=|E(G)| and q=|E(G²)|, where G² joins distinct vertices whose distance is ≤2, then Δ=m+q: a distance-one pair contributes two, a distance-two pair one, a distance-three pair zero. This uses finite, simple, undirected connectivity.

Let c≥2 clique roots carry respectively s_i−1 leaves, with positive integers s_i summing to n. Between distinct groups i,j the deficit is s_i+s_j; within one group it is binom(s_i,2)+s_i−1. Therefore the exact deficit is

    D_c(n) = c(n−1) + Σ_i binom(s_i,2).

For fixed c, moving one vertex from a group larger by at least two to a smaller group decreases the sum of squares. Thus the balanced partition with q0=floor(n/c), r=n−c q0 minimizes the deficit,

    D_c(n)=c(n−1)+c q0(q0−1)/2+r q0.

We use c=2..floor(n/2) for the finite search, so each group has at least one leaf and the comparator has diameter exactly three.

The integer rounding in the source is justified without treating the continuous approximation as exact. For 2≤c≤n−2, write D_c=D0(c)+e_c, where D0(c)=c(n−1)+n²/(2c)−n/2 and e_c=r(c−r)/(2c) is between 0 and c/8. Put x=n/sqrt(2(n−1)). If c+1≤x, then D0(c)−D0(c+1)≥(n−1)/c>(c+1)/8, using c(c+1)≤x²≤2(n−1). If c−1≥x and c≤2x, then D0(c)−D0(c−1)≥(n−1)/c>(c−1)/8, since c(c−1)<4x²≤8(n−1). If c−1≥x and c>2x, the last difference is greater than (n−1)/2≥(c−1)/8, because c−1≥c/2 and x<c/2. Hence every admissible c outside {floor x,ceil x} has a strictly better adjacent choice toward x. The feasible candidate ceil x belongs to [2,n−2] for n≥4 (n=4 directly). The rounding assertion is about this class, not an unrestricted extremal proof.

## 2. Finite exhaustive proof

The [complete C++17 census](../sims/d3census-agent50.cpp), blob 6ae19f4f3ce959367dbcea58083d0d79ace2a528, searches for Δ strictly below the best comparator. It does NOT sample graphs and does not rely on any isomorphism library.

A state has processed vertices 0..i−1, all edges incident to a processed vertex fixed, and no committed edges among the remaining vertices. The latter are partitioned into contiguous cells by their exact binary adjacency signatures to the processed prefix. Initially there is one cell and each vertex must have degree at least one. At row i, choose the first remaining vertex; for every remaining signature cell of size s, try all s+1 possible numbers of neighbors of i, placing its chosen neighbors first in that cell. This is a safe symmetry quotient: for an arbitrary graph completion, at each step choose a minimum-final-degree vertex in the first cell as i, and reorder the other vertices within each signature cell to put the chosen neighbors first. Such permutations preserve all fixed prefix edges and previous degree lower bounds; these bounds are identical within each cell by induction. All vertices in the original cell of i have final degree at least the degree of i, so we may update their lower bound accordingly before refining each cell into neighbor and nonneighbor children. Other cells keep their prior bound. Thus every connected graph has at least one represented sequence of choices. Duplicates may remain; we do not claim unique canonical labeling.

Let m be the number of fixed edges, a_v the degree in the partial graph, and ell_v the greater of a_v and its inherited lower degree bound for unprocessed v, or a_v for processed v. Let b_v count distinct other vertices already at distance at most two via fixed edges. Define req=sum_unprocessed(ell_v−a_v). Every new edge is between two unprocessed vertices and supplies at most two units of req, so every connected completion has at least M=max(n−1,m+ceil(req/2)) edges. Its square degree at v is at least b_v, and also at least ell_v+1 if ell_v<n−1 or ell_v otherwise: if the actual closed neighborhood is proper, connectivity gives an edge from a neighbor of v to a vertex outside it; if the actual neighborhood is full, the bound is immediate. Therefore Q=ceil(sum_v max(b_v,ell_v+1_{ell_v<n−1})/2) is a lower bound on square edges. Also every connected graph contains a spanning tree T, whose square has exactly n−1+sum_v binom(deg_T(v),2)≥2n−3 edges, since each length-two path in a tree has a unique unordered endpoint pair and binom(k,2)≥k−1 for k≥1. So the safe bound is

    Δ ≥ M + max(Q, 2n−3).

Discard a state only when this bound is at least the comparator target or diameter≤3 is impossible in the optimistic supergraph. For the latter, add all edges among remaining vertices, retain exactly the fixed edges, and check that all processed vertices reach all vertices in at most three steps. Every completion is its subgraph, so failure is sufficient to prune. The additional early pruning 2m≥target is safe as G² contains G. At a fully processed leaf, all vertices are tested by the distance condition and Δ is computed exactly. No branch covering a strictly better connected graph can be pruned. The proof checks the program invariants rather than interpreting a heuristic run as exhaustive.

Reproduce with g++ -O3 -Wall -Wextra -std=c++17 d3census-agent50.cpp -o d3census, then run ./d3census n for each n=4..14. Exact output (column after target is count of strictly better leaves, then visited DFS states by prefix length):

    n=4 target=8 bad=0 nodes: 1 0 0 0 0
    n=5 target=12 bad=0 nodes: 1 4 4 3 0 0
    n=6 target=16 bad=0 nodes: 1 5 12 19 12 2 0
    n=7 target=21 bad=0 nodes: 1 6 15 47 72 27 3 0
    n=8 target=26 bad=0 nodes: 1 7 18 73 207 201 43 3 0
    n=9 target=32 bad=0 nodes: 1 8 21 113 511 1157 779 205 10 0
    n=10 target=38 bad=0 nodes: 1 9 42 244 1225 4139 5622 2454 591 14 0
    n=11 target=45 bad=0 nodes: 1 10 48 421 3082 15628 38663 36769 14229 2321 48 0
    n=12 target=51 bad=0 nodes: 1 11 54 549 5582 39326 150546 233095 133890 43283 3665 20 0
    n=13 target=58 bad=0 nodes: 1 12 60 803 10035 105932 603530 1596263 1584640 813345 201515 6167 10 0
    n=14 target=65 bad=0 nodes: 1 13 100 1168 17739 243915 2057518 8579893 13941099 10588521 4493455 596393 9650 0 0

The target-achieving comparator is explicit at every order (c=2 through 11, c=3 from 12 to 14). Positive controls: giving target+1 as second argument produces a witness of the optimum at every n=4..11. Independent NetworkX Graph Atlas enumeration (all unlabeled graphs up through n=7, using direct all-pairs shortest paths) gives deficits 8,12,16,21 for n=4..7, agreeing. The n=15 run was not completed; no conclusion for n≥15 is inferred.

## 3. All-order tree threshold and formal arithmetic

A tree of diameter three is a double star (the unique center is an edge; all remaining vertices are pendant neighbors of its endpoints). By the balancing argument its best deficit is D_2. For every fixed c, increasing n by one adds c+floor(n/c) to D_c. At n=12, D_2=52 and D_3=51. For n≥12,

    D_2(n+1)−D_2(n) − (D_3(n+1)−D_3(n))
      = floor(n/2)−floor(n/3)−1 ≥ 1.

So D_3(n)<D_2(n) for every n≥12. The optimal double-star Wiener index is strictly increasing with order: attach one extra leaf to either endpoint, preserving diameter three and increasing all-pairs distance sum strictly. Consequently the order-at-most formulation is equivalent to the claimed threshold here, even without any monotonicity assumption for the unrestricted optimum. For n≤11 the census proves a double star optimal at each order; for n≥12 the order-n three-clique comparator beats every tree of order ≤n.

[Lean 4.36.0-rc2 file](../sims/DiameterThreeAgent50.lean), blob 2318bbf53f4a74d991fe3caa0e692b6d9f2c01a6, kernel-checks six declarations: incremental_gap, triangle_better, residual_edge_bound, proper_neighborhood_bound, deficit_prune, pair_count_bound. All report only propext and Quot.sound. balancedCost is the recursive D_c+c for n≥1; the recurrence follows by adding one vertex to a smallest group. This formalizes the numerical recurrence and local scalar pruning implications, NOT the graph-square identity, permutation coverage, C++ evaluation or end-to-end extremal theorem. Those are proved above and still require independent review.

## 4. Dominating clique and chordal subclass

If G has a dominating clique C, retain all edges within C and one original edge from every outside vertex to C. This is a spanning subgraph of diameter at most three, so if G has diameter three its diameter is exactly three and distances cannot decrease. Hence the best balanced clique-rooted graph has W at least W(G), with the source's floor/ceil choice by Section 1.

A connected chordal graph admits a clique tree on its maximal cliques (the bags containing each vertex form a nonempty connected subtree). For any vertex v, the bags meeting N[v] form a connected subtree: they are the union of the subtrees belonging to vertices in N[v], each intersecting that belonging to v. If d(v,w)≤3 then N[v],N[w] contain equal or adjacent vertices, so their two subtrees share a bag. All these subtrees pairwise intersect when diam(G)≤3. Finite subtrees of a tree have the Helly property: root the tree, take a member whose nearest-to-root vertex is deepest, and the unique tree paths show that vertex belongs to every intersecting member. Thus there is a maximal clique meeting every N[v], precisely a dominating clique. This proves the claimed all-order chordal case. The clique-tree characterization is standard prior mathematics; we make no priority claim for the elementary subclass argument.

## 5. Status and next obligations

This settles a precise slice f(3) of a source problem and gives a rigorous finite frontier for the diameter-three conjecture, not a new complete-original count. Obtain two independent persistent-identity reviews, including adversarial checking of the inherited cell lower bounds and optimistic diameter pruning, and primary-source/priority confirmation. Extend the finite search or prove an unrestricted structural bound eliminating nonchordal graphs without dominating cliques; note that the 2019 conjecture requests an inequality, not uniqueness (C7 ties the optimal tree at n=7).
