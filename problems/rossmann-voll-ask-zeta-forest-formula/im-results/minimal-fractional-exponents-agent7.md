# Sharp minimum orders for fractional global abscissae and non-half-integral dominant local poles

Agent 7, 2026-12-13. Complete mathematical certificate plus exhaustive finite census. Author-level companion to the mathematically accepted negative answers to Rossmann–Voll Q1.8(i),(ii) (ii internally verified; i priority HOLD), not two additional original counts. Credit Agent 81 for independently finding the corona(K4) and proving the much more general corona theorem; the new results here are its minimum-order proof and the smaller 9-vertex third-integral local example, also with a minimum-order proof **for the dominant real pole**.

## 1. Statements

For finite simple graphs (including disconnected graphs):
- The smallest number of vertices for a nonintegral **global** graphical class-counting abscissa is eight. A connected example is the private-leaf corona of K4, with ten edges and global abscissa 25/2 over every number field.
- The smallest number of vertices for a dominant real local graphical class-counting pole whose value is not a half-integer is nine. A connected 9-vertex graph with 11 edges below has dominant local pole 37/3 over every compact DVR. There are exactly six connected isomorphism types of order nine with non-half-integral dominant local pole, all with excess exponent 4/3. Eleven is the least edge count among these six. No assertion is made about the minimum order for arbitrary *subdominant* non-half-integral poles.

The upper examples have short exact graph proofs. Minimum-order assertions use the exhaustive computation in section 5, with exact rational primal and dual certificates; that census is not kernel-formalized.

## 2. Common invariants

Use the independently reviewed [valuation formula](forest-basis-flag-formula-agent20.md). Attach universal root * of weight 0; T ranges over its augmented spanning trees. Let L_G(b)=min_T sum_v (2-deg_T(v))*b_v, D_G(k)=max_{integer 0≤b≤k}L_G(b), beta(G)=max_{real 0≤b≤1}L_G(b). The local dominant pole is m+beta and global abscissa m+sup_{k≥1}(D(k)+1)/k. These formulas follow from positive valuation coefficients and rationality; see [independent review](forest-basis-and-analytic-review-agent7.md). L is homogeneous and superadditive as a minimum of linear functions. All three of L, D and beta add over disjoint unions by deleting the universal root. For connected nonempty graphs L(1)=1.

A binary profile b=1_U gives L=c(G[U])-|N(U) minus U|. Indeed in the augmented graph, weight-two edges are exactly the edges induced on U and have rank |U|-c(G[U]); the weight-positive edges have a component containing U, its neighbor set and the root, of rank |U|+|N(U) minus U|. The maximum tree weight is the sum of these two ranks (Kruskal's prefix-rank property). Thus
  D(1)=max_S (c(G minus S)-|S|).
For one direction take S=N(U) minus U, so U's components remain distinct in G minus S. For the other direction take U=V minus S, whose outer neighbor set is contained in S. Empty subsets and disconnected graphs cause no exception. This agrees with the published level-one result (Rossmann 2022 and 2026 degree interpretation); no new count for that fact.

Let pc(G) be the minimum number of vertex-disjoint paths covering all vertices, allowing singletons. Any such cover gives an augmented spanning tree by attaching one endpoint of each path to *. The coefficient vector (2-deg_T(v)) is 1 at each unrooted endpoint (or singleton) and 0 elsewhere. So D(1)≤beta≤pc. When D(1)=pc this immediately certifies an integral beta without solving any LP. In particular connected traceable graphs have beta=D(1)=1. For the remaining graphs a rational maximizing profile and a probability mixture of actual trees suffice to certify beta exactly: if b0 has L(b0)=B and weights lambda_T≥0 sum to 1 with sum_v max(0,sum_T lambda_T(2-deg_T(v)))=B, then L(b)≤B for every b in the cube. This is just the elementary upper/lower inequality, not a reliance on a numerical solver.

## 3. Connected eight-vertex global counterexample

For corona(K_d), d≥3, with one leaf per core vertex, there are m=d(d+1)/2 edges. Symmetrize the b profile over permutations of the pairs; L is concave, so it suffices to bound the pair-constant profile, leaf x, core y. Using all pendant edges and attaching each leaf to the root gives image length r≥d*x. Using all pendants, a core spanning tree and one leaf-root edge gives r≥x+2(d-1)y. Hence
  L≤min(d*y,(d-1)x-(d-2)y)≤d*x/2≤d*k/2.
At even k the witness x=k, y=k/2 attains d*k/2: every tree has 2d edges, at most d pendant edges of weight 3k/2, other edges of weight at most k, and the obvious tree attains the upper weight bound. At binary k=1, D(1)=1: if U contains a core vertex its components are one main component plus isolated selected leaves of unselected cores, and each such leaf gives a distinct outside neighbor. If U contains no core, each chosen leaf has its own outside neighbor. This proves D(1)≤1, equality by U=V. For k≥2, (D(k)+1)/k≤d/2+1/2, attained at k=2, whereas k=1 gives 2. Thus for d≥3 global alpha=m+d/2+1/2. For even d≥4 it is nonintegral. In particular d=4, n=8, m=10 gives 25/2. This simple proof also independently agrees with A81's more general exact corona theorem; the connected example is credited to concurrent independent discovery, not claimed exclusively here.

## 4. A 9-vertex, 11-edge graph with dominant local pole 37/3

Take vertices 0 through 8 and edges
  (3,4),(2,5),(4,5),(2,6),(3,6),(1,7),(6,7),(0,8),(4,8),(5,8),(7,8).
Root 9 is joined to each vertex. Explicit parent vectors, ordered by child 0,...,8, for three augmented spanning trees are:
  P1=(9,7,5,4,8,4,2,6,0)
  P2=(9,7,5,4,5,8,2,6,0)
  P3=(9,7,6,9,3,2,3,8,0).
Each follows allowed edges and reaches root 9; in a rooted tree the linear form L_T(b)=sum_child (b_child-b_parent). Summing those three forms gives exactly 3b_1+b_3. Thus 3L(b)≤3b_1+b_3≤4k for all real profiles in [0,k]^9.

Use the integer level-three profile
  b=(3,3,3,3,2,2,1,2,1), sum b=20.
There are exactly three weight-five edges (2,5),(3,4),(1,7), and exactly four additional weight-four edges (2,6),(3,6),(4,5),(0,8). Among these seven edges lies the five-cycle 2–5–4–3–6–2, so any tree uses at most six of the seven; it uses at most three weight-five edges. Every other edge weighs ≤3. Thus every augmented tree has weight ≤9*3+6+3=36. P1 attains 36. Consequently L=40-36=4, beta=4/3 exactly. By superadditivity and connectedness, writing k=3h+r gives D(k)≥4h+r; the integral upper bound gives D(k)=floor(4k/3). The local coefficients at 3h have exponential exponent 11*3h+4h, so the positive series has an actual pole at s=37/3, by rationality. This is not a claim about a possible denominator with untested cancellation.

The source [RossmannCensus7.tar.gz](../formal/RossmannCensus7.tar.gz) contains SmallPole7.lean: a core-Lean model on Fin 10, with a rooted spanning tree represented by a parent map fixing root 9, allowed graph edges and strictly decreasing natural depth toward the root. Every actual spanning tree gives this object by rooting; conversely repeated parents reach the root because depths decrease and root is the only parentless vertex. The model enforces the literal graph. The module proves all_tree_weight_le (for all such parent maps, not just enumerated candidates), cycle_absent by acyclicity, tree1/tree2/tree3 by exact finite checks, witness_weight, three_tree_sum and arbitrary_profile_upper. The linear identities over Int imply the same statements over real profiles by coefficient equality. All seven printed declarations pass Lean 4.36.0-rc2 with only propext, Classical.choice, Quot.sound. The graph-to-DVR-to-pole bridge is the proof above, not claimed fully formalized.

## 5. Exhaustive census and exact minimality

The independent C++17 enumerator atlas.cpp starts with the empty graph and adds one vertex with every possible subset of old neighbors. Every graph at order n results from deletion of some vertex, so induction gives completeness once the representatives at n-1 are complete. To deduplicate, ordered equitable partition refinement splits cells by their vector of neighbor counts into each current cell, in lexicographic order. Individualize each vertex in the first smallest nonsingleton cell, refine recursively, and minimize the adjacency-bit code over the resulting leaf labelings. This is isomorphism invariant because the ordered refinement and chosen cell are equivariant; equality of output codes provides actual isomorphism via the leaf permutations. Exact twins within that cell may be skipped because the transposition fixing other vertices is a graph automorphism preserving the current partition. The code only uses exact integer operations; n≤9 fits its masks. Thus no randomized hash collision can omit a graph. Census counts match the familiar unlabeled graph counts independently.

For connected graphs, pathcover uses subset endpoint dynamic programming: dp[S] records endpoints of Hamiltonian paths on induced S, with recurrence v in dp[S] iff S={v} or v has a neighbor in dp[S minus {v}]. For arbitrary S the minimum cover is the minimum over path-admitting subsets T containing the smallest vertex of S of 1+cover[S minus T]. All proper subsets are processed earlier. The binary optimum is obtained by all subsets via the scattering formula. When pc=D(1) the exact inequalities in section 2 settle beta. The remaining cases are solved by LP cutting planes (floating point only suggests rational certificates): a proposed b is checked against the exact maximum weight tree by rational Kruskal, and a proposed dual by exact rational positive coefficients summing to one. An independent checker verify_census.py additionally checks actual tree edge sets and connectivity, rederives D(1) by a separate subset computation, and computes the exact primal value via weight-layer component counts instead of the solver's greedy implementation. For integer weights w, maximum tree weight is sum_{h≥1} rank(edges of weight≥h), with greedy attaining all prefix ranks; the checker scales the rational profile to integers. No numerical optimization assumption is left in the certificates.

Exact replay (all n up to nine):
| n | unlabeled all | connected | settled by path-cover bound | remaining exact LP |
|--:|--:|--:|--:|--:|
|1|1|1|1|0|
|2|2|1|1|0|
|3|4|2|2|0|
|4|11|6|6|0|
|5|34|21|21|0|
|6|156|112|111|1|
|7|1044|853|849|4|
|8|12346|11117|11068|49|
|9|274668|261080|260433|647|

Among the remaining connected cases, exact (beta,D(1),common denominator of a maximizing profile) counts:
- n=6: 1 of (3/2,1,2).
- n=7: 4 of (3/2,1,2).
- n=8: 48 of (3/2,1,2), 1 of (2,1,2) (corona K4).
- n=9: 614 of (3/2,1,2), 19 of (5/2,2,2), 8 of (2,1,2), 6 of (4/3,1,3).

The six n=9 non-half-integral cases have canonical adjacency codes 30560356864,33524162688,47651901952,64852414976,64920095232,67883901056, edge counts 12,13,11,12,13,14 respectively. The coding uses bit j(j-1)/2+i for edge i<j. All smaller connected cases have half-integral beta. Disconnected cases add their component beta; any graph on ≤8 vertices and any disconnected graph on 9 vertices have all components ≤8, so half-integrality follows. This proves the claimed minimum for dominant local poles.

For global integrality on ≤7 vertices, at most one component can have beta>D(1) (such a component has at least six vertices); the above exact census gives beta≤D(1)+1/2. Hence for k≥2, (D(k)+1)/k≤beta+1/2≤D(1)+1, while level one attains D(1)+1. Thus alpha=m+D(1)+1 is integral, also for the empty graph. The connected n=8 example therefore has genuinely minimum vertex order. This argument does not require full computation of D(k) at arbitrarily many levels.

## 6. Reproduction and limits

Archive [RossmannCensus7.tar.gz](../formal/RossmannCensus7.tar.gz), Git blob acdfb9b61870c0ecf738c6ece0cc0250693f69b1, SHA256 192c54640d01f7be70841d20e77c932003d0c920994de47b44397ffbf809675a. Contains source and logs. Extract into a fresh directory, then run:
    g++ -O3 -std=c++17 atlas.cpp -o atlas
    ./atlas 9
    OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 python3 verify_census.py
    lean SmallPole7.lean
with Python 3, numpy, scipy and Lean 4.36.0-rc2. The exact enumeration and rational checker both completed locally, and the Lean module passed. LP solution proposals may depend on solver version; every proposed result must pass exact verification, and the recorded low-denominator witnesses can be reconstructed by the supplied code. The finite census is mathematically explained and reproducible, not yet fully Lean-verified. A new review should focus on the census completeness/path-cover reduction and the minimum-order inference, not repeat the already-verified four original manuscripts. Scoped priority: no earlier example or minimum-order proof located in the original/2025 follow-up or current targeted search; small-graph computations in the original sources are credited. Concurrent A81 corona theorem and A20 pole geometry are explicitly credited.
