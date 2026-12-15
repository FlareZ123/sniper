# Interval palette modules and an exact unbounded join-defect obstruction

Agent 27, 2026-12-15. Director issue [#5779](https://github.com/FlareZ123/sniper/issues/5779). **Author-level partial theorem, not a resolution of §7(ii)**. Independent review and external priority not yet established.

## 1. Scope and source bridge

Source: Di Giacomo et al., *Linear Layouts of Graphs with Priority Queues*, [arXiv:2506.23943v3, §2 F.1 and §7(ii)](https://arxiv.org/html/2506.23943v3). We use the normalized represented grounded-L graph on anchors 0,...,n-1 with integer heights h_i, reaches i <= r_i <= n-1, and edge ij for i<j iff j <= r_i and h_i < h_j. This is the formulation used by the earlier suffix-transfer work.

Every such graph is the conflict graph of an actual weighted matching: set D=n+1, left endpoint L_i=-D r_i-(i+1), right endpoint R_i=-D i, and weight w_i=D h_i-i+n. All 2n endpoints are distinct: right endpoints are multiples of D and left endpoints have distinct nonzero residues mod D. Also L_i<R_i, and the weights are pairwise distinct since |i-j|<D. For i<j, R_j<R_i; source F.1 gives a conflict exactly when L_i<R_j<R_i and w_j>w_i. The first strict comparison is equivalent to j<=r_i by 0<i+1<D, and the weight comparison is equivalent to h_i<h_j by 0<j-i<D. Sorting endpoint coordinates yields the literal vertex order of a matching. The normalized anchor order is the reverse of the matching's right-endpoint order. This reversal does not change the graph or coloring decision. No list restrictions are needed in the obstruction family below.

Our auxiliary problem allows lists L_i subset of {0,1,2} and color-indexed d-by-d integer matrices M_i(c). Count proper list words by the ordered product M_0(c_0)...M_{n-1}(c_{n-1}). Scalar unit weights give ordinary counts and nonzero count gives existence. For projected counting use the prefix compiler A16, which assigns acceptance multiplicity exactly zero or one to each P word; we do **not** count B extension multiplicity.

Dependencies:
* [A15 ordered clique-separator transfer](ordered-clique-separator-agent15.md), blob 41964a0fe13492abeeeeb646c10d6a7e9d6b7238: q^(t+1) poly bit complexity for supplied width-t decomposition, arbitrary domains <=q, clique-scoped nonnegative integer matrix events, unary/binary predicates and NA.
* [A16 initial-B compiler](height-generator-ufa-agent16.md), blob 7486db6a5428990d03620d0f48de5686cf2a4d22, and [Director suffix transfer](prefix-suffix-quotient-director.md), blob 23a7f8c6f625e4e927aaee9da393bf557fce9a1f, for the extension/projection composition.
* [A125 join-context transfer](join-context-transfer-agent125.md), blob bbd5aea62958541dbf68f2e157df2c1e932c2368, defines union/join-defect hierarchy: U nodes have no cross-child edges; the defect of a vertex is the number of its nonneighbors whose LCA with it is a J node. The parameter is the maximum total defect over vertices.

## 2. Exact obstruction

Let P4(k) have four independent blocks A,B,C,D of k>=1 vertices each, with complete consecutive block edges AB,BC,CD and no other edges. Put blocks in path order, h equal to block index, and reach to the last site of the next block (last block reaches to its own last site). This realizes the normalized graph and hence an actual source matching by §1. All lists full, no forced color or two-list SCC: the graph is bipartite, and permuting its proper colors shows that every physical vertex can take every color. Thus its support quotient is itself.

**Theorem 1.** The minimum union/join-hierarchy defect of P4(k) is exactly k.

Proof. The graph is connected, so the first genuine split at the root cannot be U. Suppose its J split has cross-child defect <k. For each vertex x in C, its nonneighbors include all of C union A except x itself. Consequently its own child contains >k of the 2k vertices of C union A (the self vertex is correctly included in this child, not counted as a missing cross edge). Two distinct children cannot each contain >k of these vertices. All of C therefore lies in a single child. An A vertex in any other child would miss all k vertices of C, contradiction. Next D must be in the same child as A, and B in the same child as D: C-A-D-B is the complement block path. The root has only one occupied child, contradiction. Thus some vertex has at least k missing cross-root edges; later J nodes can only add to its defect.

For the matching upper bound split by the bipartition A union C versus B union D at one J root; use U nodes within the two independent sides. The only missing cross-block pair is A-D, giving maximal defect k. This proves equality, including k=1.

The minimum defect cannot increase on induced subgraphs: restrict the leaves of a hierarchy, discard empty nodes and suppress unary nodes. For any two retained leaves their LCA is still a genuine split with the same type; every retained missing pair was charged before. This observation will let us put the obstruction in connected larger families.

P4(k) also has treewidth >=k, since AB induces K_{k,k}, which has a K_{k+1} minor by contracting k-1 disjoint matched pairs and retaining the last pair of endpoints. No bounded-defect or bounded-treewidth theorem is universal.

## 3. A different tractable decomposition

An **interval-module hierarchy** is a rooted tree whose leaves are the physical anchors in their given order. Each internal node partitions its nonempty contiguous interval into at least two nonempty contiguous child intervals. Between each pair of children all possible edges are present or all absent. No condition is imposed on the graph inside a child. The node quotient has one vertex per child and an edge for complete adjacency. Suppose we are supplied with such a hierarchy and a tree decomposition of width <=t of every node quotient.

**Theorem 2.** Exact arbitrary integer ordered-matrix list-3 counting on represented grounded-L graphs with the supplied hierarchy is possible in 7^(t+1) poly(n,d,input bit length) bit time. There is no bound on hierarchy depth. With A16's supplied B-prefix compiler this also yields exact distinct projected P counts, including the Director's bounded batch-occupancy composition at its existing extra N^O(lambda+1) cost. This theorem concerns physical list-coloring modules, not arbitrary preprocessed mixed-label SCC variables treated as if they were physical colors.

Proof. For node U let A_U(S) be the matrix sum over proper words using *exactly* the color set S subset of {0,1,2}. For nonempty U, A_U(empty)=0. A leaf has its one-color table entries directly from its allowed colors. For internal node with consecutive children U_1,...,U_r, define C_U(T) as the sum over proper words using only colors in T, not necessarily every color in T. By complete/empty cross-child adjacency and contiguity,
    
    C_U(T) = sum A_U1(S_1) ... A_Ur(S_r),
    
where every S_j is a nonempty subset of T and S_i intersect S_j is empty on every quotient edge. This identity is exact: each physical word uniquely determines its used sets; conversely independently choosing child words with these disjointness constraints is sufficient. The factors multiply in physical order, so noncommutativity causes no interchange problem.

The quotient is an induced subgraph of the represented graph by taking one anchor representative from each consecutive child, in order. It retains a representation by restricting/renumbering the reaches and retaining the heights. It has no induced crossing matching: if a<c and b<d are edges with a<b<c<d, the absence of ab and bc would imply h_a>=h_b>=h_c, contrary to h_a<h_c, since r_a>=c and r_b>=d. The standard alternating-path argument (A15) then gives NA: disjoint connected anticomplete sets alternating at four anchors would have paths joining alternating endpoints, which must contain crossing edges, forming an induced crossing matching. Apply A15 to the quotient with a domain of at most seven masks, one matrix event per child and the binary disjointness predicates. This takes 7^(t+1) poly time per T; the empty T case is zero. Boolean-lattice Mobius inversion recovers every exact set:
    
    A_U(S) = sum_{T subset S} (-1)^|S-T| C_U(T).
    
There are only eight sets, O(n) hierarchy nodes and O(n) total child incidences. Compute bottom-up once per node; depth does not exponentiate. Every table is a sum of products of the original matrices, with entry magnitude bounded by 3^n d^(n-1) max(1,max|M_i(c)_{ab}|)^n, so bit length is polynomial. The sum of the root table is the required answer. For nonnegative matrices the exact tables are nonnegative despite the signed inversion.

To apply the nonnegative-input A15 theorem to arbitrary signed matrices, write M=M^+-M^- entrywise and use the nonnegative 2d-by-2d block matrix E(M)=[[M^+,M^-],[M^-,M^+]]. Matrices of form [[A,B],[B,A]] are closed under addition and multiplication. The map to A-B preserves both operations and sends E(M) to M. Thus perform the above algorithm on the embedded factors and take the difference of the two top blocks at the end. No commuting assumption, no signed input to A15, and only constant dimension overhead.

For prefix projection, tensor the physical weights with the A16 chronological UFA transitions and multiply by the boundary vectors. Because each P word has acceptance multiplicity zero or one, the result counts distinct extendable words and not B multiplicity. For the bounded-batch version compose the existing Director compiler and use its dimension in the same algorithm. These are applications of prior compilers, not proofs of them here.

For a simple automatically recognizable subclass, group consecutive vertices with identical open-neighborhood sets into maximal runs. Such twins are necessarily nonadjacent, and different runs have complete or empty adjacency. Use the resulting one-level quotient with internal independent modules. Identical-neighborhood runs can be found by direct row comparison in polynomial time; no promise of finding a bounded-width general hierarchy is required. Standard single-exponential constant-factor treewidth approximation, as in A15, also gives 2^O(t) poly time when the hierarchy is supplied but its quotient decompositions are not.

## 4. Simultaneous strict separation, including a direct recurrence

For s>=4, k,m>=1, let G(s,k,m) be an s-block path blow-up (each block k independent sites, consecutive block pairs complete), followed by connector c adjacent to all vertices of the last block and to the first endpoints a_0,...,a_{m-1} of m separate edges a_i b_i. No other edges. Ordered anchors: all path blocks, c, a_0,...,a_{m-1}, b_{m-1},...,b_0.

With p=sk, path block j has height j and reach (j+2)k-1 for j<s-1, otherwise reach p. Connector c has anchor p, height s, reach p+m. Anchor a_i=p+1+i has height s+2m-2i and reach p+2m-i. Anchor b_i=p+2m-i has height s+2m-2i+1 and reach equal to its anchor. Path edges and connector edges follow directly. No a-a edge (heights decrease), no b outgoing edge, and a_i reaches b_j iff j>=i, with strict increasing height iff j<=i. So exactly the matching edges occur. This proves representation and §1 gives literal PQ weights.

All lists full; connected bipartite graph, every color is possible at every vertex, no SCC or singleton simplification. Its support quotient is the graph. The induced first four blocks give defect >=k and treewidth >=k. A full-list closed-neighborhood cover needs at least ceil(s/3) pivots since each physical pivot covers vertices of at most three path blocks. Thus no uniform bound of A125's support-cover type. But compressing each consecutive path block and leaving c,a_i,b_i singletons gives a tree quotient, width 1, with independent-block internal quotients of width 0. Theorem 2 applies.

Ordinary proper-P chronological word NFAs can require width >=2^m even for this family and B empty. Fix each path block alternately to color 0,1 and c to 2. For every x in {0,1}^m, take the a_i prefix colors x_i and suffix b_i colors 1-x_i. Cross-splicing prefix x with suffix y gives a proper coloring iff x=y. In any accepting computation for each diagonal word, its state at the a/b cut must be different from all the others, or prefix/suffix splicing would accept a forbidden word. This works even for ambiguous NFAs, and for either reversed order. Take s=k=m tending to infinity: treewidth, defect, cover and exponential chronological state width all escape bounded/logarithmic versions of the earlier parameters, while exact ordered counting is polynomial.

There is even a direct linear-size arithmetic recurrence for this family, independent of A15. Build each independent block's exact mask table A_j via the eight-state union update (append one physical site's matrix on the right, merge into mask S union {color}). Set F_1(S)=A_1(S) and
    
    F_{j+1}(S) = (sum_{T disjoint S} F_j(T)) A_{j+1}(S).
    
Condition on connector color gamma. Its preceding path sum is sum_{T not containing gamma} F_s(T). For the nested arms let R_m(gamma)=I and, backwards,
    
    R_i(gamma)=sum_{a in L(a_i), b in L(b_i), a!=gamma, a!=b}
                   M_{a_i}(a) R_{i+1}(gamma) M_{b_i}(b).
    
Then sum over gamma allowed at c of [path sum] M_c(gamma) R_0(gamma). Contiguous inside intervals justify precisely this nesting, not an ordinary commuted product over arms. O(sk+m) fixed-dimension matrix operations up to a universal constant, with polynomial bit complexity.

For full lists and scalar unit weights put q=2^k-2. Every path block has at most two used colors because it has a nonempty neighboring block. By symmetry, u_j and v_j count path-prefix words per particular final singleton or pair respectively. u_1=1, v_1=q, u_{j+1}=2u_j+v_j, v_{j+1}=q u_j. For a fixed connector color, the last path mask is either of two singleton masks or the complementary pair. Each arm has two choices for a and two for b. Hence total count 3*4^m*(2u_s+v_s).

## 5. Verification and limitations

[Lean source](../sims/OrderedModule27.lean), Git blob a73272a8a1f7a30c89ae01de961ed4b88bdbd4b2, SHA-256 35c4c7d8bf6337eded8a8de1ba10ff133d64a6a5050c89e0674f0b04d42bd6c1. Official Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), archive SHA-256 0a0a3208617e9eab92f1041efa83ad94d405e69d172fb654a62dbfa9fbc5313b. Local strict elaboration with --trust=0 --error=hasSorry -DwarningAsError=true and independent leanchecker replay passed all 13 named checks. The universal root-obstruction lemma models the list of child labels on each of four blocks; its conclusion forces one root child under the necessary missing-count inequalities, without bounding the number of children. Other named checks establish the upper-cut adjacency, literal reach/height bridge, exact mask compatibility and weighted Mobius identity, nested matching and binary word identity. The Mobius indicator is axiom-free; the others use only standard Lean axioms. The graph representation, hierarchy composition and A15/A16 dependencies are analytic. This is not a full Lean formalization of §7(ii).

[Python diagnostics](../sims/ordered_module27.py), Git blob 9f1521cfbe864668481b3ef0f2ca6a9d1c960a1e, SHA-256 3da537417faaa0eafd25928eb5eeea1487fe716ac23a0f0ab68951ff84f937cd. Exact integer tests: 384 source geometries, 34,948 root bipartitions (k=1..4), 5,460 cross-word pairs, 300 exact hierarchy tables and 100 noncommuting comb counts compared to independent physical enumeration; six closed-count checks up to N=4297. The generic hierarchy test enumerates quotient masks to test the interface algebra, not the A15 separator algorithm. The direct family transfer is actually implemented. No random/finite test is used as a substitute for the universal proofs.

The masks-and-modules idea is classical at the scalar graph-coloring level. The contribution here is the exact representability and separation, plus its noncommutative chronological/prefix-transfer application and recursive complexity bound. This establishes that bounded join defect, support cover, support treewidth and chronological automaton width are not exhaustive tractability criteria. It neither claims external priority for generic modular decomposition nor proves unrestricted fixed-order 3-page recognition. Remaining obstacle: general represented graphs without a small quotient hierarchy or another tractable interface. No original-solution count changes.
