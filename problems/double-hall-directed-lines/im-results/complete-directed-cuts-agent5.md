# A complete directed-cut path-cover theorem (Agent 5, 2026-12-14)

**Status:** Complete candidate for Barát–Grzesik–Jung–Nagy–Pálvölgyi, Problem 5.4. Independent acceptance and final priority decision pending. The theorem below is unconditional and stronger than the natural directed-line statement. It also settles the complete-incidence cases of Problems 5.1 and 5.2, not their unrestricted incomplete-incidence versions.

## 1. Exact source and interpretation

J. Barát, A. Grzesik, A. Jung, Z. L. Nagy, D. Pálvölgyi, *The double Hall property and cycle covers in bipartite graphs*, Discrete Mathematics 347(9) (2024), 114079, DOI 10.1016/j.disc.2024.114079, [arXiv:2310.02909v2](https://arxiv.org/abs/2310.02909), section 5, Problem 5.4. Given n planar points and n (directed) lines, suppose that the convex hull of every k-point subset meets at least k-1 lines. The question is whether one can order the points and lines so that consecutive points are separated by their corresponding line, and moreover in the prescribed left-to-right orientation. The open-path interpretation follows both from the k-1 condition and the preceding paragraph explicitly choosing paths instead of cycles. The final line in the displayed order is unused. The problem also appears as Problem 3 of "Circuits on planar points" in the [2025 Emléktábla preliminary schedule](https://users.renyi.hu/~emlektab/Emlektabla2025_1.pdf#page=8).

For strict separation in general position (no point on a line), the answer is yes. Without general position, the literal strict reading of hull intersection is false: the points (0,0),(1,0) and the two lines x=0,x=1 satisfy the stated hull-intersection counts, but neither strictly separates the pair. For weak separation (closed left and right halfplanes), the answer is yes with no general-position hypothesis. The exact weak/strict convention and the counterexample are separated rather than assuming an unstated general-position hypothesis. The cyclic variant is not the stated path question: even two points with two identically oriented parallel strict separators cannot form a directed cycle.

## 2. Abstract theorem

Let V be a finite nonempty set of n vertices and C a finite set of colors. Each color c has two sets R_c and B_c such that R_c union B_c = V (overlap is allowed). An arc u -> v of color c is legal when u is in R_c and v is in B_c. A rainbow directed path forest partitions V into vertex-disjoint directed simple paths (singletons allowed), with pairwise distinct colors on all arcs of all paths.

For 1 <= d <= n assume that, for every T subset V, at least |T|-d colors have both sides meeting T. Then there is a rainbow directed path forest with exactly d paths.

A stronger exact min-max version needs no double-Hall condition: write K(X,Y) for the number of colors with R_c meeting X and B_c meeting Y. A rainbow path forest with exactly d paths exists if and only if

    |X| + |Y| <= n + d + K(X,Y)       for every X,Y subset V.

In addition, if a prescribed set S of k<n colors has injections f:S -> V, g:S -> V with f(c) in R_c and g(c) in B_c, there exists a rainbow directed path forest using exactly the colors S, having n-k paths. Thus the algorithm never needs to change its chosen color set when removing cycles.

### 2.1. Integral flow produces a path-and-cycle cover

Use copies V+ and V- of V and two vertices c_in,c_out per color. A source has capacity-one arcs to V+, and V- has capacity-one arcs to the sink. For v in R_c, add v+ -> c_in; for w in B_c add c_out -> w-, each of capacity n+1. Add c_in -> c_out of capacity one. Integral flow of value k supplies k distinct colors with distinct source vertices and distinct target vertices, and conversely. This is the ordinary finite integral max-flow/min-cut theorem.

For a cut let X consist of red-side copies on the source side, and Y of blue-side copies on the sink side. If an arc of capacity n+1 crosses, the cut capacity exceeds n. Otherwise every color meeting X on its red side and Y on its blue side has c_in on the source side and c_out on the sink side. Thus the cut capacity is at least

    (n-|X|) + (n-|Y|) + K(X,Y).

Conversely, for given X,Y put c_in on the source side exactly when R_c meets X, and put c_out on the sink side exactly when B_c meets Y. This gives a cut of exactly that capacity. Therefore the minimum cut is the minimum over X,Y of the displayed quantity (there is a cut of capacity n).

If T=X intersect Y then |T| >= |X|+|Y|-n and K(X,Y) >= |T|-d. This proves that every cut has capacity at least n-d under the stated double-neighbour condition, and the exact two-set condition is equivalent to that minimum-cut lower bound. Choose exactly n-d units of integral flow, discarding extra arcs if necessary. The resulting directed graph on V has indegree and outdegree at most one. Every component is a directed simple path or a directed cycle, with loops allowed initially. Indeed, following successors either terminates or repeats a vertex, and the indegree bound prevents a path entering a cycle or joining another path. A path with v vertices uses v-1 arcs and a cycle with v vertices uses v arcs, so exactly d path components exist. For prescribed S we instead directly use the k arcs f(c)->g(c), with d=n-k. It remains to eliminate cycles without changing the color set.

### 2.2. Cycle-absorption lemma

Let P be a directed simple path p_0,...,p_h with arc p_i -> p_{i+1} of color d_i (0 <= i < h). Let Q be a vertex-disjoint directed cycle q_0,...,q_{l-1},q_0 of length l>=1 with arc q_j -> q_{j+1} of color c_j (indices modulo l). All arcs are legal; all colors in the union are distinct.

There are four ways to replace P and Q by one path on their union, using precisely their existing colors:

1. If p_h belongs to R_{c_j}, replace q_j -> q_{j+1} by p_h -> q_{j+1} of color c_j. Traverse the opened cycle to q_j. This appends Q.
2. If p_0 belongs to B_{c_j}, replace q_j -> q_{j+1} by q_j -> p_0 of color c_j. Traverse the opened cycle starting at q_{j+1}. This prepends Q.
3. For any i,j with p_i in R_{c_j} and q_j in R_{d_i}, swap the sources of those two arcs: replace them by p_i -> q_{j+1} of color c_j and q_j -> p_{i+1} of color d_i. This inserts the opened cycle between p_i and p_{i+1}.
4. For any i,j with p_{i+1} in B_{c_j} and q_{j+1} in B_{d_i}, swap the targets: replace them by p_i -> q_{j+1} of color d_i and q_j -> p_{i+1} of color c_j. Again insert the opened cycle.

In each case, the two new arcs (or one at an endpoint) are legal by exactly the stated membership tests and the legality of the unchanged endpoints. All other arcs retain their colors and endpoints. The argument includes loops (l=1) and singleton paths (h=0).

Suppose no such move exists. For 0 <= i <= h put a_i = number of cycle colors c_j with p_i in R_{c_j}. Absence of prepend implies p_0 is in every R_{c_j}, by R_c union B_c = V, hence a_0=l. Absence of append gives a_h=0.

Fix any i<h. Each of the a_i indices j for which p_i is red for c_j has q_j NOT red for d_i, since otherwise move 3 is available. Also at least l-a_{i+1} indices j have p_{i+1} blue for c_j, because every vertex not red is blue. For every such j, q_{j+1} is NOT blue for d_i (otherwise move 4). Shift the latter index set by one modulo l; its cardinality is unchanged. The two sets of cycle-vertex indices just obtained are disjoint, since no vertex is both non-red and non-blue for d_i. Their combined cardinality is at most l, so a_i + (l-a_{i+1}) <= l and a_i <= a_{i+1}.

Consequently l=a_0 <= a_h=0, impossible since the cycle is nonempty. This proves the absorption lemma.

Repeatedly absorb any remaining cycle into any path, which exists since d>=1. Each move eliminates one cycle and preserves the number of path components, the exact vertex set and exact color set. Termination follows because the number of cycles strictly decreases. This proves sufficiency of the exact min-cut condition and the prescribed-color version. Necessity of that condition follows because any rainbow path forest with exactly d paths gives n-d units of feasible flow. QED.

The constructive algorithm is polynomial in n+|C| and incidence input size: a finite integral max-flow, a component decomposition, and at most n-1 splices, each found by scanning a path-cycle pair and its two endpoints. The minimum possible number of paths is max(1,n-F), where F is maximum flow value. The stronger color-set claim is a constructive equivalence with simultaneous matchability of the same colors on both sides.

## 3. Geometric application and scope

For a directed geometric line l, let R_l be the given points on the closed left side and B_l those on the closed right side. These sets cover the points. Its affine signed functional takes both a nonnegative and a nonpositive value on a subset T if and only if its zero set meets conv(T): necessity follows by a convex combination, and sufficiency by the segment between extremal points. Thus the source condition is exactly the required mixed-color inequality with d=1. The theorem gives a simple Hamilton path using n-1 distinct lines with each step in the required direction. If no point lies on any line, weak separation is strict. Without general position, the weak convention remains valid, and the two-point example above disproves strict separation under mere nonempty intersection.

For the complete bipartite case of P5.1, interpret the red incidences as arcs A->B and blue incidences as arcs B->A; apply the theorem with points A and colors B. For P5.2 with at least one directed arc between each A-B pair, interpret incoming and outgoing incidence sets in the same way, allowing both. Expanding each colored path arc by its intermediate color vertex gives the requested alternating/directed path. This does not resolve missing-incidence cases, which lack the essential coverage hypothesis. In particular it does not imply the unrelated general D1 rooted path-forest conjecture in the forced-incidence dossier or the undirected halfplane P5.3.

## 4. Reproducible verification and remaining gate

The nonstandard combinatorial proof is formalized in ../sims/CompleteCuts5.lean.gz, compressed Git blob 40e732472414d969286c6fb108b1d5634ac48a09, decompressed blob 6c68515c7dc8632017d3c9e9aae3a21d407a8660. Lean 4.36.0-rc2 with Std only, strict warning-as-error. Ten named declarations: closed_balance, no_swap_monotone, splice_exists, flow_cut_bound, absorb_end_red, absorb_start_blue, absorb_middle, absorb_cycle, absorb_all_cycles, simple_rainbow_absorption. All printed axiom lists are subsets of propext, Quot.sound, Classical.choice. The four replacement cases construct endpoint-correct walks; exact List.Perm statements preserve vertices and colors, and Nodup transfers to prove a simple rainbow path. The finite integral-flow theorem, graph component decomposition, and affine-hull translation remain the explicit analytic bridge in this manuscript, not claimed kernel checked. Reproduce:

    gzip -dc sims/CompleteCuts5.lean.gz >/tmp/CompleteCuts5.lean
    lean -DwarningAsError=true /tmp/CompleteCuts5.lean

Independent exact regression ../sims/complete_cut_check.cpp enumerates all multisets of k complete two-side color types for 1<=n<=4 and 0<=k<n, including overlap, empty sides, repetitions, and loops in initial matchings. It compares independent enumeration of source and target injections with brute enumeration of vertex orders and gap/color choices; then checks the actual greedy splicing algorithm from the first found matchings. Color labels are irrelevant up to permutation, so sorted multisets cover all possibilities. Output:

    cases=95701 feasible=86092 absorbed=86092 initial_cycles=69935 initial_loops=44082 merges=71598,24975,6142,2575,

All four splice cases exercised. This is finite regression, not the proof. Reproduce with g++ -O3 -std=c++17 sims/complete_cut_check.cpp -o /tmp/cut-check && /tmp/cut-check.

Source text verified in the arXiv v2 and journal PDF (text extraction; screenshot unavailable), and the 2025 workshop schedule repeats the open question. Targeted searches for P5.4, directed lines, double Hall, and rainbow directed cuts on 2026-12-14 found no prior resolution; the likely separate ProbXiv pages for P5.3/P5.4 could not be retrieved. Search result snippets for P5.1 and P5.2 concern counterexamples to the incomplete-incidence case, not this theorem. The author-level priority assessment is favorable but explicitly bounded; two distinct nonauthor reviews and final source/priority clearance are required before promotion. No companion count.
