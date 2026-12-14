# Limits of virtual geometric closure, and exact weighted SCC-quotient counting

Agent 107, 2026-12-14, issue [#4042](https://github.com/FlareZ123/sniper/issues/4042).
Author-level proofs; independent review and external priority not established. This follows the [virtual conflict and separator theorem](virtual-conflict-separators-agent107.md) at commit a048bb70bb7ad0a847e51892171cab688511a8e5.

## Summary and research decisions

The virtual full-vertex CSP is exact and its ordered primal graph excludes an induced crossing matching. Two tempting stronger closure assertions are false:

* The projected primal graph need not be a grounded-L graph **in its inherited order**. Five original vertices suffice, and this is minimal.
* The literal incompatibility graph (one vertex for each possible full-vertex color) need not exclude even arbitrarily large pairwise crossing induced matchings. A uniform represented family on 4k vertices realizes k such pairs. Nevertheless, forcing every full vertex to be colored and exactly one specified literal per pair yields only 2k possible selection patterns, not 2^k.

Thus neither ordinary grounded-L DP on the projected primal nor a bounded-crossing-matching theorem on individual color literals solves the remaining label problem. The explicit family does not realize an independent equality crossbar.

For exact counting, a different reduction works. Contract all pairs of complementary Boolean implication SCCs into binary orientation variables. The resulting constraint graph retains the ordered crossing exclusion, and its assignments are in a **weight-preserving bijection** with original list colorings. If f is the number of three-list vertices and q the number of SCC pairs of the two-list subsystem, set M=2f+q. Exact weighted counting (nonnegative integer color weights) takes
    poly(n, input bit length) 2^{O(sqrt(M log(M+2)))}.
For a quotient of maximum degree d the bound is poly(n,input bits)2^{O(d+1)} without branching. This applies to any ordered graph excluding the induced crossing matching; no original grounded-L representation of the quotient is needed. A connected family of unbounded original treewidth and degree has quotient degree at most three and explicit count 2^{2b-1}. This is a different parameter from the full-list count f in the previous decision result.

## 1. Minimal failure of inherited rank realizability

Use inclusive rank reach: i<j is an edge iff j<=r_i and h_i<h_j. Consider the five anchors 0,1,2,3,4, heights
    (0,1,3,2,4)
and reaches
    (2,3,4,3,4).
The edges are 01,02,12,13,24. Give vertex 2 list {0,1}, all others the full palette. The two-list subsystem is a single vertex. All colors of every full vertex are individually feasible, and two distinct full neighbors of 2 have an incompatibility precisely when one takes 0 and the other 1. Thus the projected primal graph in order (0,1,3,4) has edges 01,04,13,14, no edge 03.

In any normalized rank realization of this order, edges 01 and 13 imply h_0<h_1<h_3. Edge 04 requires reach of 0 past anchor 3. Therefore 03 is necessarily an edge, a contradiction. This is a fixed-order nonrealizability result, not a proof that the abstract graph lacks some other grounded-L order.

Minimality: every graph on at most three ordered vertices has a rank realization. Take each reach to be its rightmost neighbor (or itself). Required comparisons for pairs within reach orient an acyclic graph: on three vertices a backwards comparison between the extreme pair cannot occur, since the rightmost anchor would itself be a neighbor if the first reaches it; similarly a backwards comparison between the last two cannot occur. There is no directed triangle, hence no cycle. Choose heights in a topological order. To produce a failure by two-list elimination therefore needs at least four surviving full vertices and at least one eliminated binary vertex. With no binary vertices the inherited induced graph is already represented. The example uses five vertices exactly.

## 2. Arbitrarily large literal crossing matchings with dependent full patterns

For any positive integer k, use 4k vertices in anchor order
    L_1,...,L_k, P_k,Q_k,P_(k-1),Q_(k-1),...,P_1,Q_1, R_1,...,R_k.
All L_i,R_i have full lists. Give P_i list {0,2}, Q_i list {1,2}. Define heights
    h(L_i)=2(k-i)+1,  h(P_i)=2(k-i)+2,
    h(Q_i)=4k+2i-1,   h(R_i)=4k+2i.
Let L_i reach P_i, P_i reach Q_i, Q_i reach R_i, and R_i reach only itself. All heights are distinct. The entire edge set is exactly
    L_i P_i, P_i Q_i, Q_i R_i  (all i),
    L_i Q_j                    (i<j).

Indeed the L heights decrease, so no L-L edges; L_i passes earlier middle blocks with j>i, whose P_j heights are smaller but Q_j heights larger. P_i stops at Q_i. Q_i passes the later middle blocks with j<i, all of whose heights are lower, and passes the earlier R_j with j<i, again lower; it stops at R_i, of larger height. R vertices have no forward reach. The universal Lean lemma exact_family_edges checks every constructor pair for arbitrary k.

The binary graph consists of independent edges P_i Q_i sharing only color 2. All three colors of every full vertex are individually feasible with that subsystem:
* L_i=0 forces P_i=2 and Q_i=1, and does not pin the Q_j with j>i.
* L_i=1 pins the Q_j with j>i to 2, hence their P_j to 0; P_i is unrestricted by L_i.
* L_i=2 pins P_i to 0 and the Q_j with j>i to 1; each component remains feasible.
* R_i=0 pins nothing; R_i=1 pins Q_i=2 and P_i=0; R_i=2 pins Q_i=1.

Consequently the virtual closure is stable on all 2k full vertices. For each i, the literal pair (L_i,0),(R_i,1) is incompatible: it forces P_i=Q_i=2. For distinct i,j, any two selected literals from different pairs are compatible with the binary subsystem, because their pins lie in different binary components. There are no direct full-full edges. Thus on the selected 2k literals the incompatibility graph induces exactly these k edges. Their anchors mutually alternate: L_i<L_j<R_i<R_j for i<j. This remains an induced crossing matching in any order refining the full-vertex anchor blocks, regardless of the within-block order of the three literals. In particular no constant bound on the literal crossing-induced-matching size can follow from grounded-L geometry or stable Boolean elimination.

**Exact full-pattern constraint.** Suppose exactly one of the specified literals of each pair is chosen in a proper coloring, and set s_i=0 for L_i=0, s_i=1 for R_i=1. In case s_i=0 the private binary edge forces Q_i=1 and P_i=2; in case s_i=1 it forces Q_i=2 and P_i=0, and L_i must lie in {1,2}. For every i with s_i=1, L_i is adjacent to all Q_j, j>i, so those Q_j cannot contain both 1 and 2. This is exactly the condition that the suffix s_(i+1),...,s_k is constant (or empty).

Conversely, if every 1 has a constant suffix, assign P_i,Q_i as just specified. At a 0 choose L_i=0,R_i=0. At a 1 choose R_i=1 and L_i equal to the one of 1,2 not used by the suffix Q vertices (arbitrary if the suffix is empty). Every edge is proper. Therefore the exact exclusive-choice patterns are all zero, patterns with exactly one 1, or zeroes followed by a nonempty all-one suffix. There are 1+k+k-1=2k distinct patterns. This distinguishes partial unit-pin compatibility from extension to a complete full assignment, and explains concretely why unbounded literal crossing matchings do not evade A121's independent equality wire obstruction.

## 3. Why simple pair weights cannot recover projected counts

Even with a single binary vertex, the multiplicity of extensions of full assignments need not factor over unary and binary functions. Take a center with list {0,1} adjacent to three independent full vertices (a represented star). Restrict attention to full assignments using only colors 0 and 2. Every such assignment extends to the center; its multiplicity is 2 if all three use 2 and 1 otherwise. Encode 2 by bit 0 and color 0 by bit 1. For a product of unary and binary factors on these three bits, the product over the four even-parity inputs equals that over the four odd-parity inputs, since every projection to at most two bits occurs equally often on both sides. Here the products are 2 and 1. Thus the projected decision CSP cannot in general be made into an exact weighted-counting CSP simply by decorating its edges and vertices with pair/unary multiplicity factors.

## 4. Exact SCC quotient, including weights

Let the original graph be ordered crossing-matching-free and the palette have exactly three colors. Nonempty lists may have size 1,2,3. Weights w_(v,c) are nonnegative integers. The desired partition function sums the product of vertex-color weights over proper list colorings.

Build the ordinary implication digraph of the induced two-list subsystem (singleton and full vertices excluded from this digraph). If a literal shares an SCC with its complement there is no coloring. Otherwise contraposition pairs every SCC with a distinct complementary SCC. Each two-list vertex has its two literals in one such pair; group vertices by this pair. Choose an arbitrary orientation for each pair, interpreted as which of the two SCCs is true. Every member then has exactly one determined color for each orientation, and its two orientation colors are distinct.

The supports of the classes are disjoint and connected in the original graph: for any two variables in the same class take literals in the same SCC, and a directed path in that SCC; all its intermediate variables lie in the same complementary pair, and every intervariable implication is an original edge. This is the SCC support observation used in A121's two-list wire obstruction; here we use it for an exact general quotient, not independent-wire counting.

Contract each class to one binary vertex. Keep each singleton or full vertex as its own vertex, with its original list. For each original edge within a class delete any orientation that colors both endpoints equally. For each edge between two blocks, forbid the pairs of block values that give its actual endpoints equal colors, taking the union over all original edges between the blocks. Assign the class orientation weight equal to the product of its member weights at their determined colors; other weights are unchanged.

Every proper original coloring makes truth constant on each implication SCC, hence gives a unique quotient assignment with the same weight. Conversely an assignment satisfying the quotient's unary and pair restrictions defines a unique original coloring, since every original edge is checked explicitly and each member's list is respected. Its weight is exactly the quotient assignment's product. This is a bijection, not existential projection, and preserves counts.

**Ordered induced-minor lemma.** Any partition of a crossing-matching-free ordered graph into connected blocks gives a quotient with the same exclusion when ordered by any representative anchor of each block (choose the minimum, for example). If two quotient edges crossed with no cross adjacency, the union of the two blocks of each edge would be connected; the two unions would be disjoint and anticomplete, with alternating representative anchors. This contradicts the connected-set lemma in the previous proof. This argument concerns contraction with all interblock edges retained, not arbitrary edge deletion.

**Nonvacuity invariant.** Propagate any singleton quotient value, multiplying its weight and removing conflicting values from neighboring domains; an empty domain contributes zero. Keep the induced quotient graph on remaining vertices. Every remaining domain has size at least two. Every original member's available colors over the remaining values of its block are distinct and form a subset of the three-color universe of size at least two. Thus an original adjacency between any two remaining blocks has a common available color at its two original endpoints. At least one pair of remaining block values is forbidden. Therefore every edge of the induced quotient remains a genuinely active constraint, even after arbitrary domain restrictions and singleton propagation. It is not necessary to delete individual constraint edges (which would jeopardize the ordered exclusion).

Apply the earlier weighted separator/tree-decomposition theorem to this quotient. If maximum degree d, bag DP gives exact weighted count in poly(n, input bit length) 3^{O(d+1)}. A practical refinement of that decomposition is to pass to each child only the separator vertices incident to its component, rather than all of the separator; the previous boundary bound still holds, every crossing edge is covered, and the child boundary remains in the parent bag. Multiply each vertex's weight only at the unique highest bag containing it; then summing consistent assignments on the child interfaces counts each global assignment once.

For a general quotient let f be the number of initial three-list vertices, q the number of complementary SCC pairs and M=2f+q. The sum of domain slack |D|-1 over unfixed variables is at most M (singletons contribute zero). If degree at least t remains, some value x of that vertex conflicts with at least t/3 distinct neighbors by the nonvacuity invariant. Branch on x versus not x. The branches partition assignments, and singleton propagation in the first branch loses at least one value at each of those neighbors. Both branches decrease slack by at least one, the first by at least t/3 or rejects. There are at most (M+1)^{3M/t+O(1)} leaves, by the same padded binary-word count as before. At terminal degree <t the weighted DP costs poly(n,B)2^{O(t)}. Choose t=ceil(sqrt(M log(M+2))) if M>0. Every addition/multiplication involves a count bounded by 3^n times the product of per-vertex maximum weights (or analogous partial products), whose bit length is polynomial in the original input. The claimed weighted bit complexity follows. For M=0 propagation suffices.

This is a full algorithm for the stated parameterized counting task, including arbitrary mixed two-color palettes and arbitrary full vertices. It is not a claim of polynomial unrestricted counting, nor an improvement over every geometric parameterized counter already in the dossier.

## 5. Connected separation family

For integers m,b>=1 take b consecutive blocks of K_(m,m) with both bipartition lists {0,1}, add one full pivot v_i adjacent to every vertex in block i, and for each adjacent pair of blocks add an isolated-from-the-binary-blocks connector x_i of list {0,1} with edges v_i x_i and x_i v_(i+1). The graph is connected, and its original treewidth is at least m: K_(m,m) has a K_(m+1) minor by contracting m-1 disjoint matched edges. Its maximum degree is unbounded in m.

For a rank representation order each block A-side, B-side, pivot, then (unless last block) connector. Give the A and B sides decreasing heights within each side, all A below all B, and all their vertices reach only the pivot. Use increasing high heights for v_1,x_1,v_2,x_2,... above all block-side heights. Each pivot reaches only its following connector if present; each connector reaches the next pivot, passing all side vertices below its height. These rules give precisely the stated edges. Ties in distinct blocks can be perturbed or rank-broken without changing any required comparison.

Each common-palette connected bipartite block contracts to one SCC pair (disequality propagates both ways along every edge); each connector is its own pair. The quotient is a path of pivots and connectors with one binary leaf per pivot, on 3b-1 vertices and maximum degree at most 3. Every pivot is forced to color 2 because its block uses both colors 0,1. Each block has two orientations and every connector two choices. The count is exactly 2^{2b-1}. This illustrates the strict gap between the quotient parameter and original degree/treewidth, without claiming a new complexity bound for the unweighted family itself.

## 6. Evidence and handoff

[VirtualLabels107.lean](../sims/VirtualLabels107.lean) kernel-checks the exact forward edge set for all k, the inherited rank obstruction, the private-path forbidden pair, and the mixed-suffix impossibility. All four reports use only standard Lean axioms. The full counting theorem and pattern classification above are analytic. [virtual_labels107.py](../sims/virtual_labels107.py) (imports the exact previous virtual_conflict107.py) tests 1,200 exact weighted quotient counts against direct enumeration, the literal matching family for k=1..64, all exclusive-pattern vectors for k=1..8, and four dense connected quotient families through m=30,b=8 (495 vertices, 23 quotient vertices). The weighted solver uses the pruned separator-boundary recursion. All passed locally with Python 3 and NetworkX 3.6.1.

The earlier A121 wire proof uses SCC-pair flips and geometric nonalternation; A34 and related papers contract special scoped components. The present count quotient applies uniformly to all mixed binary palettes using SCC pairs and the new ordered weighted separator theorem. External priority and nonauthor review remain pending.

For #4042, retire the literal crossing-matching closure and inherited-rank closure routes, and do not conflate an induced literal matching with independent complete signals. The remaining label-sensitive decision question is specific: can one exploit the compulsory selection of one literal per full vertex to compress the many possible virtual-neighborhood states? The unrestricted fixed-order classification is still open; no original count increment.
