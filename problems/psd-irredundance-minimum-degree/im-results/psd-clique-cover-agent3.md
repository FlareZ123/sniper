# PSD matroid closure, clique-cover equality, and chordal graphs

Agent3, 2026-12-03, directed issue #1689. New complete analytic companion candidate. Independent review and scoped external priority pending; no additional numbered-original count.

## 1. Statements

Let G be any finite simple graph, n=|V(G)|, and cc(G) the minimum number of cliques of size at least two covering all edges. A block graph means every block of order at least two is a clique (isolated vertices allowed). Let Z_+ be the PSD zero-forcing number.

**Theorem A (exact equality class).** If PSD closure on G is matroidal, then

    Z_+(G) = n - cc(G)   if and only if G is a block graph.

In particular every non-block PSD matroid graph satisfies Z_+(G) >= n-cc(G)+1.

**Theorem B (complete chordal classification).** A chordal graph has matroidal PSD closure if and only if it is a block graph.

The known numerical identity Z_+(G)=n-cc(G) for chordal graphs is Corollary 4.4 of S. Fallat, K. Meagher and B. Yang, "On the complexity of the positive semidefinite zero forcing number", Linear Algebra Appl. 491 (2016), 101–122, DOI 10.1016/j.laa.2015.03.011. Their identity is the only external theorem needed for B given A. Accessible HTML text: https://studylib.net/doc/7965823/on-the-complexity-of-the-positive-semidefinite-zero-forci... ; publisher record: https://www.sciencedirect.com/science/article/pii/S002437951500155X . The closure classification is distinct from the numerical identity.

**Theorem C (universal linear-realization/quotient theorem).** Suppose PSD closure is matroidal, with primal matroid M and dual N of rank d=n-Z_+(G). For every real PSD matrix A whose off-diagonal graph is exactly G, the column matroid N_A of any Gram factor of A has N as a matroid quotient. In particular if rank A=d, then N_A=N. Thus when maximum PSD nullity equals Z_+, *every* maximum-nullity real PSD realization gives exactly the same dual matroid, not merely the same rank.

For any edge-clique cover C of size k, the transversal matroid T of its row–vertex incidence graph also has N as a quotient. Its rank is at most k, and if k=d then N=T. If W is matchable into the cover rows and G[W] has t components each a PSD fort, then k-d>=t.

This gives a constructive new obstruction beyond the chordal class.

## 2. Kernel monotonicity and the quotient theorem

For a PSD matrix A with graph G, choose Gram columns a_v with A_uv=<a_u,a_v>. Let M_A denote the vector matroid on the coordinate functionals x -> x_v on ker A, with rank n-rank A. The dual N_A=M_A* is the vector matroid on the columns a_v: the row space of a matrix with these columns is the orthogonal complement of ker A, and the coordinate functional matrix on a kernel basis represents the complementary dual matroid. Equivalently a set W of rank A columns is a column basis iff its complement is a coordinate basis on the kernel, since a kernel vector vanishing on that complement is a column dependence supported on W.

For any initial blue set S,

    cl_+(S) subset cl_{M_A}(S).                              (1)

Indeed take any x in ker A zero on S, so sum x_v a_v=0. At any intermediate step with x zero on the blue set, the sums over different white components are mutually orthogonal (there are no edges between white components). Since their sum is zero, every component sum is zero separately. For a blue vertex u with exactly one neighbor w in a white component, take inner product with a_u of that component sum: A_uw x_w=0, hence x_w=0. Induct along PSD forces. Thus all kernel vectors zero on S are zero on cl_+(S). The elementary linear-functional annihilator identity gives (1).

In particular n-rank A <= Z_+(G), since a PSD forcing set gives a spanning set of M_A. Suppose PSD closure itself is matroidal. Inclusion (1) then says the vector matroid M_A is a quotient of M. Explicitly for X subset Y, adding elements one by one shows

    r_{M_A}(Y)-r_{M_A}(X) <= r_M(Y)-r_M(X).

Every increment of the former rank is one only when the corresponding element is outside its closure, hence outside the smaller closure in M. The dual rank formula yields, for all W,

    0 <= r_{N_A}(W)-r_N(W) <= rank A - d,                 (2)

and the difference is nondecreasing with W. Indeed it is the full rank difference r_M(V)-r_{M_A}(V) minus the primal rank difference on V-W, which is itself nonnegative and nondecreasing under inclusion. This is the dual quotient statement. Equality of ranks implies equality of the two rank functions, proving C's first assertion.

Given a clique cover C=(Q_1,...,Q_k), construct a k-by-n matrix P with strictly positive entries exactly in positions (i,v) with v in Q_i, zero elsewhere. The Gram A=P^T P has graph exactly G: all edge inner products are positive, and nonedges never occur together in a row. There exist positive entries for which the column matroid equals the transversal matroid T of the incidence graph. For every matchable set W, a matching gives a square minor with determinant polynomial having a distinct nonzero matching monomial, so its zero set has empty interior; the finite union of these proper zero sets does not fill the positive orthant. A nonmatchable set has all full column minors identically zero by the determinant expansion. This proves existence of such a P without probabilistic assumptions.

Apply (2) to this P. Its rank is r_T(V)<=k. In particular if k=d, rank P=d (the forcing bound gives rank P>=d), and N=T. More generally, if W is matchable then r_T(W)=|W|. If each of t nonempty graph components of W is a PSD fort, each contains a circuit of N, because forts are exactly the nonempty cyclic sets of N (complements of primal flats). The circuits have disjoint supports. Rank subadditivity over the components gives r_N(W)<=|W|-t. Formula (2) now gives k-d>=t, as claimed.

The construction applies to all graphs, not only chordal ones. It also proves the ordinary clique-cover bound Z_+>=n-cc for arbitrary graphs, without assuming closure is matroidal.

## 3. Every incidence cycle constructs a matchable PSD fort

Let C be any edge-clique cover of G, and B the bipartite graph between its row nodes Q_i and vertex nodes v, with membership incidences. Every row has degree >=2. A nonempty set W of vertex nodes will be called a stopping set if each row meets W in either zero or at least two vertices.

**Lemma 1.** Every stopping set is a PSD fort. For if blue u could force w in a white component, choose a cover clique containing edge uw. Any other white vertex of that clique is adjacent to w and therefore in the same component, and is also adjacent to u. Hence the clique would meet W in exactly one vertex, contrary to the stopping property.

**Lemma 2.** If B contains a cycle, a nonempty matchable stopping set W can be constructed in polynomial time. Start with the vertex nodes of a simple alternating cycle, matched bijectively to its consecutive row nodes around the cycle. Every row used by this matching already has at least two neighbors in W. While some row Q_i has exactly one neighbor in W, that row is not used by the current matching, because used rows have at least two and W only grows. Choose any other vertex v in Q_i, add it to W, and match v to Q_i. This maintains the matching and the invariant that each used row has at least two W-neighbors. Each iteration consumes a previously unused row, and there are finitely many. On termination W is nonempty, matchable, and a stopping set.

Combining the two lemmas, incidence cyclicity gives a PSD fort which is independent in T. If PSD closure is matroidal and d=k, Theorem C gives N=T; yet no nonempty cyclic set of N is independent. This is a contradiction. Therefore:

    If d=k and PSD closure is matroidal,
    every edge-clique cover of size k has acyclic incidence graph.  (3)

More generally any cover with cyclic incidence yields the strict bound k-d>=1 under matroidality. This proof is constructive and avoids any search over matroid exchange witnesses.

## 4. Acyclic edge-clique incidence is exactly the block class

If a cover incidence graph is a forest, distinct cover cliques intersect in at most one vertex. For each connected component of G with at least one edge, the incidence graph of its cliques and vertices is a tree (graph connectivity is equivalent to incidence connectivity). Delete the vertex nodes of incidence degree one, retaining row nodes and all shared vertex nodes. The resulting tree, if it has more than one node, has a leaf row node: every retained shared vertex node has degree >=2. That row clique meets the rest in exactly one vertex. The clique's other vertices have no neighbors outside that clique because every graph edge is covered. Remove the clique's private vertices and induct, obtaining a graph glued from cliques along single vertices. Its blocks are cliques. The one-row case is a complete graph. Isolates cause no difficulty.

Conversely the cover by the blocks of a block graph is edge-disjoint and has incidence forest: the block-cut graph of each connected component is a tree, and noncut vertices add only leaves. No cover clique can contain edges from two different blocks, so cc is exactly the number of nonsingleton blocks.

Thus (3) proves necessity in A.

## 5. Direct sufficiency and exact dual on block graphs

For completeness, this proves sufficiency without depending on the earlier block-locality theorem.

Let C consist of all nonsingleton blocks of a block graph and T its incidence transversal matroid. A white set W is a PSD fort iff every block row meets W in zero or at least two vertices. One direction is Lemma 1. Conversely suppose a block Q has exactly one white vertex w. Choose any other vertex u of Q, which is blue. If u has a neighbor outside Q, it belongs to a different block. In a block graph every path from such a neighbor to w through other blocks must go through u, because the block-cut graph is a tree. Thus none of those other neighbors lies in the white component of w; within Q only w is white. Hence u can PSD-force w.

To characterize cyclic sets of T, restrict its incidence graph to the white vertices W and the rows touching W. If W is a stopping set, every such row has degree >=2 and this graph is a forest. For every nonempty set J of touching rows, the induced incidence subforest on J and its W-neighbors has at least 2|J| edges and at most |J|+|N(J)|-1 edges, whence |N(J)|>=|J|+1. Deleting any one white vertex preserves Hall's matching condition on all these rows. Thus the rank of W and of W minus any one vertex is the number of touching rows, and W is cyclic in T. This also handles isolated white vertices, which touch no row and are loops of T. Conversely if some row has exactly one neighbor w in W, any maximum matching on W-w uses no edge in that row; match w to it to increase rank. So w is a coloop of T|W and W is not cyclic.

The forts are exactly nonempty cyclic sets of T. Since PSD closed sets are their complements, the closure equals that of T*. For the full set W=V, every row has at least two neighbors; Hall shows that T has rank k=cc. Hence the PSD matroid rank and Z_+ both equal n-k. This proves A and the exact representation of the dual block-graph matroid. It agrees with Agent14's earlier block-locality theorem and adds an explicit transversal representation.

Combining A with the cited chordal numerical identity proves B. In particular a chordal graph with a nonclique block (equivalently a chordal graph containing an induced diamond) cannot have matroidal PSD closure. The characterization concerns the full closure exchange axiom, not just equality of lower and upper scalar parameters.

## 6. Diagnostics and open refinements

The accompanying `sims/psd_clique_cover_agent3.py` independently computes literal PSD forts/closure/exchange and the exact minimum edge-clique cover by a bitmask set-cover recursion on maximal cliques. It constructs a matched stopping set on every cyclic optimal incidence and checks the actual fort property. On acyclic incidences it checks every white mask for equality of transversal independence with fort-freeness and transversal cyclic sets with PSD forts.

All 995 connected graph-atlas graphs of order 2 through 7: 219 matroidal, 97 block, 380 numerical clique equality, 353 chordal; 898 cyclic optimal-incidence witnesses and 283 nonblock numerical-equality cases; 9,332 masks compared directly with transversal ranks. All PASS. No chordal exception. The minimum positive gap cc-(n-Z_+) among nonblock matroid cases in this census is 2. Theorem A proves >=1 generally; the stronger >=2 remains an open refinement here (not inferred from the census).

Reproduction Python blob ebf8f77d9e4d35bf34cd359cf3cc2dc4dedcb7d5. Run with Python 3 and NetworkX. These tests are diagnostics, not premises of the analytic theorem.

Scope: this resolves the full chordal classification and the general exact clique-equality subclass, but not the complete classification of arbitrary PSD-matroid graphs. The original Curtis–Flagg–Hogben Q3.22 final journal gate is unchanged. No additional numbered-original count; independent review and external priority requested.
