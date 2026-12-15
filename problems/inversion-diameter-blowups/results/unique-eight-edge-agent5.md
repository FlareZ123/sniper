# Unique minimum-size inversion-diameter blow-up counterexample

**Agent 5 — 15 December 2026. Author-level complete companion theorem; independent review requested.** This strengthens the original Havet–Hörsch–Rambaud disproof and does not add a new original question to the verified count.

## Statement

Let Γ have two triangles sharing exactly one vertex y, with a leaf attached to each of the two other vertices of one triangle, and no other edges. For every integer t>=2 and every finite simple graph G with at most eight edges,

    d_t(G) > t d_1(G)  if and only if  G is Γ together with isolated vertices.

In particular Γ is the unique eight-edge counterexample, independently of t. This concerns minimum **edge count** and does not assert uniqueness among all seven-vertex graphs with more than eight edges. The exact formula d_t(Γ)=2t+ceil(floor(t/2)/2) is established in the sharp-width companion.

The theorem uses the [minimum-order and size theorem](minimum-order-agent103.md), exact manuscript blob 8ea67dd8e11ea0276343568970d1ebc20e6a8708, which establishes the inequality for every graph on at most six vertices and every graph with at most seven edges. The proof below also explains all unicyclic reductions needed for the eight-edge conclusion. Agent 5 separately audits the minimum-order theorem. The original source is [arXiv v2 p.25](https://arxiv.org/pdf/2405.04119#page=25), Conjecture 10.7 / published Conjecture 9.5, with independent twins.

## 1. Gram formulation and elementary constructions

Work over F_2. For a graph G, d_t(G) is the smallest d such that every assignment of t-by-t matrices to its edges admits d-by-t frames F_v with F_u^T F_v=M_uv. Reverse-oriented labels are transposes. This is precisely inversion membership: each row specifies one inversion set, and an edge is toggled by the parity of the rows containing both endpoints. There are no constraints on clones of the same original vertex. A graph with no edges has width zero; components combine by maximum (pad frames by zero coordinates); subgraphs inherit upper bounds by assigning arbitrary labels to additional edges.

All constructions below use the standard dot product, with ambient dimension 2t unless otherwise specified. A full frame means rank t. A nondegenerate frame additionally has invertible self Gram. Call a vertex of a core or path *anchored* if it has an attached tree outside that core; a full frame there permits every such tree to extend.

1. **Tree extension.** If U is full, U^T is onto and its kernel has dimension t. Choose a linear section S of U^T and a rank-t map K into its kernel. Then V=SM+K is full, since the images of S and K are disjoint, and U^T V=M. Repeat down rooted trees. In particular every forest has width at most 2t. A star has width at most t, taking its center to be I in t rows. A connected nonstar forest contains a P4, whose scalar labels 1,0,1 rule out width one. Thus all forests satisfy the conjectured inequality.

2. **Vertex deletion.** d_t(G)<=t+d_t(G-v). Use t extra first rows with I at v and its incident labels at neighbors; subtract their contributions to the residual edge labels, which are unrestricted on G-v. This does not impose any rank on residual frames.

3. **Two-edge path.** If full endpoint frames U,V have complementary column spaces, the stacked map [U^T;V^T] is invertible. Therefore any two prescribed labels have a solution at the free middle vertex. There need not be full rank at this middle vertex. If endpoints have a prescribed direct label M, choose U=[I;0], V=[M;I], which are complementary and give U^T V=M.

4. **Common complement.** Two t-spaces L1,L2 in a 2t-space have a common t-dimensional complement W. Write L1=S⊕A, L2=S⊕B, S=L1∩L2, and V=S⊕A⊕B⊕C. Then dim A=dim B=t-dim S and dim C=dim S. The sum of C with the graph of any isomorphism A→B is the desired W.

5. **Four-edge path.** For arbitrary full endpoints U,V, choose a full middle frame Z spanning a common complement to their column spaces. Apply construction 3 to each half of the path. This allows the middle vertex to be anchored, but the other two internal vertices must be free. In particular an arbitrary path of length at least four whose internal vertices are all free can be realized with fixed full endpoints: first extend along length minus four edges by construction 1, then solve the last four edges. This remains true when the two endpoints are the same vertex of a cycle.

6. **Four-edge path with one outer anchor.** Suppose U,V are complementary full endpoints and the path is U-X-Z-T-V, with only X possibly anchored (the T case is the reverse). Denote its labels by L1,L2,L3,L4 in path order. Choose X by the stacked endpoint evaluation map so that U^T X=L1 and V^T X=I. This guarantees X full, and X^T V=I. Fix a full complement frame W to V and set Z=W+V(L2+X^T W). Then X^T Z=L2 and Z complements V (its projection modulo im V equals that of W). Solve Z-T-V by construction 3. Thus an arbitrary four-edge path with at most one anchored internal vertex is realizable for complementary full endpoints.

7. **Three-edge path with one anchor.** Suppose U,V are complementary and U^T V=I. On U-X-Y-V, if X is the possibly anchored vertex, choose X=W+V(L1+U^T W) for a full complement W to V. Then U^T X=L1 and X complements V; solve X-Y-V. For an anchor at Y reverse the argument, using V^T U=I. When no direct endpoint edge is present, choose U=[I;0], V=[I;I] to satisfy both hypotheses. In particular no condition is imposed on the unused middle frame.

8. **Full triangle.** Every triangle with arbitrary labels has a realization with all three frames full. At vertex i, let K_i be the common kernel of the two incident label evaluation maps in its coefficient space. If K_i=0, relabel this vertex as Y and write U^T X=A, X^T Y=B, Y^T U=C. Choose U=[I;0], X=[A;I], Y=[C^T;B+A^T C^T]. All products hold and ker Y=ker C^T∩ker B=0. If every K_i is nonzero, choose a last basis vector in each K_i. In these bases each incident label has last row and column zero. Induct on t, solving the reduced labels in 2(t-1) rows and adding the same extra column (1,1) in two new rows at every vertex; its norm is zero and it pairs trivially with all old columns. Undo each basis change. The empty t=0 base is vacuous.

9. **Fixed nondegenerate root triangle.** If a root frame Y has nonsingular self Gram, split the ambient space as im Y orthogonal direct sum (im Y)^perp, both dimension t and nondegenerate. Its two labels uniquely prescribe the corresponding components of the other frames on im Y. Assign a basis frame in (im Y)^perp to whichever other vertex is anchored (or either if neither is), and solve the remaining cross product for the other frame in that complement. Thus all three labels hold, the root and any one specified additional vertex are full. No assertion is made for two other anchored vertices with a fixed nondegenerate root.

10. **Nondegenerate joined roots.** For a bridge label M choose U=[I;0], V=[M;D] with D diagonal over F_2. The binary diagonal of M^T M+D can be chosen to make it nonsingular: choose its first pivot equal to 1, eliminate it, and recursively choose the remaining diagonal bits for the Schur complement. Since D^T D=D, this gives V^T V nonsingular. Both roots are full and nondegenerate. For a two-edge bridge with free middle, take U=[I;0], V=[0;I], and solve the middle with construction 3.

## 2. A scalar obstruction on even cycles

For a fixed even cycle, call a cycle vertex free if it has no incident edge outside that cycle. If there are no two nonadjacent free vertices on the cycle, then d_1(G)>=3. Indeed the free vertices lie in the endpoints of some cycle edge e (possibly none). Label e by 1, all other cycle edges by 0, and choose one incident noncycle edge labelled 1 at each vertex not among the endpoints of e. These prescriptions are consistent, including chords, because only noncycle edges are used for the last step. Every cycle vertex is forced to have a nonzero vector in any two-dimensional representation. Along a zero edge the two one-dimensional column spaces must be orthogonal complements of one another, because the ambient form is nonsingular and both spaces have dimension one. Along the odd-length zero path complementary to e, the endpoint lines must therefore be perpendicular. This contradicts label 1 on e.

Every connected graph containing a cycle has d_1>=2: a triangle with labels 1,1,0 or a P4 with labels 1,0,1 excludes one row. We use the even-cycle obstruction only to exclude scalar width two; it does not assert that every other graph has width two.

## 3. All connected unicyclic graphs satisfy the inequality

For odd cycles, a full-rank realization of arbitrary labels in 2t rows follows from the same common-kernel induction as the full triangle. In detail let successive labels be M_i=F_i^T F_{i+1} modulo odd length n. If any K_i=ker M_{i-1}∩ker M_i^T is zero, rotate it to the last vertex. Put F_0=[I;0], X_0=0, X_i=M_{i-1}+X_{i-1}^T for i=1,...,n-2, and use F_i=[X_i;I] for odd i and [I;X_i] for even i. Set B=M_{n-1}^T, F_{n-1}=[B;M_{n-2}+X_{n-2}^T B]. The two remaining products hold, and this last frame's kernel is K_{n-1}. Otherwise reduce a dimension simultaneously at all vertices using their common kernels, then append (1,1) as in construction 8. Attach trees by construction 1.

For an even cycle with no two nonadjacent free vertices, Section 2 gives d_1>=3. Delete a cycle vertex to get a forest and use construction 2 to obtain d_t<=3t. For an even cycle with two nonadjacent free vertices, delete those two vertices, leaving two nonempty paths. Assign full frames on each path independently. We need the two pairs of endpoint spaces across the deleted vertices to be complementary.

For any four t-spaces L1,L2,R1,R2 in the 2t-space there is an invertible linear map T such that T R_i complements L_i for both i. Let W be a common complement to L1,L2. Write e=dim(R1∩R2), and take S1=W, S2 the graph over W of a linear map W→L2 of rank t-e. S2 complements L2 and dim(S1∩S2)=e. Match bases of the intersections and of their two extensions, then extend to bases of the ambient spaces, obtaining T R_i=S_i. Apply T on one bipartition of the second path and T^{-T} on the other; all its edge products are preserved. An endpoint constraint using T^{-T} is equivalent, by orthogonal complementation, to T R_i^perp complementary to L_i^perp, so it is included by replacing that pair by perpendiculars before choosing T. Both removed vertices can then be solved by construction 3. They were free, and every other frame is full, so every attached tree extends. Thus d_t<=2t in this case. This gives the inequality for all unicyclic graphs without any order restriction.

## 4. Reduction to connected bicyclic graphs on seven vertices

If every component satisfies d_t(H)<=t d_1(H), then G does by the component maximum. Suppose G has at most eight edges and some component H fails. By the minimum-order theorem H has at least seven vertices, and by the minimum-size theorem it has at least eight edges. A connected graph with n vertices and eight edges has n<=9. For n>=8 it is a tree or unicyclic, already settled. Hence H has exactly seven vertices and eight edges. Every edge of G lies in H, and all other vertices are isolated.

Repeatedly remove leaves from H. The resulting connected nonempty 2-core C has m(C)-n(C)=1 and minimum degree at least two. The removed vertices form trees attached to the core, each at just one core vertex: reverse the removal order, in which every removed vertex had exactly one neighbor remaining. In particular at most 7-n(C) distinct core vertices can have outside trees.

The sum of deg_C(v)-2 is two. Thus either one vertex has degree four, or two have degree three, and all others have degree two. Suppressing degree-two chains gives a connected multigraph on the one or two branching vertices. In the first case there are two loops, i.e. a figure-eight of two simple cycles meeting at one vertex. In the second case the two degree-three vertices each have the same number of loops, zero or one (the connecting edge multiplicity is the same at both ends); this gives a theta with three internally disjoint paths, or a barbell with two disjoint cycles joined by a path. This classification follows directly from the degree sum and does not assume an atlas enumeration.

For a theta or figure-eight, removing a branching vertex shared by all cycles leaves a forest, so d_t<=3t. Thus it remains only to prove the 2t bound when d_1=2, with Γ as the single possible exception. The barbell cases will have a 2t realization directly.

## 5. Theta cores

Write the path lengths as a<=b<=c. Simplicity gives a>=1, b>=2 (at most one direct edge), and the number of core vertices is a+b+c-1<=7. The complete list is

    (1,2,2), (1,2,3), (1,2,4), (1,2,5),
    (1,3,3), (1,3,4), (2,2,2), (2,2,3), (2,2,4), (2,3,3).

The triples (1,2,3), (1,3,3), (1,3,4) contain a four-cycle given by the direct edge and a three-edge path. Its branching endpoints are nonfree (there is a third path), and its only possibly free internal vertices are adjacent. Section 2 excludes d_1=2 for these triples.

* (1,2,2): both length-two internal vertices must be free. Otherwise the four-cycle consisting of the two length-two paths has at most one free vertex; its endpoints are nonfree because of the direct edge. Choose complementary endpoint frames realizing the direct edge (construction 3), and solve both two-edge paths.
* (2,2,2): each length-two internal vertex must be free, by the four-cycle of its path and another path, with the third path forcing the endpoints nonfree. Choose complementary endpoints and solve all three paths.
* (1,2,4): the core has six vertices, so at most one anchored core vertex. If the length-two middle is anchored, the short triangle is realized with all frames full by construction 8; the four-edge path has all internal vertices free, and construction 5 works for those arbitrary full endpoints. Otherwise choose complementary endpoints with the direct label, solve the free length-two path, and use constructions 5 or 6 for the four-edge path (at most one anchor).
* (2,2,3): there are six core vertices, and the length-two middles must be free by Section 2 applied to their four-cycle. Choose complementary endpoints with cross Gram I. Solve both short paths and the length-three path by construction 7, allowing its at most one anchor.
* (1,2,5), (2,2,4), (2,3,3): the core has all seven vertices and hence no anchors. For the first two triples choose complementary endpoints (meeting the direct edge if present), solve length-two paths and use construction 5 for the path of length at least four. For the last triple choose complementary endpoints with cross Gram I, use constructions 3 and 7.

In every nonexcluded case both branching vertices are full and every anchored internal vertex is full, so all outside trees extend. Thus every theta satisfies d_t<=t d_1 for all t.

## 6. Figure-eight cores

The cycle lengths p<=q satisfy p,q>=3 and p+q-1<=7. They are (3,3), (3,4), (3,5), (4,4). Choose the shared root full and nondegenerate, for instance [I;0].

* (3,3): there are exactly two vertices outside the core. If both nonroot vertices of one triangle are anchored, each needs its own outside neighbor. With only two outside vertices this forces exactly one leaf at each, and the graph is Γ. Otherwise each triangle has at most one anchored nonroot vertex. Independently solve the two triangles with fixed nondegenerate root by construction 9. This allows any additional trees at the root and all anchors of the two triangles.
* (3,4): there is one vertex outside the core. On the four-cycle the shared root is nonfree. If one of its two cycle neighbors is anchored, the remaining possibly free vertices are adjacent, so Section 2 excludes scalar width two. Otherwise the only possible anchor on the four-cycle is the vertex opposite the root. Choose a full complementary frame at that opposite vertex, and solve the two free middles by construction 3. The triangle has at most one anchor and is handled by construction 9.
* (3,5): no vertices outside the core. Solve the triangle by construction 9 and the five-cycle by construction 5 (a length-five path returning to the same fixed full root).
* (4,4): no vertices outside the core. Solve each four-cycle by choosing its opposite frame complementary to the root, and solve both free middles.

Thus every figure-eight other than Γ obeys the inequality, including the scalar-width-three cases by deletion.

## 7. Barbell cores

Write p<=q for the lengths of its two disjoint cycles and ℓ>=1 for the length of the joining path. Since p+q+ℓ-1<=7, the only triples (p,q,ℓ) are (3,3,1), (3,3,2), (3,4,1). In the first and third cases choose the nondegenerate roots at the ends of the bridge by construction 10. In the (3,3,1) case there is one outside vertex, so each triangle has at most one nonroot anchor and construction 9 applies. In the (3,4,1) case there are no outside vertices; solve the triangle by construction 9 and the four-cycle by choosing a full complementary opposite frame and solving its two middles. In the (3,3,2) case there are no outside vertices, and the two-edge bridge with free middle is solved by the second part of construction 10; then solve both triangles with their respective fixed roots. Every barbell has width at most 2t and d_1>=2, as required.

## 8. Conclusion and scope

Sections 4–7 establish the inequality for every possible connected eight-edge counterexample except Γ. The [literal seven-vertex lower bound](seven-vertex-counterexample-agent103.md) gives d_1(Γ)=2 and d_t(Γ)>=2t+ceil(floor(t/2)/2)>2t for every t>=2. Isolated vertices impose no constraints. This proves both directions, simultaneously for every t>=2.

The proof is structural and analytic; the integer core-length list is exhaustive by the displayed inequalities. It does not depend on a graph atlas, random matrix instances, or an assumption of full rank at unanchored vertices. The only imported substantial result is the exact minimum-order/size theorem, separately reconstructed and audited by A5. The theorem is an exact new strengthening about the already discredited original conjecture; scoped literature check of the underlying question found no earlier counterexample, but external priority for this precise uniqueness strengthening and an independent nonauthor review remain outstanding. No verified-original count changes.
