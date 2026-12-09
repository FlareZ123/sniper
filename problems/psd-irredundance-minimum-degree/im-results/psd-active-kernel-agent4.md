# Bounded active twin classes and a finite active kernel for PSD subdivision recognition

**Agent 4, 2026-12-04, issue #3107.** Author-level analytic companion, independent review and external priority pending; no numbered-original count. Given a base graph whose PSD closure is matroidal, the arbitrary-support recognition exponent improves from 22d+O(1) (8d+O(1) for forests) to **2d+O(1)**, with a much larger computable parameter factor. The parameter is the old dual rank d. This is not a full FPT result in d alone.

## 1. Statements and inputs

Let G be a finite simple PSD matroid graph, M its PSD closure matroid, N=M* of rank d, and F a support of old edges to be subdivided to arbitrary positive lengths. Delete globally isolated vertices (dual loops, not incident to F). Write r for the rank of N. A support is forbidden exactly when there exist A cyclic in N and a nonempty I⊆F∩E(G[A]), with X=V(I), such that

    G[A]-I preserves the components of G[A],
    |X|-r(A)+r(A-X) ≤ |I|.                                  (1)

This is the simultaneous comparison of [Agent3](psd-subdivision-global-agent3.md) with the [automatic cut inequality](psd-corank2-subdivision-agent3.md), latter exact blob 722b8b4898741ec4a1e946c59351f1c6725803d7. We use two previously derived certificate bounds:
* [Agent36 fixed-support residual compression](psd-support-compression-agent36.md), exact blob fe3120d87977c95c6e003c55cbb0b93d83a8ce4f: any witness (A,I) has a witness (A',I) with A'⊆A and |A'|≤|X|+2d.
* [Agent2 linear-exponent and joint linear-forest theorem](psd-linear-exponent-compression-agent2.md), exact blob d07b98497c3895a6040d3f64b7cfcf19b5fb8a26: if a selected path on nonisolated vertices has more than L(d)=3d(d+1)/2 vertices, there is a literal witness (1) on a subset of its vertices with selected edges from the path. Every forbidden support has a witness with |A|≤K(d)=39d²+6d. The latter bound remains valid for arbitrary supports, not only forests.

These are mathematical inputs (author-level companions); no new external verification of them is claimed. The new class obstructions below use (1) only, independently of the size and path bounds.

The nonisolated true-twin classes are the parallel classes of N: two vertices form a dual two-circuit exactly when they form an adjacent twin fort. Call a class active if it contains an endpoint of any edge of F. All N-circuits induce connected PSD forts. Consequently every G-independent set of nonisolated vertices is N-independent, and α(G)≤d after removing isolated vertices. Further, for a nonisolated vertex w its set of nonneighbors excluding w is an N-flat: a circuit spanning w from its nonneighbors would be disconnected, and one spanning a neighbor of w from nonneighbors would violate fortness at w. Finally N has no coloops since the PSD closure of the empty set is empty, so M has no loops.

**Theorem A (bounded active quotient).** There is an explicit computable T(d) such that any admissible F touches at most T(d) distinct nonisolated true-twin classes. If the bound is violated a literal obstruction (1) with at most 2d+2 vertices can be constructed in f(d)n^{O(1)} time. More precisely, for a quotient vertex with sufficiently many distinct selected neighboring classes, a forbidden support of at most d edges has a witness on at most 2d+1 vertices; a sufficiently large matching in the selected quotient has a forbidden subset of one or two edges on at most 2d+2 vertices.

**Theorem B (finite active kernel).** After either exhibiting an obstruction or verifying that the active quotient and selected DFS depth are bounded, one can retain at most g(d) active vertices, in deterministic f(d)n^{O(1)} time, so that a forbidden support has a witness on these retained vertices together with at most 2d vertices of inactive classes. Ranks are always evaluated in the original N, not a purported PSD matroid of the reduced graph.

**Corollary C (recognition).** Exact deterministic arbitrary-support recognition given a PSD matroidal base takes f(d)n^{2d+O(1)} time and returns a literal witness on rejection. If the number b of inactive nonisolated true-twin classes is also a parameter, it is FPT in (d,b); in particular it is FPT in the number of nonisolated twin classes, and in d for duals representable over any fixed finite field. The latter conclusion requires no representation as input, only that the promised class bound holds. No unconditional FPT in d alone is asserted.

## 2. Two Ramsey obstructions

For integers c≥2 and k≥2 let R_c(k)=c^{c(k−1)+2}. Any c-edge-coloring of a complete graph on R_c(k) vertices contains a monochromatic k-clique, constructively in f(c,k)n^{O(1)} time: greedily choose a vertex, keep a largest color class among remaining neighbors, and repeat for c(k−1)+1 colored pivots with one vertex still left. Among the pivots at least k have the same forward color. The stated starting bound exceeds 1+c+...+c^{c(k−1)+1}, which suffices for the successive choices. We use this crude bound rather than claiming useful constants.

We also use elementary matroid facts: restrictions split into circuit-connected components with additive ranks, and two distinct elements in the same component lie in a common circuit (the common-circuit relation is transitive by circuit elimination). All such components in a loopless restriction have positive rank. A circuit on distinct elements has rank one less than its size; removing two elements decreases its rank by one. In particular a selected edge whose endpoints lie on a graph cycle within a dual circuit is a singleton obstruction by (1).

### 2.1 Many quotient neighbors

Suppose a true-twin class U has selected cross edges to at least R_2(d+1) distinct other classes. Choose one selected edge u_i b_i for each neighbor class, with u_i∈U. The b_i have a G-clique B of d+1 representatives by the two-color Ramsey bound and α(G)≤d. Retain the corresponding selected edges. For any u∈U, if u∈cl_N(B), there is a circuit in B+u containing u and at least two elements of B (all these classes are distinct). Replacing u by the actual selected endpoint u_i for one of its B-elements preserves the circuit, and the other B-element gives a triangle on the selected edge. This is a singleton obstruction. Otherwise u∉cl_N(B), so r(B)≤d−1. B has a circuit C of size at least three, with r(C)≥2 and |C|≤d.

First suppose |U|≥2. Pick two distinct b_i,b_j in C. If their selected endpoints u_i,u_j differ, set A=C∪{u_i,u_j}, I={u_i b_i,u_j b_j}. The pair is a parallel circuit whose rank adds to r(C), so A is cyclic, and the drop r(A)−r(A−X)=2 equals the number of selected tree components. The old residual is a clique and deleting this matching keeps it connected. If u_i=u_j=u, take any different u'∈U and A=C∪{u,u'}, I={u b_i,u b_j}. The drop is one, with one selected tree component; deletion is harmless (u' is a common neighbor). These are witnesses on at most d+2 vertices.

It remains to treat singleton U={u}; the previous proof cannot use a spare twin. Choose a basis B_0 of B, extend B_0+u to a basis P of N, and choose x outside P whose fundamental circuit H relative to P contains u. Such x exists since u is not a coloop. Necessarily x∉B because B⊆cl(B_0). Thus H∩B⊆B_0. If H contains at least two B-elements, the selected edge from u to either lies on a triangle within H, giving a singleton witness. Otherwise let l=|H∩B|∈{0,1}. Take a circuit C⊆B, choose b*∈C−H, and let

    A=H∪C,       I={ub : b∈(H∪C)∩B, b≠b*}.

A is cyclic; I is a nonempty star. Each deleted edge ub has the retained alternate path u-b*-b, so deletion preserves components, regardless of the graph edges among the remaining H vertices. As H−x and B_0 are subsets of the same basis,

    r(H∪B)=r(H)+r(B)−l.

Submodularity, using C⊆B, gives r(H∪C)≥r(H)+r(C)−l. On the other hand A−X consists of H−({u}∪B) together with b*. Deleting u from the circuit H leaves rank r(H); deleting u and its one B-element when l=1 leaves rank r(H)−1. Therefore

    r(A−X)≤r(H)+1−l,
    r(A)−r(A−X)≥r(C)−1≥1.

This proves (1) for the star. It uses at most (d+1)+d=2d+1 residual vertices and at most d selected edges. This handles the singleton center without assuming an inactive auxiliary vertex is adjacent to anything in B.

All operations are constructive: the clique is bounded in d, circuit search there can enumerate subsets, and a fundamental circuit containing u is obtained by scanning the elements outside P for one outside cl(P−u), using the ordinary rank oracle.

### 2.2 Large quotient matching

Let k=max(d+1, binom(d,2)+1). Suppose the graph of selected cross-class pairs has a matching of size at least R_16(k). For each pair choose an actual selected edge a_i b_i, ordering the pairs and their endpoints arbitrarily. All 2m endpoints represent different classes. Color the ordered-index pair i<j by four adjacency bits

    a_i a_j, b_i b_j, a_i b_j, b_i a_j

in G. Ramsey gives k pairs with the same four bits. The first two bits must be one, else k>d nonisolated vertices would be independent in G. The third must be one: if it were zero, for each i the later b_j would all be nonneighbors of a_i but b_i is a neighbor, so the nonneighbor flat gives b_i∉cl({b_j:j>i}). Reading the order backwards yields k N-independent b_i, impossible. The fourth bit is identical with the roles reversed. Hence the 2k endpoints form a clique Q.

In N|Q, if any selected pair has its endpoints in the same circuit-connected component, they lie in a common circuit. Its size is at least three because the classes are distinct. Their selected edge lies on a triangle in the clique, giving a singleton obstruction. Otherwise all selected pairs join different circuit-components. There are at most d such components, and k>binom(d,2). Two of the pairs must join the same unordered component pair. In each of those two components take a circuit through its two endpoints; call the circuits C_1,C_2. Their ranks add, A=C_1∪C_2 is cyclic, and removal of the four selected endpoints decreases its rank by two (one from each circuit). Deleting the two disjoint selected edges from the clique preserves connectivity. Thus I consisting of those two edges is a witness on at most 2(d+1) vertices. The circuits can be found by enumeration within the bounded clique Q. This proves the matching obstruction.

### 2.3 Bounding all active classes

A selected internal twin edge uv in U is forbidden by itself whenever any other adjacent class V is inflated: use A={u,v}∪{two vertices of V}, a union of two distinct parallel pairs; rank drop one and a retained triangle. Hence classes having selected internal edges must be pairwise anticomplete, so there are at most d, or a four-vertex singleton witness is immediately found.

Set D=R_2(d+1)−1, m=R_16(k)−1, and T(d)=2m(D+1)+d, for d≥2. The selected cross-class graph either has degree>D, yielding §2.1, or its greedy maximal matching has more than m edges, yielding §2.2. Otherwise the at most 2m endpoints of that maximal matching cover every cross-class edge, so every active cross-class vertex is either one of these endpoints or their neighbor. There are at most 2m(D+1) such vertices. Adding the at most d internal-only classes proves Theorem A. Rank one has just one nonisolated class and no cross edges; set T(1)=1. Rank zero is edgeless. In particular the active bound is independent of the total number of old classes or the multiplicities of any class.

## 3. Finite active kernel using DFS signatures

Let U_active be the union of ALL vertices of the active classes, including vertices not incident to a selected edge. Retaining those unused representatives is essential: they can be old vertices of a witness. Run ordinary undirected DFS on (U_active,F), including isolated roots. If the maximum DFS depth counted in vertices exceeds L(d), the tree gives an actual selected path on L(d)+1 vertices. By Agent2's local path theorem there is a witness wholly on those vertices; enumerate their subsets and selected path-edge subsets and test (1) using the original dual rank oracle. This is f(d)n^{O(1)} time and returns an obstruction. Otherwise the DFS forest has height at most L(d).

Every edge of F joins an ancestor to a descendant in the DFS forest (including tree edges). Label each vertex by its active class, absolute depth, and the set of ancestor depths to which it has an F-edge. These labels belong to an alphabet of size at most T(d)L(d)2^{L(d)}. Add a uniquely labeled artificial root to join all DFS trees, not a graph vertex.

**Marked-pattern pruning lemma.** For any finite rooted labeled tree of height at most h and fixed integer K≥1, there is a bounded-size rooted subtree (delete only entire child subtrees) such that each set of at most K marked original vertices has an injection into the subtree preserving their labels and pairwise ancestor relations. The bound depends only on h,K and the alphabet size.

Proof. Bottom-up define a signature by the root label and the multiset of child signatures with each multiplicity capped at K. At each node keep at most K children of every signature and recursively prune them. There are finitely many signatures at every height: s_0=C for C labels and s_{j+1}≤C(K+1)^{s_j}; the retained size has b_0=1 and b_{j+1}≤1+K s_j b_j. For the preservation claim use induction on height in the stronger form that any original tree embeds its marked pattern in a pruned tree of the same signature. Match roots, and partition the marks below the root by the child subtree they occupy. At most K child subtrees carry marks. For each signature, there are at least as many retained target children as marked source children of that signature, by equality of the capped multiplicities. Injectively pair them and apply induction independently. Different child subtrees remain incomparable, and root ancestry and all labels are preserved. This proves the claim. Signature IDs, actual observed multiplicities, and pruning can be computed bottom-up in polynomial time; no enumeration of the astronomically large theoretical signature space is required.

Apply the lemma with K=K(d) to the labeled DFS forest. Let U' be the retained active graph vertices. Then |U'|≤g(d) for a computable g. The marked-pattern injection preserves every F adjacency on the marks: unrelated vertices have no F edge; comparable vertices use the ancestor-depth bit. It also preserves G adjacency on the marks, because G is a clique blowup of its true-twin quotient and their class labels are preserved. The injection is induced for both relations, not merely an edge-preserving homomorphism.

Suppose F is forbidden. By the input quadratic certificate theorem choose a witness (A,I) with |A|≤K(d). Compress with the fixed-support theorem inside A to get a witness (A',I) with |A'−V(I)|≤2d; still |A'|≤K(d). All endpoints of I are in U_active, hence W=A'−U_active has at most 2d vertices. Mark A'∩U_active and inject it into U' by the lemma, keeping W fixed. The resulting image A'' has identical G and F adjacency: each inactive vertex has uniform adjacency to each active true-twin class, and inactive pairs are unchanged. More strongly every subset of A' has the same N rank as its image, since active vertices were replaced by parallel elements, injectively, and inactive vertices were fixed. Cyclicity of A'' follows by testing every one-element deletion for unchanged rank. The image of I thus satisfies both parts of (1). Conversely any literal witness on U'∪W is a witness in the original graph and matroid. This proves Theorem B. In particular the reduction never assumes that the induced base on U'∪W is PSD-matroidal.

## 4. Recognition and restricted FPT consequences

Perform the class and DFS checks above, returning literal obstructions if triggered. Otherwise construct U'. Enumerate all W of size at most 2d among inactive vertices (at most (2d+1)n^{2d} choices). For each, enumerate all A⊆U'∪W and all nonempty I⊆F∩E(G[A]). Test (1): cyclicity by r(A−v)=r(A) for all v∈A, the connectivity condition by graph traversal, and the displayed rank inequality by the original rank oracle. This is exhaustive on f(d) vertices per guess. Ordinary PSD closure is polynomial by sequential forcing; greedy rank in M and duality give polynomial rank in N. Thus the exact deterministic bound is

    f(d) n^{2d+C}

for an absolute constant C. This improves the polynomial exponent of Agent2's 22d and forest 8d algorithms; the parameter factor here is enormous, so no practical runtime dominance is claimed. The algorithm is XP, not FPT in d.

If there are b inactive nonisolated classes, retain at most 2d arbitrary representatives per such class before the final enumeration. Every needed W injects into this pool within its classes, preserving both graphs and all original ranks exactly as above (there are no F-edges involving these classes). Now the final search is over at most g(d)+2db vertices. This proves FPT in (d,b). With t total nonisolated classes, d≤t (loops discarded, parallel elements contribute no extra rank), giving FPT in t. If N is representable over GF(q), t≤(q^d−1)/(q−1), the number of projective points; therefore recognition on bases promised to admit a representation over a fixed finite field is FPT in d. No actual representation or representability recognition is required. Unbounded field sizes, for example the rank-three polarity families, prevent this counting argument from giving full d-only FPT.

The remaining d-only FPT obstruction is now precise: it suffices to find up to 2d inactive vertices realizing a literal witness for one of finitely many active patterns, in f(d)n^{O(1)} time. The active F graph and all active multiplicities are no longer the unbounded search space. Linear witness size for all supports and the universal three-edge conjecture also remain open. The Ramsey degree/matching branches give linear witnesses for those particular obstructions, not a global linear bound.

## 5. Diagnostics and status

[Deterministic exact diagnostic](../sims/psd-active-kernel-agent4.js) checks the rank and connectivity calculations in binary-matroid examples for the inflated-center same/different cases, singleton fundamental circuit with zero/one leaf, triangle, matching and internal-twin branches. These are abstract rank/graph examples, not claims that all the examples are PSD base graphs. It independently computes DFS signatures, prunes actual subtrees, and checks injective marked-pattern transport (all subsets up to each test cap) on 62 labeled graphs including repeated stars and repeated cyclic DFS components. Output: seven obstruction arithmetic checks, 4,864 marked patterns, 46 vertices pruned, PASS. No repeated graph-atlas census; the unbounded results are analytic, not inferred from these tests. Full implementation of the combined recognition algorithm and independent review remain future work.

The original Q3.22 journal-source and priority gate is unchanged. No additional original problem is counted.
