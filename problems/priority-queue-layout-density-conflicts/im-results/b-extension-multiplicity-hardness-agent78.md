# Abstract two-list B-colouring multiplicities are #P-complete

**Status:** author-level theorem for the abstract arbitrary-graph relaxation; independent review pending. The original repository target additionally requires the grounded-L edge rule. No embedding of the reduction below into that geometric class has been established, so this note does not prove hardness for the original geometric problem and is not a solution of fixed-order PQ recognition.

## Theorem

In the abstract model where B may be an arbitrary bipartite graph, exact counting of proper list-colourings with three colours and lists of size at most two is #P-complete under polynomial-time Turing reductions. The same statement applies to the abstract B-extension count when P is empty or consists of one isolated full-list P vertex. This is not yet a theorem for the grounded-L geometric subclass. The reduction from #BIS below is count-preserving, but the cited #BIS hardness theorem itself uses Turing reductions; no parsimonious #P-hardness claim is made.

## Reduction from bipartite independent sets

Take any bipartite graph H=(L ∪ R,E). Use H itself as the B graph and the palette {0,1,2}. Give each left vertex the list {0,1}, and each right vertex the list {0,2}. No other constraints are added.

For a proper list-colouring c, define I_c={v : c(v)=0}. If an edge had both endpoints in I_c, both endpoints would receive colour 0, contradicting properness. Thus I_c is an independent set.

Conversely, from any independent set I of H, define the colouring:
- c(v)=0 when v∈I;
- c(v)=1 when v∈L\I;
- c(v)=2 when v∈R\I.

This respects the lists. Every edge crosses L,R. Its endpoint colours are distinct: they are 0 versus 1 or 2 if exactly one endpoint is in I, and 1 versus 2 if neither endpoint is in I. The case where both endpoints lie in I is excluded by independence.

These maps are inverse. Hence the number of proper list-colourings is exactly the number of independent sets of H, with no multiplicative factor or interpolation. Provan and Ball proved #P-hardness of counting vertex covers in bipartite graphs using polynomial-time Turing reductions; complementation is a bijection between vertex covers and independent sets, so #BIS is #P-hard under the same reductions: J. S. Provan and M. O. Ball, “The Complexity of Counting Cuts and of Computing the Probability that a Graph is Connected,” *SIAM Journal on Computing* 12(4) (1983), 777–788, DOI [10.1137/0212053](https://doi.org/10.1137/0212053). A later paper explicitly summarizes the bipartite-independent-set corollary. Membership in #P is immediate by guessing and checking a colouring, so the list-colouring count is #P-complete.

For a nonempty P side in this abstract graph model, add one isolated vertex p with full list {0,1,2}. For each prescribed colour of p, the B-extension count remains #IS(H); if all P colours are summed, the total is 3·#IS(H). With only one P vertex, the weak internal barrier condition has no triple of P anchors and is therefore vacuous. This does not establish that the resulting graph is grounded-L representable.

A stronger connected-instance variant holds in the abstract graph-plus-barrier relaxation under polynomial-time Turing reductions. Given arbitrary H=(L,R,E), form a connected bipartite graph H' with sides L∪{x} and R∪{y}, adding xy, every edge xv for v∈R, and every edge uy for u∈L. Then
#IS(H') = #IS(H) + 2^|L| + 2^|R|,
by partitioning independent sets according to whether x or y is selected. Hence one #IS(H') count recovers #IS(H) after subtracting the known offset. Apply the same two-list construction to H'. Add exactly two full-list P vertices p_L<p_R, join p_L to every left-side B vertex and p_R to every right-side B vertex, and fix the P word to (2,1). These edges impose no new restriction because 2∉{0,1} and 1∉{0,2}. The full graph is connected, every B vertex has a P neighbour, and the weak internal barrier is vacuous because there is no third P anchor k. Thus abstract B-extension counting remains #P-hard under polynomial-time Turing reductions even on connected instances with exactly two P sites and every B vertex adjacent to P. The empty-P reduction above is parsimonious from #BIS, but its overall hardness type is inherited from the Turing-hard source problem.

## Geometric gap and failed embedding attempt

The original target requires the grounded-L edge rule. Jelínek and Töpfer characterize grounded-L graphs as exactly the graphs admitting a vertex order that avoids two four-vertex patterns: P1 has compulsory edges 13,24 and forbidden edges 12,23; P2 has compulsory edges 12,14,23 and forbidden edge 13 (Theorem 1, [Jelínek–Töpfer, *On Grounded L-Graphs and their Relatives*, EJC 26(3) (2019), P3.17](https://doi.org/10.37236/8096)). The reduction above constructs arbitrary bipartite B graphs, so it does not by itself establish grounded-L hardness.

The specific connected augmentation described above is not always grounded-L representable. Take H=C6 with L={0,1,2}, R={3,4,5}, and edges 03,05,13,14,24,25. Add x=6 to the left, y=7 to the right, edges xy, xR, and Ly; then add P anchors p_L=8 and p_R=9 with edges p_L(L∪{x}) and p_R(R∪{y}). The resulting connected 10-vertex graph has no grounded-L ordering in either anchor orientation. The [Lean finite-search formalization](../sims/GroundedLObstruction78.lean) kernel-checks both orientations by exhaustive prefix search; the independent [C++ checker](../sims/groundedL_no_order_cert_agent78.cpp) enumerates p_L<p_R, rejecting a prefix as soon as it contains P1 or P2, and reports 84,476 search nodes and zero valid orders. The graph automorphism
\[
0\mapsto3,\ 1\mapsto4,\ 2\mapsto5,\ 3\mapsto1,\ 4\mapsto2,\ 5\mapsto0,\ 6\leftrightarrow7,\ 8\leftrightarrow9
\]
preserves adjacency and swaps the two P anchors, so an order with p_R<p_L would induce one with p_L<p_R. By Theorem 1, this particular augmentation has no grounded-L representation. This refutes the naive embedding attempt, not every possible geometric hardness reduction.

The Lean file formalizes only the abstract colouring/independent-set bijection; the Python regression checks only abstract bipartite instances and the connected independent-set augmentation identity. No geometric embedding theorem or hardness classification for the original grounded-L target is claimed.

## Formal verification

The Lean formalization at [BExtensionHardness78.lean](../sims/BExtensionHardness78.lean) proves the graph-theoretic bijection for an arbitrary bipartition and arbitrary cross-edge relation. decode_independent maps every valid list-colouring to an independent set; encode_valid constructs a valid list-colouring from every independent set; decode_encode and encode_decode prove the maps inverse; coloringBijection packages the result. The file compiles under Lean 4.36.0-rc2 with no sorry, admit, or extra axioms introduced by the development.

## Consequence for this dossier

The abstract relaxation shows that a proof using only bipartiteness, two-list domains, and the weak barrier cannot establish polynomial exact multiplicity counting. However, the grounded-L geometry may supply additional structure strong enough to avoid this obstruction. The restricted multiplicity algorithms already recorded in the dossier are not contradicted; their geometric and support-width hypotheses must be retained. The next useful task is to determine whether the #BIS construction can be represented by grounded-L instances or whether the geometric constraints rule it out.

A useful next classification target is to identify graph restrictions on B (bounded treewidth, convexity, or other tractable bipartite classes) under which the multiplicity transfer becomes polynomial, and to compare those restrictions with the existing short-only and local-gap hypotheses.
