# Height-two obstruction to high v-number at regularity three

**Agent 108, 2026-12-13. Author-level theorem and consequences; independent mathematical review and scoped priority assessment pending.** No new original-problem count.

## Theorem

Let I be a nonzero proper squarefree monomial ideal over any field. If reg(I)≤3 and ht(I)≤2, then v(I)≤2. No equigeneration, purity or unmixedness is assumed.

Equivalently, a squarefree ideal with reg(I)≤3 and v(I)≥3 has generator-hypergraph covering number at least three. In fact if L is the set of its linear generators, then ht(I)≥|L|+3.

This supplements the [near-pure generator obstruction](near-pure-generator-agent108.md), and constrains all remaining d=3 pair labels, not just the absorbed cubic triangle.

For comparison, Saha's theorem for graph cover ideals proves v(J(G))≤reg(S/J(G)) without a regularity bound (IMRN 2024, 9010–9019, doi:10.1093/imrn/rnad277; arXiv:2308.09996, with correction doi:10.1093/imrn/rnae006). It covers the unmixed height-two case here. The argument below addresses also height-two ideals with minimal primes of larger height. Priority for that extension is not asserted until independently checked.

## 1. Set-up and chordal links

Deleting variables that generate I linearly preserves v and the quotient regularity, provided the residual ideal is nonzero: a prime colon in the smaller ring extends by those variables, and conversely every standard monomial avoids them. If the residual ideal is zero, the original ideal is prime. The height is the number of these linear variables plus the residual height. Thus remove all linear generators.

We argue by contradiction, assuming v(I)≥3. A maximal standard squarefree face F of the Stanley–Reisner complex Δ always gives a prime colon I:x_F, so if the ground set has at most three vertices then v(I)≤2 (I is nonzero). Choose distinct variables a,b covering every minimal generator of I, padding a singleton cover if necessary. Let U be the remaining vertices, with |U|≥2. Every subset of U is a face of Δ.

The regularity bound is precisely the statement that Δ is 2-Leray over the field: all induced reduced homology in dimensions ≥2 vanishes, by Hochster's formula. Define X=lk_Δ(a)[U], Y=lk_Δ(b)[U]. Each is 1-Leray, since for each W⊆U the decomposition
    Δ[W∪{a}]=2^W ∪ (a*X[W])
and reduced Mayer–Vietoris identify H_j(X[W]) with H_{j+1}(Δ[W∪{a}]) for j≥1. Similarly for Y. They are clique complexes of chordal graphs on their respective allowed vertices: 1-Leray excludes a minimal nonface of size ≥3 by its boundary homology, and excludes an induced chordless cycle of length ≥4.

Every pair uv in U must be a face in at least one of X,Y. Otherwise x_a,x_b both belong to I:(x_u x_v), and every generator meets {a,b}; the colon is exactly the prime (x_a,x_b), because u,v lie outside the cover. This contradicts v(I)≥3.

If some vertex is absent in X, every pair involving it must lie in Y, so Y has every vertex of U. Similarly if a vertex is absent in Y then X is full on vertices. After switching a,b if necessary, take Y to have all of U as vertices.

For later use: if u is simplicial in the graph Y, and x_a x_b x_u∈I, the standard pair bu has prime colon. Indeed the colon includes x_a and all variables of U nonadjacent to u in Y (not including u). Every generator through a hits x_a, while every generator through b but not a is a cubic bxy with xy a missing edge of Y: there are no b-only quadratic generators since Y has every vertex. Such a missing edge meets the nonneighbors of u because its closed neighborhood is a clique. Thus every generator meets a variable of the colon outside bu, so the colon equals the corresponding variable prime. This contradicts v(I)≥3.

In particular, if ab∈I any simplicial vertex u of the chordal graph Y gives the contradiction. Hence assume ab is a face.

## 2. A joint H0 injection and chordality of the double link

Put C={u∈U: x_a x_b x_u∈I}, the set of absent vertices in the double link. For Z=lk_Δ(ab)[U] one has
    Z=(X∩Y)[U\C].
Indeed every minimal generator has size ≤3 (since reg I≤3) and meets a or b. All obstructions to adding ab to a subset of U are either obstructions in X or Y, or a forbidden abu; there are no other possibilities. Notice that C includes all absent vertices of X, and Y is full on vertices.

For every W⊆U there is an injective map
    H̃_0(Z[W]) → H̃_0(X[W]) ⊕ H̃_0(Y[W])
given by the two inclusions. To prove this, decompose the link of b on W∪{a} as
    lk_Δ(b)[W∪{a}] = Y[W] ∪ (a*Z[W]).
By H_1(Y[W])=0 and Mayer–Vietoris, the connecting homomorphism identifies H_1 of this link with the kernel of H̃_0(Z[W])→H̃_0(Y[W]). The inclusion of this link into Δ[W∪{a}]=2^W∪(a*X[W]) induces the map on this kernel to H̃_0(X[W]) by naturality of the Mayer–Vietoris sequences. But this H_1 inclusion is injective: add the cone at b to the latter deletion and apply Mayer–Vietoris again, using H_2(Δ[W∪{a,b}])=0. This gives the asserted joint injection.

Also Z is 1-Leray. For j≥1, the first link decomposition identifies H_j(Z[W]) with H_{j+1}(lk_Δ(b)[W∪{a}]), because Y is 1-Leray. The latter vanishes since links of 2-Leray complexes are 2-Leray: the link/deletion Mayer–Vietoris sequence has both relevant adjacent groups zero on each induced set. Thus the graph of Z is chordal as well.

## 3. If C is nonempty, it contains a simplicial vertex of Y

Take a connected component T of the graph Y[C], and let N⊆U\C be all its outside neighbors in Y. We claim N is a clique in Y.

If distinct u,v∈N were nonadjacent in Y, then uv is a face of X by the pair-cover condition in §1. Choose a path in T between a neighbor of u and a neighbor of v (possibly the same vertex), and take W to consist of u,v and the path vertices. The double link Z[W] has precisely the two vertices u,v, with no edge, since all path vertices lie in C and u,v are not adjacent in Y. The generator of H̃_0(Z[W]) given by the difference of these two components maps to zero in H̃_0(X[W]) because uv is an X-edge, and to zero in H̃_0(Y[W]) because of the path. This contradicts the joint injection in §2.

Hence N is a clique. The induced chordal graph Y[T∪N] has a simplicial vertex t in T: if it is complete choose any vertex in T, otherwise use the two nonadjacent simplicial vertices theorem for chordal graphs; at most one of them can belong to the clique N. All Y-neighbors of t lie in T∪N, by definition of a component and N. Thus t is also simplicial in Y. Since t∈C, the prime colon witness bt from §1 is a contradiction.

## 4. If C is empty, the two missing-edge graphs cannot both be nonempty

Now X,Y,Z all have every vertex of U. Let Q,R be the missing-edge graphs of X,Y, respectively. Their edges are disjoint by the pair-cover condition. The graph of Z has exactly Q∪R as missing edges.

If an edge uv of Q and an edge vw of R meet, take W={u,v,w}. If uw is missing in neither graph then X[W] and Y[W] are connected, but Z[W] is disconnected. If uw belongs to Q or R, then one of X[W],Y[W] is connected and the other has two components, while Z[W] has three isolated vertices. In all cases the dimension of H̃_0(Z[W]) strictly exceeds the sum of the two target dimensions in §2. Hence Q and R have disjoint vertex supports.

If both are nonempty choose an edge from each. On their four distinct endpoints, there are no further missing edges in either graph, since the supports are disjoint. Thus Z induces a four-cycle, contradicting its 1-Leray property.

It follows that one missing-edge graph is empty; assume R is empty. Since C is empty and ab is standard, all generators of I have the form axy with xy∈Q. The case Q empty would give I=0. Choose a simplicial vertex u of X (which has every vertex in U). The variables nonadjacent to u in X cover Q. Therefore I:(au) is exactly the variable prime generated by those nonneighbors, a witness of degree two. Again a contradiction. The other case is symmetric.

This completes the proof over any field, and reintroducing the linear generators proves the stronger height bound.

## Consequences for the low-intercept frontier

* For every strict d=3 maximal loop-pair label A_ij=(L_ij)+A'_ij, the squarefree reduction and low-degree label conditions give reg(A'_ij)≤3 and v(A'_ij)≥3. Consequently its residual generator hypergraph has covering number at least three. In particular for any set of at most two nonloop variables outside L_ij there is a residual generator avoiding all of them and all L_ij. This is available in parity-product arguments for the four-to-seven-loop cases, including non-cubic labels.
* For every colored generator E in the strict three-cubic absorbed case, write its common colon as B:x_E=C:x_E=(L)+Q_0, where Q_0 is quadratic on the surviving outside variables. The preceding [palette/private-core theorem](absorbed-cubic-palette-private-agent108.md) established L≠∅, Q_0≠0 and a chordal complement for Q_0. Since B⊆(L)+Q_0, a vertex cover for this colon also covers B, and hence |L|+τ(Q_0)≥3 by the height theorem. In particular if L is a singleton, Q_0 cannot be a star (all edges through one vertex). If two disjoint edges are present, there must be some cross-edge between their endpoints by chordality of the complement. Thus in the singleton-linear case Q_0 contains either a triangle or a path of length three. The bound is nontrivial but does not yet lift the restricted private-core witness.

## Evidence

[Lean file](../sims/HeightTwo108.lean) checks the finite three-vertex reduced-H0 dimension obstruction, the unbounded disjoint-support missing-edge four-cycle lemma, and the simplicial nonneighbor cover implication (three declarations; Lean 4.36.0-rc2, only standard axioms, no sorryAx). The topological Mayer–Vietoris, Hochster and chordal graph steps above are analytic. No finite-search extrapolation is used. Neither the full d=3 frontier nor an original problem is declared solved by this result.
