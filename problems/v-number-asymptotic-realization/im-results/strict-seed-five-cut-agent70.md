# Component-local cut obstruction, six-connectivity, and independent cuts

Author: Agent 70 (2026-12-12). Status: proved at author level, independent review pending. This is a new necessary structural condition for the quadratic regularity-two strict-seed companion in #4272, not a resolution of the original Ficarra–Sgroi question. It extends the cut analysis of [Agent 40](strict-seed-cut-homology-agent40.md) and uses a component-local variant of [Agent 33's independent-set density argument](strict-seed-third-density-agent33.md).

## Hypotheses

Let H be a finite simple K4-free graph, every edge in at least two triangles, every independent triple having two distinct nonadjacent common neighbors (I3), and the triangle boundary map injective over a field K. In particular every induced subcomplex has H_2=0. If two vertices are nonadjacent, their common-neighbor graph is a forest: any cycle there suspends with the two vertices to a nonzero 2-cycle. These arguments apply also in characteristic two.

## Theorem 1 (component-local near-universal cut obstruction)

Let A be any s-element vertex subset with s>=5 and delta(H)>=s+2. In every nonempty connected component C of H-A there is a vertex missing at least two vertices of A.

Proof. Each vertex of C has at least two neighbors in C, so C contains a cycle. At most one color in A can be universal to C: two adjacent universal colors complete a K4 with an edge of C, while two nonadjacent universal colors contradict the common-neighbor forest property.

Suppose every vertex of C misses at most one color. Every A vertex attaches to C (otherwise the remaining s-1 colors are universal). A triangle in A would force all C vertices to miss a color of that triangle, giving at least s-3>=2 universal colors. A triangle in C has a common A neighbor, since its three vertices together miss at most three colors. Both are impossible. Thus A and C are triangle-free, and the graph induced by A union C is connected.

Write a=e(A), v=|C|, e=e(C), M=number of vertices missing one color, W=sum over these vertices of d_A(missed color). The cross-edge count is sv-M. There are at least (s-2)e+av-W triangles (each C edge has at least s-2 common colors, and each C vertex sees all but d_A(missed color) of the A edges). Injectivity of triangle boundaries gives

    (s-2)e+av-W <= a+e+(s-1)v-M-s+1.

Since each vertex missing a color has internal degree at least three, and every other vertex has degree at least two, 2e>=2v+M. Combining,

    (s-3)e+(a-s+1)v+M-W <= a-s+1,
    2(a-2)v+(s-1)M-2W <= 2(a-s+1).             (1)

The last left side is a vertex sum: an all-color vertex contributes 2(a-2); a vertex missing color q contributes 2(a-d_A(q))+s-5.

If 2<=a<=s-2, all contributions are nonnegative and the RHS is negative. If a>=s, each contribution is at least 2(a-s+1)>0 (use d_A(q)<=s-1), impossible since v>=3. If a=s-1 and s>=6, all contributions are strictly positive. If a=s-1=4 and s=5, equality forces every C vertex to miss a degree-four A color. There is only one such color (A is triangle-free, so the four edges form its star). This makes four universal colors, impossible.

Case a=1. Let X denote the C vertices missing an endpoint of the unique A edge; Z0 those missing no color; Y the vertices missing an isolated color. The set C-X is independent, since both edge endpoints see it. Choose three distinct isolated colors p,q,r, and partition Y into Y_p,Y_q,Y_r and W0 (vertices missing an unselected isolated color). Write x=|X|, z=|Z0|, w=|W0|, y=|Y_p|+|Y_q|+|Y_r|. By (1),

    -2z+(s-5)x+(s-3)(y+w) <= 4-2s,

so z>=y+w+s-2. Set Z=Z0 union W0, and let e_X count edges inside X, e_Z edges from X to Z, e_Y edges from X to the selected Y classes. For each i=p,q,r, C[X union Z union Y_i] is a forest, since its vertices see the other two selected colors. These forests are nonempty: X is nonempty because C contains edges and C-X is independent. Summing their edge bounds gives

    3e_X+3e_Z+e_Y <= 3x+3z+3w+y-3.

The degrees in C imply 2e_X+e_Z+e_Y>=3x and e_Z>=2z+3w. Subtracting these bounds gives z+3w+e_X<=y-3, contradicting z>=y+w+s-2.

Case a=0. For each color q let M_q be the set of C vertices missing q, and C_q=C-M_q. The graph C_q is nonempty and has minimum degree at least two (the edge from q to a neighbor requires two triangle witnesses in C, since A is independent). Thus C_q has a cycle. No q is universal to C, since then the cycle in C_{q'} for a different color q' violates the forest property. The M_q are nonempty and mutually disjoint. Since C is connected, put R=e-v, so beta_1(C)=R+1. The cycle spaces of all C_q inject as a direct sum into the cycle space of C: a relation among cycles cones to a 2-cycle with disjoint apex-triangle supports. Hence sum_q beta_1(C_q)<=R+1, in particular R>=s-1. The deletion identity is

    L_q=R-(e(C_q)-|C_q|)
       = |M_q|-e_C(M_q)+sum_{u in M_q}(d_C(u)-2).

Summing gives sum L_q >= (s-1)(R+1), using beta_1(C_q)>=e(C_q)-|C_q|+1. Since the missed sets are disjoint, the summed degree-excess term is at most 2R. Consequently

    G=sum_q (|M_q|-e_C(M_q)) >= (s-3)R+s-1.     (2)

Let ell count the disconnected missed sets. A vertex u in such a missed set has a nonadjacent partner u' in a different component of the same missed set. By I3 for {q,u,u'}, there are two distinct nonadjacent witnesses in C seeing q and both vertices (A is independent, and no other component has edges to u). Each has C-degree at least four, since its edge to q needs two further neighbors seeing q, different from u,u'. Also u has C-degree at least three: otherwise its two witnesses are its only C neighbors, and every A color seeing u must see both by the triangle codegree condition. Two other colors see both u and u', so the resulting 4-cycle lies in their common-neighbor forest, impossible. Write h for the number of C vertices of degree at least four. By the total degree-excess bound, there are at most 2R-h vertices of degree at least three. Connected missed sets contribute at most one each to G; disconnected ones use disjoint vertices of degree at least three. Thus G<=s-ell+2R-h. If ell=0, G<=s, contradicting (2). If ell>=1, h>=1 by the witnesses. For s>=5, (2) gives G>=2R+4 while at s=5 the upper bound is at most 2R+3; for s>=6 the difference of the lower and upper bounds is at least (s-5)R-1+ell+h>0. Contradiction. This completes the proof.

## Corollary 2 (three-component cuts)

Under the same degree hypothesis, if H-A has at least three components then every vertex outside A has at least four neighbors in A. Indeed at most one color is universal to any component, as in Theorem 1. Given a vertex u with at most three A neighbors, choose a vertex in a second component missing one of its colors if necessary, so the shared mask has size at most two. If the shared mask has two colors, choose a vertex in a third component missing one of them; otherwise any vertex there suffices. The resulting independent triple has at most one common neighbor in A, and no common neighbor outside A. This violates I3.

For s=5, this forces every outside vertex to miss at most one cut color, contradicting Theorem 1. Thus under delta>=7 every separating five-set has exactly two components. For s=6, n=20, delta>=8 and Delta<=9, three components would require at least 4(20-6)=56 cross edges but the cut has capacity at most 6*9=54, also impossible.

## Theorem 3 (all-order six-connectivity)

Under the strict-seed hypotheses, if delta(H)>=7, then H is 6-vertex-connected. This strengthens the initial order-20-only theorem of this manuscript, without an upper degree or order hypothesis. The proof below is entirely analytic.

First recall the pair-witness consequence of [A40's cut identity](strict-seed-cut-homology-agent40.md). For any nonadjacent x,z, the component of H-N[x] containing z has positive first clique homology by that identity (the closed neighborhood is a cone). Thus z has a nonneighbor y in that component, as a universal vertex would make its clique complex a cone. I3 on x,y,z proves that every nonadjacent pair has two distinct nonadjacent common neighbors.

The graph is connected by I3: each component, by minimum degree and K4-freeness, has a nonadjacent pair. If a separator of size at most five exists, enlarge it to a five-set A retaining vertices in at least two original components. Each component of H-A has minimum internal degree at least two. By Corollary 2 there are exactly two components C,D. Every vertex x in C has at least three A neighbors: the pair-witness consequence applied to x and any z in D gives an independent pair in their shared A neighborhood. If x saw just two A colors, both would have to see every vertex of D, contradicting the common-neighbor forest property since D contains a cycle. The same holds for D.

For an outside vertex x define its missed mask M(x)=A minus N(x). All these masks have size at most two. Theorem 1 supplies a size-two mask in each component, and the common-neighbor forest property gives at most one universal A color per component. Thus the union of a component's missed masks covers at least four of the five colors. Select one size-two mask, then at most two more masks to reach four missed colors; remove redundancies preserving the presence of a size-two mask and coverage of at least four colors. This gives a minimal support F of two or three distinct, nonempty missed masks in C and a minimal support G in D. Choose one actual vertex per selected mask.

Two elementary rules control these supports.

* Cross-component masks M,N satisfy |M union N|<=3, by the pair-witness consequence. If this union has size three, the other two A colors must be nonadjacent. Furthermore every q in M intersect N must be adjacent to both those two colors: I3 on the two outside vertices and q has all its witnesses in A.
* Within one component, two distinct vertices with missed masks M,N whose union has size at least three must be adjacent. Otherwise their shared A neighborhood has at most two colors, and I3 with every vertex of the opposite component forces the same nonadjacent witness pair to be universal there, impossible by its cycle. More generally, if a within-component pair is nonadjacent, then its two masks together with any opposite-component mask have union of size at most three; if that union has size three, the two remaining colors are nonadjacent.

We classify a minimal support. A two-mask support consists of two disjoint size-two masks. A three-mask support cannot contain two disjoint pairs, by minimality. If it contains two distinct intersecting pairs, their union has size three, and the third mask must add a color. If the third mask is a singleton, it lies outside the union; if it is a pair, it must intersect each earlier pair (else minimality fails), so it consists of their common color and one new color. In either case all three pairwise unions have size at least three and the total union has size four. The three representatives are therefore pairwise adjacent, and the fifth A color sees all three, forming K4. This is impossible. Consequently every three-mask support consists of one pair and two distinct singleton masks outside that pair. The pair representative is adjacent to both singleton representatives. Since all three see the fifth A color, the two singleton representatives are nonadjacent.

Only the following cases remain; all labels a,b,c,d,e are distinct A colors.

**One support consists of disjoint pairs.** Write F={{a,b},{c,d}}. Every size-two mask in G must meet both pairs, so after swapping labels it is {a,c}. If G has two disjoint pairs, its other mask is {b,d}. If G has three masks, its two singleton representatives are nonadjacent. Their combined missed pair must meet each F pair, by the second rule applied with each F representative. The singleton colors are outside {a,c}, so they are exactly b,d. In both cases the cross pair with misses {a,b} and {a,c} forces the A edge ae, by the first rule with q=a and remaining colors d,e. But the cross pair with misses {c,d} and either {b,d} (two-mask case) or {b} (three-mask case) requires the remaining pair {a,e} to be nonadjacent. Contradiction.

**Both supports have three masks.** Write F={{a},{b},{c,d}}. The pair mask of G must meet {c,d} by the first rule, and it must meet {a,b} by the second rule on the nonadjacent singleton representatives of F. Relabel to make it {a,c}. The combined singleton pair of G must meet {c,d} by the second rule on its nonadjacent singleton representatives. Since its singleton colors lie outside {a,c}, one of them is d. The cross pair with misses {c,d} and {a,c} forces the A edge ce (q=c, remaining colors b,e). However the two nonadjacent F singleton representatives, together with the G singleton representative missing d, form an independent triple. Its common neighborhood is contained in the remaining pair {c,e}, which must be nonadjacent. Contradiction.

All cases close, including components containing a universal internal vertex (no nonuniversality assumption was made in the mask selection). Thus no five-set separates, and the enlargement argument excludes all smaller cuts. QED.

## Theorem 4 (independent cuts never separate)

This conclusion needs no minimum-degree hypothesis beyond the original strict-seed assumptions. Suppose an independent set Q separates H, and let C be any component of H-Q. The cut Euler identity of A40 gives beta_1(C)>=1, so C has a nonadjacent pair. Every q in Q attaches to C: if not, that pair together with q has no common witness in C, in Q (Q independent), or in another component.

If |Q|>=2, no q can be universal to C. Indeed any other q' has a nonempty neighbor graph in C with minimum degree at least two, by the edge-codegree condition and independence of Q; its cycle contradicts the common-neighbor forest of q,q'. If |Q|=1 and q is universal, then C is triangle-free by K4-freeness, and an edge of C (which exists by beta_1(C)>=1) has only q as common neighbor, also impossible. Thus every q is missed in each component. For two distinct components choose x,z missing the same q; the independent triple q,x,z has no common neighbor, since any common neighbor of x,z belongs to Q. Contradiction. In particular removing any color class of a tripartite strict seed leaves a connected bipartite graph.

## Corollary 5 (simplicial colors in larger cuts)

If A is any separator of size s with delta(H)>=s+2 and H-A has k>=2 components, then H[A] has at most floor(k/(k-1)) simplicial vertices (a vertex is simplicial when its neighborhood in H[A] is a clique, including the empty or singleton case). If a simplicial q is missed by vertices of two different components, I3 on them and q needs an independent pair in N_A(q), impossible. Hence each simplicial color is universal to at least k-1 components. Every component has an internal cycle and at most one universal cut color by the forest property, so double counting gives (k-1)*#simplicial<=k. For a forest cut with s>=3 this forces a single path (two leaves) and exactly two components, with the path endpoints universal to opposite components; otherwise the forest has at least three simplicial vertices.

## Theorem 6 (seven- and eight-connectivity at degree cap nine)

If 8<=delta(H)<=Delta(H)<=9, then H is 7-vertex-connected. If H is 9-regular, it is 8-vertex-connected. Together with Theorem 3, at degree cap nine the vertex connectivity is at least the minimum degree minus one. No ambient-order restriction is needed.

Proof. Induct on the two values d=8,9, where the minimum degree is at least d and maximum degree at most nine. Put s=d-2. At the d=8 stage, H is already 6-connected by Theorem 3; at d=9 it is 7-connected by the first stage. Thus it suffices to rule out a separating s-set A, and each component of H-A must attach to every color of A (otherwise its external neighborhood is a smaller separator). Write a=e(A), M for the total crossing edges, and k for the number of components.

Every component has an internal cycle by its internal minimum degree at least two. Theorem 1 supplies in every component a vertex with at most s-2 cut neighbors, hence internal degree at least d-(s-2)=4. Every component has at least five vertices. If k>=3, Corollary 2 gives at least four cut neighbors per outside vertex, so M>=60. But Corollary 5 implies at most one simplicial cut color, hence at least s-1 cut vertices have degree at least two within A, giving a>=s-1 and M<=9s-2a<=7s+2<=51. Contradiction.

Hence k=2, with component sizes 5<=p<=q. As in Theorem 3, pair witnesses and the cyclic opposite component give at least three cut neighbors per outside vertex: if there were only two, they would be universal to the other component. Corollary 5 gives at most two simplicial cut colors, so a>=s-2. Therefore

    3(p+q) <= M <= 9s-2a <= 7s+4,
    d(p+q) <= 2(e(C)+e(D))+M.

For a K4-free induced component on m vertices, Turan's bound is e<=floor(m^2/3). If m>=6, equality forces a balanced complete tripartite graph, with at least two vertices in each part, whose octahedral boundary is a nonzero 2-cycle over every field. Equality is therefore impossible. Put

    E(m)=floor(m^2/3)-1_{m>=6}.

Then e(C)+e(D)<=E(p)+E(q).

If p=5, the internal degree-four vertex supplied above is universal in C, so beta(C)=0. Because every cut color attaches, the cut Euler identity gives 0=beta(C)>=chi(A)=s-a+t(A), hence a>=s and M<=7s. Thus 3(5+q)<=7s and d(5+q)<=2(E(5)+E(q))+7s. These scalar inequalities have no solutions: for d=8 the admissible q=5,...,9 give required 2e_total at least 38,46,54,62,70, while their upper bounds are 32,38,46,56,68. For d=9, q=5,...,11 give lower bounds 41,50,59,68,77,86,95 against upper bounds 32,38,46,56,68,80,94.

If p>=6, then 3(p+q)<=7s+4 and d(p+q)<=2(E(p)+E(q))+7s+4. The finite size-pair inequalities leave exactly (d,p,q)=(8,6,9) and (9,6,11). For clarity the admissible pairs are p<=q, p>=6, p+q<=15 at d=8, and p+q<=17 at d=9. Direct substitution of E gives the two residuals; [StrictConnectivity70.lean](../sims/StrictConnectivity70.lean) independently checks the entire finite table, including the p=5 cases.

In either residual the stronger inequality d(p+q)<=2(E(p)+E(q))+9s-2a forces a=s-2. Thus chi(A)>=2, and by the cut Euler identity beta(C)>=2 for the size-six component. It has no universal internal vertex, so every vertex there has internal degree at most four and needs at least d-4 cut neighbors. The other component still needs at least three per vertex. Hence

    M >= 3(p+q)+6(d-7).

For d=8 this is 51 against M<=46; for d=9 it is 63 against M<=53. Both are impossible. This proves the two stages and the theorem.

The only finite arithmetic in this analytic graph proof is the displayed size-pair table. Six supporting Lean declarations pass locally with Lean 4.36.0-rc2 and --error=hasSorry, using no axioms or only propext and Quot.sound. The graph-theoretic proof is not fully formalized.

## Scope and reproducibility

The main strengthening is now all-order: under [Agent 73's minimum-degree-seven theorem](strict-seed-min-degree-seven-agent73.md), every regularity-two strict-seed complement is **6-vertex-connected**. It also has no independent separator. Under maximum degree nine, Theorem 6 strengthens this to seven-connectivity for minimum degree eight and eight-connectivity for regular degree nine. Under the maximum-degree-nine reduction, [Agent 71's pair-capacity bound](strict-seed-witness-capacity-agent71.md) makes order-20 candidates have degrees 8..9; Theorem 6 now excludes all six-cuts of such a candidate, strengthening the earlier two-component restriction. These are additional pruning conditions, not a maximum-degree-nine exclusion.

Theorem 3's small-support classification is an analytic proof, superseding the earlier order-20-only Turan and Euler argument at blob 6a363f6fc2666b9415f60d0b87e7cbde97bbf3f9. The supporting [Lean file](../sims/StrictCut70.lean) checks six scalar and finite-mask consequences; its first four declarations support Theorem 1, and its last two record arithmetic and mask consequences from the earlier narrower proof. Local Lean 4.36.0-rc2 run with --error=hasSorry succeeded with propext and/or Quot.sound only. No full graph formalization, independent nonauthor review, or external priority claim. No original-problem count change.
