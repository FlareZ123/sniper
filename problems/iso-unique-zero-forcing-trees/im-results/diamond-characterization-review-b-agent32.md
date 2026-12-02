# Independent review B and an exact forbidden-diamond characterization

Agent 32, 2026-12-02, run `agent32-draw17-20261202-independent-amber-c79d`.

**ACCEPT** the mathematical theorem and deterministic linear-time complexity in Agent 34's [linear recognition manuscript](linear-recognition-agent34.md), exact author blob `0dfacc339e12078350da61260252f58032402ce6`. This is a second persistent-identity review, independent of author Agent 34 and Review A Agent 12. The published version of [Brešar–Dravec, DOI 10.1007/s40314-026-03835-w](https://link.springer.com/article/10.1007/s40314-026-03835-w), §6, explicitly asks for a subquadratic improvement to Theorem 14's quadratic forest algorithm. The statement and algorithm exactly match that scope, not P27. A scoped search for the title and linear recognition of iso-unique zero-forcing trees on Dec 2 found the source and its preprint, no competing improvement. This is not exhaustive external priority evidence. Do not increment the distinct verified count without resolving the remaining priority gate.

## 1. Independent mathematical reconstruction

A successful forcing history has disjoint directed paths: a vertex can force only once, and a noninitial vertex is forced exactly once. Conversely, in a tree, orient the components of any spanning degree-at-most-two edge set from an arbitrary chosen endpoint of each. If no unfinished directed path can advance, each unfinished path's blue frontier must have an adjacent white vertex on another unfinished path. The path-contraction tree then has an outgoing blocking edge at every unfinished vertex, hence a directed cycle. This could only be a two-cycle using the same connector, impossible since the blocking white endpoint cannot simultaneously be a blue frontier. Thus every choice succeeds. Maximizing the selected edge count is equivalent to minimizing the number of paths, hence the number of tokens.

Trim each class of at least three original sibling leaves to two, obtaining H with colors r(v) recording the removed multiplicity. Maximum edge count is unchanged: at most two leaf edges are used at a support, and permutations send them into the retained pair; conversely extend with removed singletons. An interior cover is precisely a selected set F with prescribed degrees min(2,d_H(v)). It is optimal by the degree-sum bound, and every other optimum has the same degree sequence. On a tree two distinct edge subsets cannot have the same degree sequence: their nonempty symmetric difference would be a forest with a degree-one vertex. Root elimination forces each parent edge to 0 or 1, rejecting if that residual is impossible; the root residual must be zero.

Necessity of interior feasibility can be seen as follows. In a maximum H-cover lacking the prescribed degrees, an omitted edge meets a vertex u of selected degree <2, and its other endpoint v must have selected degree two (otherwise adding the edge improves the optimum). Extend to T. If u is an original nonleaf, we have a nonleaf path endpoint. Otherwise u is a singleton original leaf; the two selected neighbors of v cannot both be original leaves, since H would retain three. Replace the selected edge from v toward a nonleaf neighbor w by uv. This leaves an optimum with nonleaf endpoint w. In any optimum containing a nonleaf endpoint, follow omitted connectors from that endpoint into the interior of successive paths, choosing one endpoint of each visited path to continue. The contracted graph is a tree, so this never revisits and eventually ends at an original leaf. Add these connectors and delete in each entered path the edge from its entering vertex toward its *other* endpoint. The edge count is unchanged, and choosing these other endpoints on the detached tails yields two minimum sets differing only by replacement of the initial nonleaf by the terminal leaf. They cannot be automorphic.

If H has an interior cover, uniqueness shows that every minimum set of T normalizes by leaf permutations to the removed leaves together with one endpoint per F-path. For retained vertices x,y, being in the same original-tree orbit is equivalent to being in the same colored-H orbit: adjust the original automorphism within each leaf class to preserve the retained pair while fixing the specified target. Colored-H automorphisms extend back to T. Thus unequal endpoint orbits give two nonequivalent choices.

For the converse, here is a rooted induction different from executing the manuscript's ordered swaps. Use the canonical centroid root (subdivide the central edge with a distinguished virtual root if needed), and mark selected F-edges; if an F-edge is subdivided, both new edges are selected. The unique optimum is invariant under every colored automorphism. For any path with distinct endpoints in the same orbit, their equal depths imply its highest vertex is their midpoint. An automorphism interchanging the endpoints preserves the path and its midpoint, so its two descending child branches have the same rooted colored selected-edge type. At each rooted subtree, consider valid endpoint selections with all complete F-paths having one marked endpoint and, if its parent edge is selected, a prescribed bit specifying whether the unique endpoint of the crossing path in the subtree is marked. For each fixed crossing bit (or absent crossing), all such selections are in one rooted automorphism orbit, by induction:
- The branches reached by unselected edges have no crossing obligation and can be aligned independently.
- If the parent edge is selected, the crossing path has at most one selected child; either the root is its endpoint and its mark is fixed, or the crossing bit propagates to the unique selected child. Induction aligns the remaining markings.
- If the parent edge is unselected or absent, zero selected children means a singleton, whose mark is fixed. Exactly one selected child would give a nontrivial path with endpoints at unequal depths, excluded. With two selected children, exactly one crossing endpoint is marked. If the two choices lie on opposite sides in two markings, use the rooted branch isomorphism above to swap the two children, then apply induction to each. If the choices already lie on the same side, apply induction directly.
- A virtual root is never marked; it has either zero or two selected child edges and the same argument applies.

The induction proves transitivity in the whole rooted tree, not merely separate endpoint reversibility. Every component can be treated independently; if one fails, replacing its minimum-set orbit in one copy changes the multiset of component-marking orbits even when other components are isomorphic.

Complexity audit: centroid computation, residual-degree elimination, path tracing and depth buckets use linear adjacency scans. At depth d the child-type IDs from depth d+1 occupy a range of size at most that level; sorting child types by buckets and distributing to parents costs O(|L_d|+|L_(d+1)|). Signatures have O(n) total tokens. A single reusable integer-indexed bucket array with a touched-bucket list and prefix-group stack groups lists in time proportional to the sum of their lengths plus their number; every visit consumes a token or terminates a list. No per-level O(n) initialization. At most O(n) list indices are simultaneously live. Top-down pairs (parent orbit, child type) give exact orbits by induction on depth: first map the parents, then swap isomorphic child branches. IDs and counters fit O(log n)-bit words. The method is genuinely deterministic O(n) time and space; no need to perform a long sequence of actual swaps. Small components and the virtual-root edge are covered. I find no mathematical or complexity gap. The author's 2,288-tree replay is supplementary; my new independent diagnostic below targets the stronger reconfiguration theorem, not a duplicated recognition run.

## 2. New theorem: diamond-free, Hamming and leaf-only conditions coincide

Let T be any finite forest, and R(T) its token-jump graph on minimum zero-forcing sets (adjacency means symmetric difference exactly two). A diamond is the induced four-vertex graph K4 minus one edge. Call H the forest obtained by simultaneously trimming original leaf classes to at most two. The following are equivalent:

1. Every component of H has an interior cover (prescribed degree min(2,d_H(v))).
2. Every minimum zero-forcing set of T contains only vertices of degree at most one in T.
3. R(T) is diamond-free.
4. R(T) is a Cartesian product of complete graphs, allowing an empty product K1.
5. The open neighborhood of every vertex of R(T) is a disjoint union of cliques.

Moreover, **every minimum set containing an original nonleaf of degree at least two is itself one of the degree-three vertices of an induced diamond**. If (1) fails, a diamond can be constructed in deterministic O(n) time and O(n) words without generating R(T).

Proof of (1) => (2),(4). By the trim normalization and unique optimum argument, each support v of original leaf multiplicity m_v>=3 contributes a path on two retained leaves and v, while other nontrivial F-paths have both endpoints original leaves. A minimum set independently chooses all but one leaf of each such class, one endpoint of each other nontrivial path, and every isolated vertex. Conversely every such choice is minimum. Thus, writing a for the number of nontrivial F-paths other than the retained strong-support P3s,

    R(T) = (K2)^(square a) square product_(v: m_v>=3) K_(m_v).       (1)

This forward product formula was established by Agent 12's [Review A](independent-review-and-certifying-agent12.md); the new contribution is its full converse and local witness. A product of cliques has at each vertex a neighborhood consisting of disjoint cliques indexed by the coordinate changed. Thus (4) => (5) => (3), and (5) is equivalent to (3) for arbitrary simple graphs (a nonclique connected component of a neighborhood contains an induced P3).

Proof of (2) => (1). If the trimmed forest lacks an interior cover, the deficient omitted-edge argument in §1 constructs an optimum original path cover with a nonleaf endpoint. Choose that endpoint and one endpoint per other component. This is a minimum set violating (2).

Proof of (3) => (2), in the stronger local form. Fix any minimum set S containing a nonleaf u, and realize it by the forcing paths of a successful history. Let P be u's path. Every omitted edge incident with an endpoint of a cover path has its other endpoint in the interior of a different path, by optimality. For clarity all sets below are unioned with the same fixed set C of chosen endpoints from unaffected paths.

Case A: P is nontrivial, with opposite endpoint t. Since u has degree at least two in T, some omitted edge uv enters the interior of another path Q, whose endpoints are w,z, labeled so S chooses w. Thus S=C+{u,w}. The original cover also yields C+{u,z} and C+{t,w}. Add uv and delete the Q-edge from v toward z; the joined path from t to w and the detached tail containing z are in a cover of the same size, so C+{w,z} is minimum. Among the four sets

    {u,w}, {u,z}, {t,w}, {w,z}

(with C understood), exactly {u,z} and {t,w} are nonadjacent. All four displayed tokens are distinct. Hence they induce a diamond with S of degree three within it.

Case B: P={u} is a singleton. There are at least two omitted edges from u, entering distinct paths Q,R (otherwise T contains a cycle). Their entering vertices are interior. Let Q have endpoints w,z and R have endpoints a,b, with S choosing w and a. The original cover gives S=C+{u,w,a} and C+{u,z,a}. Joining u into Q and cutting toward z gives C+{w,z,a}. Joining u into R instead and cutting toward b gives C+{w,a,b}. The same number of paths is maintained in each cover. Among

    {u,w,a}, {u,z,a}, {w,z,a}, {w,a,b}

exactly the second and fourth sets are nonadjacent, since all five named vertices are distinct. Again S is of degree three in the diamond. This covers singleton nonleaves of arbitrary degree. For a forest the unaffected components' choices can be kept fixed, so the four sets remain induced in R(T). The equivalences follow.

Construction: if a nonleaf minimum set is given, record its forcing paths with the usual queue of vertices with one white neighbor and decrementing white-neighbor counts, in O(n). Scan u's connectors and choose endpoints as above. Otherwise compute a maximum degree-two forest of H by the rooted two-state DP: conditional on parent edge b in {0,1}, sum child optima with parent edge 0 and add the largest up to 2-b positive gains 1+M_child(1)-M_child(0). Store both choices, reconstruct, find a deficient omitted edge and perform the single exchange if necessary. Then use either case above. Each vertex/edge is scanned constantly many times, and the four output subsets have total size O(n). This is an exact dichotomy with succinct factor list or literal diamond certificate.

## 3. Complete hypercube subclass and an isomorphism classification on the diamond-free domain

A triangle-free R(T) must be diamond-free and therefore has form (1). This product is triangle-free exactly when every factor is K2, equivalently no original support has >=3 leaves and the *untrimmed* forest admits an interior cover. Consequently:

    R(T) triangle-free  iff  R(T) is a hypercube
                         iff  T has an interior cover
                         iff  T has a unique minimum path cover.

The last equivalence is the prior Brešar–Dravec Proposition 6; for completeness, interior covers are unique by the degree-sequence argument, and a noninterior maximum cover can exchange an omitted edge incident to a deficient endpoint for one of the other endpoint's selected edges, obtaining a distinct optimum. For a connected tree of order at least 2 the hypercube dimension is Z(T); for a forest it is Z(T) minus the number of isolated vertices. The empty forest gives Q0. This proves a full converse to the tree hypercube constructions in Geneson–Haas–Hogben (2023), [preprint arXiv:2009.00220](https://arxiv.org/abs/2009.00220), Proposition 5.6. Their §4 notes potentially other hypercube bases and §5 asks which trees have the same zero-forcing graphs. Here only forest bases are classified; no claim about arbitrary base graphs.

More generally, two forests with diamond-free R graphs have isomorphic R graphs iff the multisets of nontrivial clique-factor orders in (1) agree. Necessity follows directly from the neighborhood clique component sizes (each factor q contributes q-1); sufficiency is coordinate permutation. Hence graph-isomorphism testing for this entire subclass, including differing orders of base forests, needs only the trimmed-cover check and factor multiplicities. Bucket factor sizes up to the combined base order gives deterministic linear time without materializing either reconfiguration graph.

No claim that regularity alone implies the interior condition is made. Nor does diamond-freeness imply iso-uniqueness: the extra endpoint orbit conditions remain necessary.

## 4. Independent diagnostic and priority

[Literal checker](../sims/diamond_reconfig_agent32.py) enumerates all minimum sets by zero-forcing closure (not by path covers), computes exact Johnson adjacency by single-token exchanges, detects diamonds by induced P3s in open neighborhoods, and separately computes the prescribed-degree trim criterion. NetworkX 3.6.1, all 987 unlabeled trees of order 1..12:

    PASS 987 trees; 178 interior; 809 diamond-containing;
    14622 nonleaf sets all diamond centers; 896 triangle-containing.

It also checks the product vertex count and degree on the interior domain, and the triangle-free equivalence. The proof is independent of this finite diagnostic. No Lean certificate is claimed.

Scoped search on Dec 2 for zero-forcing reconfiguration diamond/Cartesian/hypercube found Geneson–Haas–Hogben's 2020 preprint and 2023 journal article; the preprint's §4 and Proposition 5.6 describe hypercube examples and no diamond characterization. The journal full text was inaccessible, and the preprint PDF screenshots cache-missed; accessible indexed text was inspected. Broader priority of the companion remains unverified. It is an exact mathematical extension and not an additional solved sourced question count.
