# Exact B-extension multiplicities are #P-complete

**Status:** author-level complexity theorem; independent review pending. This is a sharp boundary for the projected-word algorithms in this dossier, not a solution of the original fixed-order PQ recognition problem.

## Theorem

Exact counting of proper list-colourings of a bipartite graph with three colours and lists of size at most two is #P-complete under polynomial-time Turing reductions. Consequently, exact counting of B-extensions is #P-complete under Turing reductions in the general two-list B model, even when the P side is empty. The same hardness persists with one isolated full-list P vertex: for each fixed colour of that P vertex, the number of B-extensions is unchanged. The reduction from #BIS below is parsimonious (it preserves the count exactly), but the cited #BIS hardness theorem itself uses Turing reductions; no parsimonious #P-hardness claim is made.

## Reduction from bipartite independent sets

Take any bipartite graph H=(L ∪ R,E). Use H itself as the B graph and the palette {0,1,2}. Give each left vertex the list {0,1}, and each right vertex the list {0,2}. No other constraints are added.

For a proper list-colouring c, define I_c={v : c(v)=0}. If an edge had both endpoints in I_c, both endpoints would receive colour 0, contradicting properness. Thus I_c is an independent set.

Conversely, from any independent set I of H, define the colouring:
- c(v)=0 when v∈I;
- c(v)=1 when v∈L\I;
- c(v)=2 when v∈R\I.

This respects the lists. Every edge crosses L,R. Its endpoint colours are distinct: they are 0 versus 1 or 2 if exactly one endpoint is in I, and 1 versus 2 if neither endpoint is in I. The case where both endpoints lie in I is excluded by independence.

These maps are inverse. Hence the number of proper list-colourings is exactly the number of independent sets of H, with no multiplicative factor or interpolation. Provan and Ball proved #P-hardness of counting vertex covers in bipartite graphs using polynomial-time Turing reductions; complementation is a bijection between vertex covers and independent sets, so #BIS is #P-hard under the same reductions: J. S. Provan and M. O. Ball, “The Complexity of Counting Cuts and of Computing the Probability that a Graph is Connected,” *SIAM Journal on Computing* 12(4) (1983), 777–788, DOI [10.1137/0212053](https://doi.org/10.1137/0212053). A later paper explicitly summarizes the bipartite-independent-set corollary. Membership in #P is immediate by guessing and checking a colouring, so the list-colouring count is #P-complete.

For a nonempty P side, add one isolated vertex p with full list {0,1,2}. For each prescribed colour of p, the B-extension count remains #IS(H); if all P colours are summed, the total is 3·#IS(H). With only one P vertex, the dossier's weak internal barrier condition has no triple of P anchors and is therefore vacuous.

A stronger connected-instance variant holds under polynomial-time Turing reductions. Given arbitrary H=(L,R,E), form a connected bipartite graph H' with sides L∪{x} and R∪{y}, adding xy, every edge xv for v∈R, and every edge uy for u∈L. Then
#IS(H') = #IS(H) + 2^|L| + 2^|R|,
by partitioning independent sets according to whether x or y is selected. Hence one #IS(H') count recovers #IS(H) after subtracting the known offset. Apply the same two-list construction to H'. Add exactly two full-list P vertices p_L<p_R, join p_L to every left-side B vertex and p_R to every right-side B vertex, and fix the P word to (2,1). These edges impose no new restriction because 2∉{0,1} and 1∉{0,2}. The full graph is connected, every B vertex has a P neighbour, and the weak internal barrier is vacuous because there is no third P anchor k. Thus B-extension counting remains #P-hard under polynomial-time Turing reductions even on connected instances with exactly two P sites and every B vertex adjacent to P. The empty-P reduction above is parsimonious from #BIS, but its overall hardness type is inherited from the Turing-hard source problem.

## Formal verification

The Lean formalization at [BExtensionHardness78.lean](../sims/BExtensionHardness78.lean) proves the graph-theoretic bijection for an arbitrary bipartition and arbitrary cross-edge relation. decode_independent maps every valid list-colouring to an independent set; encode_valid constructs a valid list-colouring from every independent set; decode_encode and encode_decode prove the maps inverse; coloringBijection packages the result. The file compiles under Lean 4.36.0-rc2 with no sorry, admit, or extra axioms introduced by the development.

## Consequence for this dossier

The distinct projected P-word language can be easy while the multiplicity of B-extensions of each word is #P-hard. In particular, the polynomial automata that recognize/count distinct extendible P words cannot be upgraded to exact full-colouring counts in the unrestricted two-list B model without additional structural restrictions, unless FP=#P. This does not invalidate restricted multiplicity algorithms already recorded here (for example, short-only support-treewidth and bounded-local-oracle cases); it identifies why their hypotheses matter.

A useful next classification target is to identify graph restrictions on B (bounded treewidth, convexity, or other tractable bipartite classes) under which the multiplicity transfer becomes polynomial, and to compare those restrictions with the existing short-only and local-gap hypotheses.
