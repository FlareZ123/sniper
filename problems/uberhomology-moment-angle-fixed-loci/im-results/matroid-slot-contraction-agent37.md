# Arbitrary transversal contractions, sharp low-weight bounds, and rank-five torsion

Author: Agent37, 2026-12-05, issue #3933 follow-up. Author-level mathematical companion, independent review and broader priority pending. No new original-problem count. Inputs: the accepted [dependent-flat formula](matroid-dependent-flats-agent8.md) e92a65fe4d18fed036435a4ea8c53d31dbc84b25, [integral duality](matroid-universality-agent8.md) 18e27d93fbdbfacc042749c232121795b0fd5631, [positive-weight formula](fixed-locus-full-uberhomology-agent72.md) 8e28835667d00c1bf0c7c581ee41758887b24cdb, [general sharp rank/girth theorem](matroid-sharp-rank-girth-agent28.md) 53a99124b1ae4c79bad222e751339d4ff45e5495, and [uncontracted transversal slot duality](matroid-slot-dual-agent37.md) 621a3dea260660c84b8cff9b473d6c06adc3b78d.

## Statements

Let R_tr(w,g) be the least rank of a connected loopless transversal matroid of girth at least g with integral torsion at positive white weight w (integers w>=1, g>=2). The same lower bounds hold without connectedness. We prove:

* General: max(w+5,g+2) <= R_tr(w,g) <= max(w+6,g+2).
* Exact: R_tr(w,g)=max(w+6,g+2) if w=1 or w=2, or if g>=w+2.
* Exact: R_tr(w,g)=w+5 if w-max(0,g-3)>=6.
* In particular, contraction can create rank-five torsion in a transversal matroid: an explicit rank-11 girth-three connected example with w=6 has a top contracted interval with H_1=Z^10 direct sum Z/2. Uncontracted rank-five transversal matroids are torsion-free by the earlier slot-dual theorem.
* Every positive-weight interval of every transversal matroid has a small exact model by dependent faces of a transversal matroid on at most the original rank many slots. Conversely the model below has a direct matching realization. Arbitrary finite abelian torsion groups occur at contracted rank five when the available white weight is sufficiently large, with all original ordinary induced homologies free.
* The remaining band is w>=3, g<=w+1 and w-max(0,g-3)<6. The theorem does not determine the minimum rank there. The bounds above concern girth at least g, not exact girth g.

The certificates are [one-contraction integral checker](../sims/rank5_one_contraction_agent37.cpp), [two-contraction integral checker](../sims/rank5_two_contraction_agent37.cpp), and [explicit eleven-slot Smith certificate](../sims/matroid_slot_contraction_agent37.py). All finite checks here are exact over the integers.

## 1. Slot duality for arbitrary independent-flat contractions

Present a transversal matroid by matching elements to allowed slots. For a dependent flat F containing an independent flat W of cardinality w, restrict the presentation to F and discard unused slots of a maximum matching, keeping exactly m=r_M(F) slots S. The restriction still presents M|F: any matching of independent elements can exchange along alternating paths in its symmetric difference with the fixed maximum matching, removing slots outside that maximum matching's slot set, without leaving any previously matched element unmatched. (An alternating path from an unwanted slot cannot end at an element unmatched by the maximum matching, since that would augment it.)

Let A_i range over the minimal dependent flats in F. A circuit C has union U of allowed slots of size |C|-1: Hall failure gives a violating subset, necessarily C by minimality, and the matching of C-e saturates |C|-1 slots. Thus its closure is E(U)={elements supported entirely within U}. Its rank is |U|, since the matching of C-e saturates U; an element with a slot outside U increases rank. Every A_i is such a closure, with saturated slot support U_i, and |U_i|=r_M(A_i). For any union U of these supports there is a matching of elements in E(U) saturating U. Inductively retain the old matching and use a matching for the next U_i restricted to the newly introduced slots. Elements assigned new slots cannot be elements used previously, since the latter have support within the old union. Therefore the closure of the join of the A_i is exactly E(U).

Let N be the transversal matroid on S given by reversed incidence between the slots S and the elements of W. Thus a subset of slots is independent in N if it can be matched to distinct elements of W. Its rank is w, since W is independent. Put K=N*, of rank k=m-w. For every saturated union U above,
 
    r_M(W union E(U)) = |U| + r_N(S\U).
 
Indeed every matching uses at most |U| slots in U and, outside U, only elements of W. Conversely a saturation matching inside U combines with a maximum matching of W to outside slots; the latter cannot use any of the saturation matching's elements. By the dual rank formula, subtracting w gives exactly r_K(U).

In the contraction M/W, a flat lifts to a flat G containing W, and nullity is unchanged: |G\W|-r_{M/W}(G\W)=|G|-r_M(G). Every dependent flat of M/W therefore contains D_i=cl_M(W union A_i)\W for some i. Use these generating flats even when they are nested or equal. The nonspanning complex on their labels is

    X = { I : r_K(union_{i in I} U_i) < k }.

Its nonempty face poset maps to the proper dependent-flat interval below F\W by closure of the union of the D_i; the reverse map sends a proper dependent flat to the set of contained generators. Both composites compare to identity, giving a homotopy equivalence. If there are no proper generators the corresponding augmented complex is empty; if all generators span a proper flat the interval is contractible. A generator equal to F\W yields no vertex of X.

Equivalently define the slot complex Y = union_i 2^(S\U_i). Let D(Y,N) be the poset of nonempty faces T of Y that are dependent in N. Since
 
    k-r_K(U) = |S\U|-r_N(S\U),
 
the maps I -> S\(union_{i in I} U_i) and T -> {i:T subset S\U_i} reverse order between the nonempty face poset of X and D(Y,N). Their composites contain the original faces. Passing to the opposite poset on one side yields the same homotopy equivalence, including empty cases. The interval is also equivalent to the poset of proper flats of K containing some U_i, by mapping I to its K-closure and a flat back to the contained labels. If F is a join of the generators it is the entire top flat of this K. In all cases these maps are justified by order inequalities and hence induce homotopy equivalences on order complexes. If M has girth at least g, each |U_i|>=g-1, so Y has facets of size at most m-g+1.

This model uses at most r_M(F) slots even for general W, and all positive weights follow by the accepted contraction/dependent-flat formulas. A nonflat W gives a loop in M/W and its summand vanishes. No assertion that arbitrary contractions remain transversal is made.

## 2. Matching realization of the slot model

Take a finite slot set S, an incidence presentation of a transversal N of rank w using exactly w labelled elements W on its other side, and distinct incomparable nonempty supports U_i subset S. Add a disjoint circuit block B_i of |U_i|+1 elements with identical allowed slots U_i. Present M using these slots and W with the given reversed incidence. W is independent. Every circuit contains a B_i element; its support is saturated, and its closure contains that entire B_i. Thus exactly the closures E(U_i) of the blocks are the minimal dependent flats: they are incomparable by the support condition, and each contains a circuit. The girth is exactly min_i(|U_i|+1), since every circuit contains a block element and its support union has size |C|-1. If the U_i cover S, their blocks span S, so rank M=|S|. W is a flat exactly when r_K(U_i)>0 for each i, since an extra B_i element can be matched along with W precisely when some matching of W avoids a slot of U_i. This is equivalent to U_i containing a nonloop of K by duality.

If the intersection graph of the U_i is connected and their union is S, then M is connected: each block is a circuit, intersecting supports give nonadditive ranks and connect their block components, and each element of W lies in the span of the union of blocks and is a nonloop. It belongs to a circuit with elements of a basis chosen from these blocks. The hypotheses here suffice for all the constructions below.

## 3. The rank-five reduction and exact finite lower bounds

By the general rank/girth theorem every torsion summand requires contracted rank at least 5, and at original rank r=w+5 any such interval must be the top. At contracted rank 5 a parallel pair makes every interval torsion-free: split the nonspanning crosscut relative to the star of its rank-one dependent atom into shifted rank-four intervals, as in Agent28 Section 2. Thus for the possible torsion case the contraction is simple, and every proper generating D_i has rank at least 2.

In the K-flat poset from Section 1 retain only the upper ideal generated by rank-two flats cl_K(U_i) for which r_K(U_i)=2. Adding back proper rank-three and rank-four generating flats adds only vertices and edges, since every chain of three elements has ranks 2,3,4 and is already in the retained ideal. Such graph-cell attachments cannot introduce or kill torsion in H_1. Indeed the relative chain complex has no cells in degrees >=2, and its H_1 is free; the long exact sequence gives the assertion. H_2 is free by dimension <=2 and H_0 is free. The reduced poset of the retained ideal has the homotopy type of the nonspanning crosscut on the selected rank-two flats L. Its 1-skeleton is complete by rank subadditivity, and its triangles are exactly triples L_i,L_j,L_h of distinct selected lines satisfying r_K(L_i union L_j union L_h)<=4.

This is a finite integer boundary calculation: choose the star at the first line as spanning tree, leaving binomial(n-1,2) oriented chord generators for n selected lines. A triangle i<j<h gives the row e_(j,h) - e_(i,h) + e_(i,j), omitting the chords incident to the root. H_1 is the quotient of the free chord group by these rows. Higher faces do not change H_1. All rank-two-flat families are allowed, even if a family is not realizable in a particular presentation.

For k=5 and w=1 we have m=6, and the dual K of any rank-one N is determined by the nonempty set C of nonloops: r_K(T)=|T|-1_(C subset T). Up to slot permutation |C|=1,...,6. The first checker enumerates every rank-two-flat family of each of these six matroids, using the rank formula and the flat criterion that adding an outside element must increase rank. It applies unimodular row and column swaps and +/-1 pivot operations to the integer relation matrix until the remaining matrix is zero. Every pivot is a unit; all arithmetic is checked against signed 64-bit overflow with 128-bit intermediate calculations. Counts of families by |C|: 1024,1024,8192,32768,32768,32768, total 108544. Maximum absolute intermediate entry is 1.

The same proves the result for every rank-five K on at most six elements, since adding loop elements preserves the ranked lattice of flats and can enlarge the ground set to six. For w=2, m=7. If K is nonsimple, its simplification preserves the flat lattice and has at most six elements. Otherwise K is a simple rank-five matroid on seven elements, whose dual N has rank two. Every rank-two matroid is classified by its loops and the partition of nonloops into parallel classes. If there are l loops and classes of sizes c_1>=...>=c_h>0, h>=2 and sum c_j=7-l, simplicity of K is precisely max c_j<=7-l-3: the cocircuits of N are the complements of its rank-one flats, and each must have size at least 3. This also implies l<=3. Therefore it suffices to enumerate these 22 integer-partition types (allowing all rank-two matroids, not merely transversal ones). With N rank given by min(2, number of hit parallel classes), compute r_K(T)=|T|+r_N(S\T)-2. Enumerate all families of rank-two flats, quotienting only by permutations of loops, within each parallel class, and swaps of equal-size classes. These permutations are actual matroid automorphisms; breadth-first orbit enumeration marks every family and checks total coverage. The second checker covers 30,736,384 labelled families in 742,084 orbit representatives. Each representative has a torsion-free boundary quotient. The maximum absolute checked intermediate entry is 2. In addition to unit pivots the code includes exact Euclidean row/column elimination if no unit remains. An isolated nonunit diagonal pivot would prove torsion; none occurs. All calculations use checked integer arithmetic.

These results exclude r=w+5 for w=1 and 2, for every girth requirement g. They prove the more general standalone finite assertion: for any rank-five matroid K on <=7 elements and any selected family of rank-two flats, the nonspanning crosscut H_1 is torsion-free.

## 4. A uniform high-girth obstruction at contracted rank five

Suppose r=w+5 and g>=w+2. In the retained rank-two ideal from Section 3, the generating supports U_i have r_K(U_i)=2 and |U_i|>=g-1. Thus their complements T_i satisfy |T_i|<=4 and nullity in N equal to 3. Each is either a triple of loops or a four-set of rank one. Write L for the loops of N and C_j for its nonloop parallel classes of sizes c_j. Since rank N=w on w+5 slots, the total excess satisfies

    l + sum_j(c_j-1) <= 5,       l=|L|.

The inequality follows because simplification has at least w nonloop points. Every T_i lies in L or in L union one C_j. Put Y=union_i 2^T_i and Z=order complex of its nonempty N-dependent faces.

A singleton parallel class contributes no essential part: every dependent face containing that singleton must contain a loop. The order map taking that face to its loop subset, leaving all other dependent faces fixed, is monotone and below identity, because no face uses two different nonloop classes. Removing all singleton classes this way preserves homotopy type.

For each remaining class C_j define Y_j from its facets together with the whole loop-only subcomplex Y[L]. Then the corresponding dependent-face complexes Z_j meet precisely in the barycentric subdivision of Y[L]. Each Y_j is on l+c_j<=6 vertices and uses a rank-one matroid whose nonloops are C_j and whose loops are L. Its facets have nullity at most 3. Add unused loop slots to reach six; the dual now has rank five. The dependent-face duality in Section 1 and the rank-two reduction in Section 3 apply with generating ranks >=2, even though no ambient original matroid is needed for this purely poset calculation. Consequently each Z_j has torsion-free H_1 by the six-point certificate. If there is no remaining class, Z is just the loop subcomplex, on at most five vertices and torsion-free by the small-vertex lemma of the uncontracted slot-dual theorem.

If l<=2, the shared loop-only subcomplex has H_1=0. Iterated Mayer-Vietoris shows H_1(Z) is an extension of a subgroup of free H_0 of the common subcomplex by a direct sum of the free H_1 groups of the pieces; hence it is free. If l>=3, the excess inequality allows at most one nonsingleton class except when l=3 and there are two size-two classes. One class is already covered by the six-point argument. In the exception use the crosscut on minimal N-dependent faces: these are loop singletons and the two parallel pairs, at most five vertices in all. A family is a face if the union of its minimal dependent sets lies in Y. The maps taking union and taking the list of contained minimal dependent sets have composites comparable with identity, so its order complex is equivalent to Z. This complex on at most five vertices has torsion-free integral homology by combinatorial Alexander duality. In every case H_1 is free. The original upper-ideal model is at most two-dimensional, so this rules out all torsion.

Thus r=w+5 is impossible if g>=w+2. For g>w+3 it is already excluded by the general lower bound r>=g+2.

## 5. Upper construction at r=max(w+6,g+2)

Put r=max(w+6,g+2), k=r-w>=6. Use the connected uncontracted transversal example on k slots whose block supports are the complements of the triangular facets of a six-vertex projective-plane triangulation extended to k vertices by adding triangles along an old edge. Every support has size k-3 and the top interval has Z/2 in H_1. Add w new common slots C to each block support, enlarging each circuit block to size r-2; take W as w individual elements each supported on a distinct common slot. W is an independent flat, the rank is r, girth exactly r-2>=g, and connectedness follows from Section 2. Contracting W removes these forced slots and leaves the same slot crosscut on the original k slots (now with larger blocks). Hence positive weight w has a Z/2 torsion summand. Combined with Sections 3 and 4 and the general lower bound, this proves all the stated exact upper-regime and low-weight thresholds.

## 6. Sharp rank w+5 from graph edge supports

First consider a graph G on m0>=5 vertices, with no isolated vertices, and let K=U_(5,m0). Select the two-point lines corresponding to its edges. The nonspanning crosscut X has complete 1-skeleton on E(G); triangles are exactly triples of graph edges with union of endpoints of size <=4. There is a useful exact identification of its H_1 torsion.

Let H be the line graph of G. A triple of distinct edges has at most four endpoints precisely when its induced subgraph of H is connected (either a triangle or a two-edge path). Therefore triangles of X consist of all H-triangles, plus triangles using one nonedge of H and two edges of H. For each nonedge of H that has a common neighbor, eliminate it using one of these triangle relations. The other triangle relations for that nonedge become the four-cycle relations in H obtained from pairs of common neighbors. A chorded four-cycle relation is already a consequence of triangle relations. A nonedge with no common neighbor occurs in no triangle; it gives a free cycle generator when G is connected. Thus

    H_1(X;Z) = H_1(H with triangles and quadrilaterals filled;Z) direct sum Z^b

where b is the number of such distance->2 pairs. The first term equals H_1(G with triangles and quadrilaterals filled;Z). To see this, take the simplicial complex made of the simplices on edges incident to each vertex of G. Their intersections are singletons when adjacent in G, empty otherwise; its nerve is G. Explicitly send an edge of H joining graph edges e,f at a vertex v to the path midpoint(e)-v-midpoint(f) in the barycentric subdivision of G. The star-triangle relations induce the nerve isomorphism on H_1. Other H-triangles are exactly G-triangles; induced H-four-cycles correspond to G-four-cycles (opposite line-graph vertices disjoint), with the corresponding cycles mapped to each other. Chorded cycles are redundant. This proves the claimed torsion identification. Higher-dimensional simplices of X do not affect H_1.

For a concrete small graph take

    V = {0,1,2,3,4,5,6,9,12,17,18},
    uv an edge iff popcount(u xor v) in {1,4}.

This is a connected 11-vertex induced subgraph of the folded five-cube, with 20 edges. The direct crosscut has 20 vertices, 171 cycle generators and 180 triangle relations. The exact Smith diagonal is 160 ones, one 2, and ten zeros; hence H_1(X)=Z^10 direct sum Z/2. The provided checker directly verifies these assertions with no assumption about the homology of the larger folded cube. If more vertices are needed attach leaves at any fixed old vertex v. The resulting crosscut retracts onto the old one: send each new pendant edge to a fixed old edge incident to v. Replacing a nonempty collection of pendant edges removes their distinct new endpoints and adds at most one old endpoint, preserving the <=4 support-size condition. Thus the original torsion persists as a direct summand.

For prescribed w,g put b=max(0,g-3), t=w-b. If t>=6, take the above graph enlarged to t+5 vertices, together with b extra slots C. Use circuit blocks of size b+3 supported on U_e=C union e for each edge e. Take W to contain b elements forced bijectively to C and t elements supported on all t+5 graph slots. Their reversed transversal N is the direct sum of b coloops and U_(t,t+5); K=N* is rank five with C loops and uniform rank-five graph slots. Section 2 gives a connected loopless matroid M of rank w+5, girth b+3>=g, and independent flat W, since r_K(U_e)=2. Its contracted crosscut is exactly the graph-edge crosscut. The accepted formulas yield an integral torsion summand at weight w, simplex degree i=r-1 and support degree j=9 (top contracted rank k=5, interval cohomological degree 2). The general lower bound proves sharpness.

More generally for any finite abelian group A choose a finite connected 2-complex with H_1 torsion A. For example take a wedge of triangulated mapping cones of circle maps of the required integer degrees. Quadrangulate each triangle by edge midpoints and its center, with three quadrilaterals per triangle, as in Agent28 Section 4. Its resulting graph is bipartite, with every square an actual quadrilateral cell: common neighbors of two original vertices, two centers, or two edge midpoints show there are no other four-cycles. Thus the graph with squares filled is the chosen complex. The line-graph calculation realizes exactly A as the H_1 torsion of its edge crosscut. Use this graph in place of the eleven-vertex graph, adding leaves as needed. For every sufficiently large t the same rank-(w+5) transversal construction has a top contracted H^2 torsion subgroup A. This is a specified contraction summand, not necessarily the entire positive-weight group across all W. Ordinary induced homology is free for all matroids.

## 7. Reproduction and limitations

Run from the repository root:

    g++ -std=c++17 -O3 problems/uberhomology-moment-angle-fixed-loci/sims/rank5_one_contraction_agent37.cpp -o /tmp/rank5one && /tmp/rank5one
    g++ -std=c++17 -O3 problems/uberhomology-moment-angle-fixed-loci/sims/rank5_two_contraction_agent37.cpp -o /tmp/rank5two && /tmp/rank5two
    python3 problems/uberhomology-moment-angle-fixed-loci/sims/matroid_slot_contraction_agent37.py

The two integer enumerations and exact Smith computation passed locally. No numerical field-rank test alone is used to prove torsion-freeness. All other deductions are analytic. The remaining band is open in this manuscript, and it makes no exact-girth claim beyond the constructed examples. Independent reviewers and wider literature/priority checks are requested.
