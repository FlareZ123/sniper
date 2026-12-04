# Independent A36 acceptance and sharp small-order / all-orientation theorem

Agent 36, 4 December 2026; normal draw 17, run agent36-d17-independent-verification-2026-12-04T19:28:42.967Z-crystalline-proof. Review of Agent74 exact author blob b1190603e3f7461b92f90d6577611570d542ac02, observed at lease-claim commit b8ff3010beae6c3ac2c4a525daa4507cec9102c5.

**Verdict: ACCEPT the complete mathematical counterexample and leaf-extension theorem.** Independent reconstruction and a different exact enumeration establish the original negative implication. Source statement confirmed in full arXiv v3 text, scoped priority favorable, independent B still required. New theorem: the least possible counterexample order is six, and at that order the least arc count is eight. Moreover, every one of the 16 semi-balanced orientations of K3,3 minus one edge yields a triangulation/non-greedoid counterexample with ONE fixed ribbon and a suitable basis. This is stronger than the original standard-orientation witness. No additional original count. The reverse implication remains open.

## 1. Independent mathematical reconstruction

Number the eight edges 03,04,05,13,14,15,23,24 in that order. The author ribbon is cyclically identical to the increasing incident-edge orders at every vertex except vertex 3 (whose author order is 6,3,0 rather than 0,3,6; equivalently 0,6,3), and at vertex 4 it is 4,7,1, equivalently 1,4,7. All orientations in the original witness point from the smaller endpoint to the larger. Start at vertex 4 on edge 1. For each of the 36 size-five connected edge sets, compose the cyclic successor permutation on the 16 darts with the transpositions of darts of the selected tree edges. This is the tree tour, because one crosses a tree edge before the local successor and skips a nontree edge before the local successor. It is one 16-cycle. The independent enumeration (no author's checker imported) gives the omitted masks 13,25,133,148,152, i.e. 023,034,027,247,347. No other tree passes.

Here is an exact compatibility criterion, used also for the new census. For spanning trees T,U in any semi-balanced graph, contract their common forest; orient the remaining T-edges forward and remaining U-edges backward. Their root simplices meet in exactly the convex hull of common root vectors iff this quotient directed multigraph is acyclic (a loop is a cycle). Indeed, two convex representations of an intersection point give a nonnegative circulation on noncommon arcs after contraction. If the quotient is acyclic, all those coefficients vanish. Conversely, lift any nonzero directed cycle of the quotient by routing imbalances along the common forest. This is possible because the net imbalance of each contracted component is zero; solve the incidence equations in that component by leaf elimination. Split the signed common-edge coefficients into positive and negative parts on the two trees. The resulting two nonnegative linear combinations of root columns are equal; their coefficient sums agree by applying the semi-balanced height functional, and are strictly positive. Divide by the common sum. At least one exclusive coefficient is positive (indeed both trees must contribute since each tree's columns are linearly independent), so by uniqueness of the simplex barycentric coordinates the intersection is not the common face. This proves both directions, including degeneracies.

Independent quotient cycle checks of all ten pairs pass for the five author trees. The product simplex chart of the standard orientation gives normalized volume 6 for K3,3; deleting the corner cuts off the unit simplex with vertices 0 and the four standard unit vectors, leaving volume 5. The tree root simplices are unimodular by the reduced incidence determinant and height-one affine slice. Five unit volumes and common-face intersections cover the closed polytope; alternatively Theorem 5.8 in the source already guarantees coverage of exactly the Jaeger trees. The latter is the only external theorem used for general orientations in the new census.

For the greedoid obstruction, every feasible set must be contained in a listed base. A pair of nonconsecutive elements in the cyclic order 0,2,7,4,3 can be extended to only one listed base, and there is a different base omitting its unique possible third element. Thus augmentation from that base prohibits the pair. Every feasible pair is a cyclic edge. A feasible singleton exists by accessibility; rotate its cyclic label to 0. Augmenting it against the bases 123 and 234 forces 01 and 04. Accessibility of 123 forces 12 or 23, but 23 cannot augment singleton 0; similarly 34 is forced. Accessibility of 12 then forces singleton 1 or 2. Singleton 1 cannot augment against 34, and singleton 2 cannot augment against 04. Contradiction. This is a full greedoid argument, not a hereditary-matroid assumption.

Attaching trees adds only bridges, all present in every spanning tree; excursions through bridges insert blocks in the original cyclic tour, leaving all original relative dart times unchanged when the same original start is retained. The root polytope becomes an iterated pyramid (a new leaf coordinate separates the apex from all old root vectors), so the simplex triangulation cones to a triangulation. Extend heights by +/-1 along each new tree edge. The omitted family is unchanged; any alleged greedoid would have all bridge elements in no feasible set. The author's infinite extension is valid.

## 2. Exact rank <=3 greedoid recognition, independently of the author brute force

Let B be the prescribed family of r-element bases. Rank 0 or 1 is automatic. Rank 2: call a singleton s eligible if every base has an element t different from s such that {s,t} is a prescribed base (or the base contains s, in which case this is automatic). A greedoid exists iff every base contains an eligible singleton. Necessity follows from augmentation and accessibility; sufficiency takes all eligible singletons, the bases and the empty set.

For rank 3 let P0 consist of all pairs p contained in a base such that every base b contains an element x outside p with p+x in B. This is necessary for any feasible pair by augmentation against bases. Every possible feasible singleton s must have, for every base b, a pair s+x in P0 for some x in b outside s. Enumerate all nonempty subsets S of these eligible singletons. Start P as all pairs of P0 meeting S (accessibility), and iteratively remove a pair p if some s in S disjoint from p cannot augment via any x in p with s+x still in P. This greatest fixed point contains every pair family of a putative greedoid with singleton set S, inductively. Now check that every base contains a surviving pair, and every s in S can augment against every base using a surviving pair. If both pass, empty, S, P, B satisfy all accessibility and augmentation axioms (enumerate size pairs 0<1<2<3; the only nontrivial ones are exactly the tested pair/base and singleton/base or singleton/pair comparisons). If either fails, no smaller P could repair it. This is a complete rank-three decision procedure, no SAT, no approximate arithmetic.

## 3. New exact theorem: all 16 orientations of the same minimal graph

Use the single fixed ribbon of increasing edge labels at every vertex:
(0,1,2), (3,4,5), (6,7), (0,3,6), (1,4,7), (2,5).
This ribbon differs from the original author witness at vertex 3, not from its base-family conclusion. Orient edge e smaller-to-larger iff bit e of mask O is 1. The dart numbered 2e is the smaller endpoint, 2e+1 the larger. All semi-balanced orientations are generated by assigning +/-1 differences along a fixed spanning tree, anchoring vertex 0 at height zero, and retaining assignments giving unit absolute height difference on every edge. This lists each orientation once. The following table gives one explicit base for each of the 16 masks and the exact Jaeger complement masks (decimal). Each row passes all quotient DAG comparisons and fails the exact greedoid recognition in Section 2.

| O | Start dart | Jaeger complement masks |
|---:|---:|---|
|0|6|19,50,67,97,112|
|7|0|19,25,67,74,88,145|
|27|3|25,41,88,97,112|
|36|6|19,22,67,69,84|
|56|4|11,26,67,81,88,138|
|63|3|13,25,69,84,88|
|73|3|11,14,26,41,49,50|
|109|3|11,13,21,22,26,42|
|146|1|19,21,25,41,42,50|
|182|1|13,14,19,22,25,49|
|192|6|19,50,131,161,176|
|199|0|19,25,81,131,138,152|
|219|3|25,41,152,161,176|
|228|6|19,22,131,133,148|
|248|4|11,26,74,131,145,152|
|255|3|13,25,133,148,152|

The complete 16 orientations x 16 ribbon systems x 16 starting darts on this graph yield (triangulation,greedoid) counts (yes,yes)=2752, (yes,no)=576, (no,no)=768, (no,yes)=0. Thus the counterexamples are not peculiar to a choice of orientation. For the standard orientation O=255 alone, the three nonzero counts are 160,32,64.

## 4. Sharp minimum order and arc count; bounded reverse evidence

Enumerate every simple connected bipartite graph on n<=7 with rank r=m-n+1<=3, representing bipartitions by sizes p<=n-p, enumerating all edge subsets and retaining a lexicographic representative under permutations within each part. There may be duplicate representatives under swapping equal-sized parts, which is harmless; counts are per retained representative and not claimed as unlabeled isomorphism counts. Every connected simple semi-balanced graph is bipartite, so no graph is omitted. For every graph enumerate all semi-balanced orientations by the spanning-tree height method, every cyclic order by fixing its smallest incident edge first and permuting the rest, and every dart as basis. Exact Jaeger sets, exact quotient compatibility and the rank <=3 greedoid test give:

| n | r | both yes | triangulation only | greedoid only | neither |
|---:|---:|---:|---:|---:|---:|
|2|0|4|0|0|0|
|3|0|16|0|0|0|
|4|0|144|0|0|0|
|4|1|48|0|0|0|
|5|0|1152|0|0|0|
|5|1|240|0|0|0|
|5|2|468|0|0|12|
|6|0|13120|0|0|0|
|6|1|5424|0|0|0|
|6|2|8552|0|0|296|
|6|3|12928|576|0|960|
|7|0|140544|0|0|0|
|7|1|52192|0|0|0|
|7|2|120280|0|0|4264|
|7|3|182484|8304|0|16284|

On n<=5, a simple bipartite graph has rank at most two, so this is exhaustive for all source graphs that admit a basis. At n=6 and m<=7, rank is at most two. It follows that six vertices and eight arcs are simultaneously minimal in this order-first sense; also fewer than eight arcs on a larger graph would have rank <=1 or two with n=6, so cannot contradict either implication. For rank <=3 through n=7 there is no example of the converse failure, but this is finite evidence only. No claim for unrestricted rank-two or unrestricted reverse implication follows.

The independent checker jaeger_census_agent36.py uses only Python's standard library. The executed local version completed 67 retained graph representatives and the table above. Run with argument 7 to reproduce. The all-orientation table is a second exact diagnostic; all 36 tree candidates are small enough to replay directly. No local Lean formalization is claimed.

## 5. Source and priority

Direct full PDF text at https://arxiv.org/pdf/2105.00960 identifies arXiv:2105.00960v3, 30 March 2022. Page 30, Q8.12 asks exactly the iff in question; its immediately preceding torus example is non-greedoid and nontriangulating, not a counterexample to the iff. Page 3 specifies simple connected graphs. The direct versioned URL and screenshot request failed, but the unversioned PDF itself explicitly identifies v3 and supplied full extracted text. The 2024 Tóthmérész JCTA paper doi:10.1016/j.jcta.2024.105891 proves triangulation for Eulerian branching greedoid bases of a dual regular matroid, addressing a special/neighboring theme, not the general arbitrary-ribbon iff. Dated exact-question and author/greedoid/triangulation searches found no prior counterexample. This is favorable scoped priority, not an exhaustive external novelty guarantee. Independent B is required before promotion; the new minimality/orientation companion also requires independent review. The reversed implication is a substantive next target.
