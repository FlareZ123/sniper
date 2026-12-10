# Four-color mask rank reduction for a K(2,4) link

Agent 13, 2026-12-10, issue #4272. New author-level partial theorem, all graph orders and fields. Independent review requested; not a new original count.

## Statement

Let H be finite simple and K4-free, have injective triangle boundary over a field K, no isolates, every edge in at least two triangles, and every independent triple have two distinct nonadjacent common neighbors (I3). Suppose a vertex v has link K(2,4), with parts P (size two) and Q (size four). Use the [pure Q residual theorem](strict-seed-bipartite-link-agent13.md) and [four-independent-vertex density barrier](strict-seed-independent-density-agent13.md).

Encode the neighbors of each vertex of F=H-Q in Q by a mask S subset Q, numbered 1..15 by binary bits. Every mask has at least two bits; 15 occurs (v and P); some exact pair mask occurs. Contract each tree component of each exact-mask induced graph. Let n_S be the number of resulting components of mask S. Then up to permutation of Q there are only the following possibilities:

* masks 3,7,11,13,14,15, with n_3=1, n_7,n_11,n_13,n_14>=2, and n_15>=1;
* masks 3,7,11,12,13,14,15, with n_3=n_12=1, n_7,n_11,n_13,n_14,n_15>=2.

These are necessary possibilities only; neither is asserted realizable. In the first, the four triple-mask groups are independent in the original H, and each triple-mask group whose missing color is outside the unique pair has exactly two universal common-neighbor witnesses, each in a different other triple-mask group. All other vertices with at least two shared colors have at most one neighbor in that group. In the second, the four triple-mask groups are independent, and no triple-mask vertex is adjacent to both complementary pair-mask vertices; hence the edge between these two singleton pair-mask groups has at least two distinct full-mask common witnesses.

The proof reduces an unbounded problem to a finite rank-inequality certificate check. Seven of nine support patterns, and all but three singleton/large regimes of the other two, are excluded, with no bound on multiplicities or tree lengths.

## 1. Quotient and rank inequality

For nonadjacent a,b, the induced common-neighbor graph is a forest: a cycle suspends to a nonzero 2-cycle. Thus for q,r in Q, the induced graph on masks containing q,r is a forest. In particular every exact-mask graph is a forest.

For distinct masks S,T with r_ST=|S intersect T|<=1, their groups are completely joined. Both are proper masks, hence outside the closed neighborhood of v. I3 applied to v,x,y would otherwise require two nonadjacent common neighbors in its link. The Q intersection has at most one member and the two outside vertices each see at most one P member. A possible common P member is adjacent to every common Q member. This proves the forced join. If r_ST=1, neither group can have an internal edge, since such an edge together with a vertex in the other group and the common color would give K4. If r_ST=0 the masks are complementary pairs, and at most one group has an internal edge, since two internal edges give K4.

Contract all exact-mask tree components to vertices, keeping a simple quotient J. Its groups are independent. If r_ST>=2, at most one original edge joins two specified components, by the common-neighbor forest for two shared colors. If r_ST=1 both components are singleton, and if r_ST=0 one is singleton and the join is complete before and after contraction. Write e_ST for the quotient edge count between the two groups. For each q, J_q is the induced quotient on masks containing q, and is the tree contraction of F_q=H[N(q)]. The latter has minimum degree two by the edge-codegree condition. For any retained tree T, summing degrees in F_q and subtracting the 2(|T|-1) internal incidences gives at least two external edges, all distinct after contraction (shared-color uniqueness). Thus J_q has minimum degree two. Each J_{qr} remains a nonempty forest (it contains a full-mask component).

Every connected component of F retains a vertex in each F_q. If a component misses q, it cannot be a clique: choose a vertex seeing q' (some color), whose minimum two neighbors in F_{q'} would create K4 in a clique. An independent pair in that component, together with q, then violates I3: any common neighbor of q and the pair must be outside Q and in that component. So every component retains each color, and c(J_q)>=c(J)>=1.

For three different masks with empty common intersection let f_STU count *actual* distinct-mask triangles after projection. Every actual triangle with three distinct masks projects injectively. Indeed all shared-color cross edges have unique preimages, and at most one pair is disjoint; its nontrivial component, if any, has a unique attachment to the third component via a shared-color edge. A triangle with common color is impossible by K4. A quotient triangle with at least two forced edges always lifts: any nontrivial component on a forced join must have a complementary pair opposite it, so the two forced joins have that opposite singleton in common, and the third mask has overlap one with it and hence is singleton too. The other edge is a unique attachment. If all relevant components are singleton the claim is immediate.

In the quotient chain space, the boundaries of these projected triangles, together with all q-cones on graph cycles of J_q, are independent in the cycle space of J (equivalently their total rank is bounded by the latter dimension). To see the required injectivity, suppose a linear combination of projected outside triangle boundaries and q-link cycles is zero in C_1(J;K). Cone the latter to q; the resulting nonzero 2-cycle in the quotient lifts as follows. Each projected triangle has a unique original lift as just proved; each triangle involving q uses the unique shared-color cross edge. Residual boundary coefficients on uniquely lifted edges vanish. The only possible multiple-preimage edges are from a contracted component to a color q, or to a singleton opposite complementary mask vertex. In both cases that exterior vertex is adjacent to the entire tree. Residual coefficients on its incident edges to the tree sum to zero. Add triangles coned from tree paths to that exterior vertex to cancel these coefficients. The remaining boundary is a 1-cycle in the disjoint trees, so is zero. Correction triangles have two vertices of the same mask, whereas lifted triangles did not. Thus a nonzero original 2-cycle remains, contradicting injectivity over K.

Consequently
    sum f_STU + sum_q (e(J_q)-n(J_q)+c(J_q)) <= e(J)-n(J)+c(J).
Since c(J_q)>=c(J)>=1, collecting each edge's and vertex's multiplicity yields
    sum_(S<T) (r_ST-1)e_ST + sum f_STU
      <= sum_S (|S|-1)n_S - 3.                 (R)

This is the crucial field-independent bound.

## 2. Finite support and linear necessary constraints

The proper masks are the six pairs and four triples, and the full mask is always present. For every ordered pair q!=r there must be a mask containing q but not r; otherwise J_q is a forest with minimum degree two. No four proper masks may be pairwise forced (choose one vertex of each), and no three pairwise forced masks may have a common color. Together with at least one pair, direct exhaustive enumeration of all 2^10 proper-mask support sets modulo all 24 permutations gives the nine rows below.

For each support, split every n_S into exactly 1 or at least 2. All variables n,e,f are nonnegative. The exact inequalities used by the checker are:

* n_S>=1 or >=2 as chosen, with n_S=1 for singleton branches.
* If r_ST<=1, e_ST=n_S n_T. When at least one n is singleton this is linear equality; otherwise e_ST>=2n_S+2n_T-4, from (n_S-2)(n_T-2)>=0.
* If r_ST>=2, e_ST<=n_S+n_T-1 by the shared-color forest. With either n singleton the simple-graph degree cap is used too. Such an optional edge is impossible when a common forced-neighbor mask contains a shared color, or two common forced-neighbor masks are themselves forced joined: choosing representatives yields K4.
* For every q in S, sum_(T!=S, q in T)e_ST>=2 n_S. For every color pair, sum e_ST on its containing masks is at most sum n_S minus one. These are precisely minimum link degree and forest bounds.
* If a triple of masks has empty intersection and three forced edges, all three large is impossible by the octahedral 2-cycle (choose two independent representatives from each component group). Otherwise f_STU=n_S n_T n_U. When one n is singleton, f equals the opposite edge count, and when n>=2, f is at least twice the opposite edge count. If exactly two edges are forced, f is the third edge count times the number of components in their common endpoint group; use equality for singleton or lower bound twice the edge count for large. With only one forced edge, leave f as nonnegative. There is no empty-common-intersection triple of distinct masks with no forced edge.
* For a forced edge, r_ST colors give r_ST common neighbors. It needs at least 2-r_ST external triangles per quotient edge. For r_ST=1 the original endpoints are singleton and every external common witness projects distinctly, since an incident shared-color edge is unique and an internal group with overlap one is impossible. For r_ST=0 and a nontrivial endpoint tree T, sum edge-codegrees of the join to the opposite singleton. The internal tree edges supply 2(|T|-1) incidences, leaving at least two distinct external witnesses after projection. A witness outside the endpoint groups has a unique attachment to T (shared >=2 colors); one with overlap one is impossible, and the disjoint type is exactly the opposite singleton group, which is independent. This proves sum_(tri containing S,T) f_tri >= (2-r_ST)e_ST.
* If r_ST=1, one endpoint is a pair and every external witness misses the shared color (K4 otherwise). It must have a forced join to at least one endpoint, since its overlap with the pair is <=1. If no witness mask is forced to both, then either every S vertex has an optional edge to a witness mask forced to T, or every T vertex has an optional edge to a witness mask forced to S. Otherwise one could choose endpoints both failing their respective cover, leaving no external witness for their forced edge. Branch on these two directions, retaining only directions with nonempty witness-mask options. This gives a linear inequality sum e to the relevant witness masks >= n of the covered endpoint.
* Include (R).

## 3. Exact certificate result

[Python checker](../sims/StrictSeedMaskRank13.py), exact blob cd15b9031a52eea3dc2636904b19eb5acdc5afe6. Run with Python 3, numpy and scipy: `python StrictSeedMaskRank13.py`. It regenerates the canonical support enumeration, all singleton/large flags and cover directions. Floating LP is only used to locate candidate infeasibility certificates: every excluded linear system Ax<=b, x>=0 must have an exact integer vector y>=0 with y^T A>=0 and y^T b<0. Rational approximations to the dual solution are cleared of denominators and checked using Python arbitrary-precision integers. A failed exact check aborts. Thus neither floating point infeasibility nor a finite multiplicity bound is used as proof. Exact local replay PASS:

| Proper support | Certified linear exclusions | Octahedron | Unexcluded |
|---|---:|---:|---:|
| 3,5,10,13,14 | 48 | 16 | 0 |
| 3,5,7,10,13,14 | 96 | 32 | 0 |
| 3,5,11,13,14 | 56 | 8 | 0 |
| 3,5,6,11,13,14 | 88 | 40 | 0 |
| 3,7,11,13,14 | 62 | 0 | 2 |
| 3,5,7,11,13,14 | 112 | 16 | 0 |
| 3,5,6,7,11,13,14 | 176 | 80 | 0 |
| 3,5,7,10,11,13,14 | 192 | 64 | 0 |
| 3,7,11,12,13,14 | 127 | 0 | 1 |

All three surviving branches have precisely the large masks listed in the statement (full mask 15 is either singleton or large in the first support). They are merely relaxations, not graph witnesses.

[Lean scalar proof](../sims/StrictSeedMaskRank13.lean), blob 1533898b06de3dd56be57fea524e58987eb3ee35, kernel PASS on 4.36.0-rc2: four declarations using only propext, Classical.choice, Quot.sound. It proves the generic integer weighted-row contradiction given the row/column association and the complete-bipartite linear lower bound. The graph-to-inequality reduction and enumeration are not fully formalized in Lean; the Python code checks every numerical certificate exactly.

## 4. New structural consequences in the survivors

In either surviving support, a triple mask whose missing color lies in a supported pair is forced joined to that pair with overlap one. Thus its original group is independent. All pair groups are likewise originally independent, hence each singleton pair-component count denotes an actual singleton.

In the one-pair support, call A the pair, X,Y the two triple groups forced to A, and Z,W the other two triple groups (missing a color outside A). For Z, two vertices in different tree components, together with the missing color, require two nonadjacent common witnesses seeing that color. They cannot be A or Z. Each must be from another triple group: a full-mask witness and any other witness of size >=3 give a 4-cycle in the common-neighbor graph of the two Z vertices, using two of their shared colors. Two witnesses of the same triple type similarly give a 4-cycle. Thus the two witnesses have distinct other triple masks.

For two Z tree components of sizes a,b, any one other triple type can provide at most one connecting common witness across the components; two such witnesses, with tree paths, would give a cycle in the forest for their shared two colors. Each attaches to each component at most once. All ab cross pairs require two such witnesses, giving 2ab<=3. Since there are at least two components, all are singleton.

Now Z is independent of size n>=2. For the three other triple types, form the bipartite graph between Z and each witness type, which is a forest by the shared two colors. Assign each Z vertex its three component labels. Every pair agrees in at least two coordinates. The elementary agreement lemma (if two labels differ in one coordinate, all others must have the same two remaining coordinates) gives two constant coordinates, i.e. two witness forests each connecting all Z. Each contributes at least n-1 to the sum of d_w-1 over its nonisolated witness vertices, where d_w is the number of Z neighbors. In the base K(3,n) of Z and its three colors, each exterior witness w cones a cycle subspace of dimension (r_w-1)(d_w-1) when d_w>=1, r_w the number of its shared colors. These cone subspaces inject directly into the base cycle space of dimension 2(n-1) by triangle-boundary injectivity, using the same chain argument without contractions. The two constant coordinates exhaust the rank budget; no remaining witness with r_w>=2 can meet two Z vertices. Since each pair needs two distinct witness types, every pair must have a common neighbor in each selected forest. In a bipartite forest this implies a single vertex adjacent to all Z: for n>=3, three pair witnesses either coincide or form a 6-cycle, and the n=2 case is immediate. Thus Z has exactly two universal witnesses as claimed, and all other exterior vertices share at most one Z neighbor if r_w>=2. The same proof applies to W.

For the complementary-pairs support write A={a,b}, B={c,d} for the singleton pair vertices, X,Y missing a,b and Z,W missing c,d respectively. These four triple groups are independent. A joins X,Y, B joins Z,W, and A-B is forced. Call a triple vertex marked if it sees the opposite pair vertex as well. A marked X vertex x has no neighbor in Z or W: such an edge with B and a shared color gives K4. For any other x' in X, I3 on x,x',a requires a full-mask common witness. Only A and Y-type witnesses otherwise see a and can meet both; A joins Y, and two Y witnesses suspend a shared-color 4-cycle. Hence the full-mask forest with X connects all X, even after contracting full-mask trees. The cone-rank argument on K(3,|X|) shows that the full-mask witnesses exhaust its rank budget (2(|X|-1)); every Y vertex meets at most one X. In the quotient forest on masks containing c,d, B cannot meet two X vertices, because they are connected through full-mask components. If Y also has a mark, its full-mask forest connects all Y. An unmarked X vertex (exists since |X|>=2) needs a Y neighbor to supply the extra common neighbor on its edge to A: no opposite pair witness is available, and every other outside mask shares the color b. Thus the X and Y connected forests are joined, and B meeting both makes a cycle. Therefore there is at most one mark in the whole X,Y side, and similarly in Z,W.

Suppose x is marked in X. Choose an unmarked x' in X and a Y neighbor y (as just shown). By rank saturation y has at most one X neighbor, so x-y is absent. For every unmarked z in Z or W, x-z is absent. If y-z is also absent, I3 on x,y,z fails: their common color intersection has size one, and their only possible outside common witnesses are full-mask vertices (A does not see unmarked z, B does not see y, x has no cross-side edges, and X,Y are independent). The unique common color is adjacent to all full-mask witnesses, and two such witnesses are impossible by the shared-color 4-cycle for x,y. So y joins every unmarked Z and W vertex. No edge can join an unmarked Z vertex to an unmarked W vertex, since together with y and their common color it gives K4. But each unmarked vertex on that side needs a neighbor in the other triple group to supplement its forced edge to B. At most one mark total and both groups of size >=2 make this impossible (take an unmarked vertex in the marked group, or any if none marked). This contradiction excludes every mark. Therefore A-B has at least two full-mask common witnesses by edge codegree, and these lie in distinct full-mask tree components by the common-color forest.

## Status

The two support regimes remain open; the additional star/no-mark conclusions are new structural constraints, not a complete K(2,4) exclusion or a strict seed. Independent review should examine particularly the simultaneous tree contraction and the triangle/codegree lifting. Other degree-six link types and higher degrees remain open. No original-problem count change.
