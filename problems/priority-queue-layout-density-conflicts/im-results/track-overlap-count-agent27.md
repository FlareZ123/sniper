# Height-aware nesting tracks and local multicut for exact grounded-L coloring

Agent 27, 2026-12-06. Research lane: issue #4042. Status: author-level mathematical theorem, reproducible implementation and kernel-checked local geometric lemmas; independent review and external novelty assessment pending. This does not resolve unrestricted fixed-order three-page recognition.

## Model and claims

Use the normalized one-sided grounded-L model of the [earlier cluster-overlap checkpoint](cluster-overlap-count-agent27.md), with distinct endpoints, l_v < r_v, height ranks h_v in {0,...,n-1}, and the edge condition, for l_u < l_v,

    uv in E(G) iff l_v < r_u and h_u <= h_v.

This includes equal heights in the stated normalized model; the distinct-rank PQ reduction in the dossier handles literal endpoint and weight ties. The result is not stated for mixed-direction Ls.

Let O be the projection proper-overlap graph: the edge uv means the endpoints alternate. Define the strict partial order

    u <_B v iff l_u < l_v < r_v < r_u and h_u > h_v.

These are precisely strictly nested nonadjacent pairs with the outer vertex first. For a component C of O let q(C) be the maximum size of a chain in this order. Set q=max_C q(C), or zero for the empty diagram.

**Theorem A.** The exact number of list k-colorings, including arbitrary nonnegative integral vertex-color weights and gap-probe factors on per-color covering minimum heights, can be computed in (n+1)^(k(q+1)+O(1)) arithmetic operations, polynomial in the probe description/evaluation overhead. More precisely, for each color c restrict the poset to vertices whose lists allow c, and use the number q_c(C) of ranks of that restricted poset. The exponent kq may be replaced by max_C sum_c q_c(C). Thus this is a polynomial algorithm for fixed k and bounded local independent nesting depth, and a n^O(log n) algorithm when k is fixed and q=O(log n).

**Theorem B.** Suppose a set X_C is supplied for every original O-component C, with |X_C|<=b, so that each component D of O[C-X_C] has maximum chain size at most q0. Then the exact count is computable in k^b(n+1)^(k(q0+1)+O(1)) operations, with the same weighted and probe generality. For fixed k,q0, this is FPT in the supplied local deletion size b. The bound also holds when only each color-restricted residual poset has depth at most q0.

**Theorem C.** For q0=1, finding an optimal X_C is exactly undirected Vertex Multicut in O[C] with a terminal pair for each bad-nesting pair. In the list-aware version include only bad pairs whose original lists intersect. Hence the supplied-modulator condition in Theorem B can be removed for q0=1: for fixed k exact weighted list coloring is FPT in the maximum over original overlap components of their minimum such multicut size, with a bound f(b)n^O(1)+k^b(n+1)^(2k+O(1)) by the known undirected Vertex Multicut FPT theorem. This use of FPT multicut does not imply a polynomial bound for b=O(log n) without a supplied modulator or a sufficiently small f.

These parameters are local to the overlap components, not global nesting depth or a sum of deletion sizes. They differ from treewidth of G, treewidth of O, interval piercing, anchor cut widths and cluster deletion. In particular Theorem A with q=1 strictly generalizes the previous b=0 cluster case; Theorem B includes the previous supplied cluster modulator as a special case. We do not claim an FPT algorithm for unbounded q, nor an FPT method for finding modulators for q0>1.

## Proof of the last-index invariant

Transitivity of <_B follows directly from strict containment and strict height decrease. Its longest-chain ranks are computed in increasing left-endpoint order by

    rank(v)=1+max{rank(u): u <_B v}, with max(empty)=0.

Equal-rank vertices form antichains, and the maximum rank is q(C). Call a rank class a track. The same calculation works separately for each color-restricted set.

Consider any properly colored prefix in anchor order. Restrict its color c vertices to one track and let w be the last one, if there is any. For every earlier u in this restricted prefix, r_u<r_w: otherwise u strictly contains w (all endpoints distinct), and proper coloring forces h_u>h_w, so u <_B w, a contradiction.

At any later sweep coordinate p, not equal to an endpoint of this component, if an earlier u is active (l_u<p<r_u), then w is active since l_w<p and r_w>r_u. Furthermore l_u<l_w<p<r_u, so proper coloring of u,w forces h_u>h_w. Consequently, among all active vertices of color c in that track, the minimum is exactly h_w if r_w>p, and the active set is empty otherwise. The identical argument applies at the left endpoint of the next uncolored vertex, since endpoints are distinct and all earlier anchors precede it.

This is the crucial sufficient statistic: all earlier assignments in the same color and antichain track may be forgotten except the last assigned index. No assumption that the intervals themselves are globally proper is necessary. A nested adjacent pair is allowed in one track because it cannot occur monochromatically.

## Sweep recurrence, including arbitrary gap factors

For an O-component C of m vertices, first fix a vector A of inherited minimum covering heights, using sentinel n for no vertex of a color. For each c partition the permitted vertices of C into q_c antichain tracks by the ranks just defined. Sweep left anchors and probe coordinates in increasing order.

A state M consists of one last index (or empty) for every pair (color c, track t). At coordinate p define

    B_c(A,M,p)=min(A_c, {h(M[c,t]): M[c,t] not empty and r(M[c,t])>p}).

At anchor l_v, a color c in the list of v is legal iff h_v < B_c(A,M,l_v). This checks every earlier same-color neighbor, including inherited covering intervals, by the last-index invariant and the edge predicate. Update only the entry belonging to c and v's color-specific rank track. Multiply by the vertex-color weight. Merge identical resulting states by addition. At a probe p with prescribed weight function F, multiply each state's weight by F(B(A,M,p)). The invariant ensures that both the current legality and all future transitions and factors depend only on M and A, so induction gives the exact weighted count.

There are at most (m+1)^(sum_c q_c) states. Each event costs polynomial overhead in n,k and the number of slots per state. One need not explicitly sweep right endpoints; the active test is a comparison with p. This gives the claimed sweep bound per fixed A.

## Component forest and inheritance

We reuse the component geometry established in the earlier checkpoint, not a new unproved geometric assumption. For completeness, an interval outside an O-component cannot properly overlap any component member. If it contains a member, containment propagates along O-edges (a crossing neighbor cannot contain the contained interval while being inside the outside interval's disjoint side, nor can it contain the outside interval without contradicting crossing). Thus it contains every member. If it contains no member, none of the component's endpoints can lie strictly inside it: an endpoint inside would imply proper overlap or containment. Hence the interval is wholly in one endpoint gap. Applying this to pairs of components yields disjoint or nested spans, with each nested component's span inside a single endpoint gap of the outer component. For the latter assertion, if no member of the outer component contains any inner member then every outer interval lies in an inner gap, and connectivity puts all outer intervals in the same gap; this contradicts the assumed enclosing spans. Once one outer interval contains an inner member, it contains the whole inner component, and each inner interval, having no outer member inside it, lies in an outer gap; connectivity makes that gap common.

Form the forest of spans, with minimal enclosing component as parent. For two distinct components with disjoint spans no G-edge is possible. If child D lies inside one gap of parent C, every member of C is either covering all of D or disjoint from D. Its color c affects D exactly by imposing a strict upper bound h_v<h_u for all vertices v of D of color c when u covers D. Multiple covering ancestors combine by componentwise minimum. Treat the entire child as a gap probe at the child's leftmost endpoint, with factor equal to its recursively computed weighted count at the supplied minimum vector. External probes are assigned to their deepest enclosing component, or evaluated at sentinel heights if outside every span. Memoize a component table at each inherited vector A. There are at most (n+1)^k vectors; multiplying independent root components and gap factors accounts for every vertex and probe exactly once. This proves Theorem A.

## Local deletion and multicut

In each original component C, enumerate proper list assignments of the at most b vertices X_C, with their weights. A fixed assignment filters the lists on C-X_C by deleting the colors of adjacent assigned vertices. It is compatible with inherited A iff every assigned v satisfies h_v<A_(color(v)). For each original child probe or external probe p assigned to C, compute the vector mu(p) of covering minimum heights of fixed X_C vertices at p. Wrap its factor F as B -> F(min(B,mu(p))). Now run the component-forest algorithm on the residual diagram C-X_C with the filtered lists and wrapped probes. If a probe is outside every residual span, its argument is just inherited A. The wrapped child-count factor carries the correct complete set of ancestors, and every coloring extends exactly one assignment of X_C. Sum the weighted results. Memoize per original component and A, and share each residual forest's tables across calls for that fixed X_C assignment. Choices on different original components are never multiplied down a branch of the forest. This proves Theorem B.

For q0=1, a surviving residual component has depth >1 iff it contains both endpoints of some bad pair. To obtain depth <=1 in all components, for every bad pair either delete an endpoint or disconnect the endpoints in O[C]-X_C. This is precisely vertex multicut with terminal deletion allowed. If the chosen formulation disallows deletion of terminals, add a new leaf at each end of each demand pair and make the two leaves the terminal pair instead. Deleting original vertices is now allowed. If any algorithm permits deletion of new leaves, replace each such deletion by deletion of that leaf's original neighbor. Restoring those leaves creates no new paths between demanded leaves because their neighbor is deleted; cost does not increase. Thus the formulations have the same optimum. Original lists restricted to an intersecting pair of colors require a demand only when some common color exists; residual filtering cannot introduce new allowed colors. The equivalence is exact before filtering and suffices after it.

The prior FPT theorem is Marx and Razgon, *Fixed-parameter tractability of multicut parameterized by the size of the cutset*, SIAM Journal on Computing 43(2), 2014, DOI [10.1137/110855247](https://doi.org/10.1137/110855247), [arXiv:1010.3633](https://arxiv.org/abs/1010.3633). Apply it independently to the original components. The leaf construction is polynomial size, so the sum of FPT running times is bounded by f(b)n^O(1) for the maximum local optimum b. No claim is made to a new multicut algorithm. This proves Theorem C.

## Strict improvement: unbounded cluster-deletion number even when q=1

Choose m blocks each of s intervals. With step D=4s+4 and width W=D+2s+1 set, for i=0,...,m-1, j=0,...,s-1,

    l_(i,j)=iD+2j, r_(i,j)=l_(i,j)+W,
    h_(i,j)=is+s-1-j.

All left endpoints are even, all right endpoints odd, distinct within their respective sets. Right order equals left order, hence q=1. The proper-overlap graph O is a path of m cliques of size s, with complete joins between adjacent blocks and no other interblock edges: even the largest adjacent anchor difference D+2(s-1) is <W, and even the smallest nonadjacent anchor difference 2D-2(s-1) is >W. Inside each block heights decrease, so G has independent blocks; adjacent blocks have complete bipartite joins and all nonadjacent blocks are disjoint. Thus G is bipartite, O is connected, and cluster deletion in O is at least s floor(m/3), since retaining even one vertex in each of any three consecutive blocks preserves an induced P3. Apply this to disjoint triples of blocks.

This family has unbounded overlap treewidth and piercing number as m,s grow, while q=1. Its unrestricted three-color count can also be computed independently by a transfer on nonempty subsets of {0,1,2}: two adjacent blocks use disjoint color sets, and a block of s independent vertices using exactly t colors has t! S(s,t) assignments. The exact counts below agree with this independent computation. The prior cluster-overlap checkpoint also gave q=1 instances with simultaneous unbounded G/O treewidth, piercing, anchor sim-width and vertex connectivity by enclosing disjoint modules in independent universal hubs.

## Reproducible evidence

- [Executable BigInt implementation](../sims/track_overlap_count_agent27.js), blob 982618b8b7cfb33de32bba29a7f1a6cd3ca98d4c: 1,410 independent brute-force count comparisons, including 448 nonempty supplied deletion sets, 424 weighted and 546 probed cases. Maximum tested geometric depth 5 and 15 color-track slots. Three structured path-of-cliques counts (n=27,90,150) agree exactly with the independent used-color-set transfer: 451920, 4311797627337216, 7188443348665994183430144. The implementation uses supplied deletion sets (possibly empty); it does not implement the external FPT multicut algorithm. Reproduce with Node.js.
- [Lean core](../sims/TrackOverlap27.lean), blob 5a572260e57dbdec76fece485e2f3d57f4c32740: Lean 4.36.0-rc2 accepted ten named universal lemmas, including transitivity, right-endpoint monotonicity on one monochromatic track, active-last and minimum-height property, exact forward-edge domination, rank antichain implication and the logical multicut equivalence. Axiom printout uses only standard axioms (or none). The forest DP and complexity analysis are mathematical proofs, not a kernel-checked implementation.
- Independent review and exact comparison to prior algorithms remain open. The antichain rank argument is elementary poset theory, and the multicut result is prior work. The claimed contribution is the sufficient statistic for weighted coloring and arbitrary probes together with local overlap-component decomposition and the reduction of deletion-to-one-track to multicut.

No additional original open-problem solution is claimed. Next: use the nesting structure to reduce the general three-color case, or find broader component partitions where the last-index invariant remains bounded.
