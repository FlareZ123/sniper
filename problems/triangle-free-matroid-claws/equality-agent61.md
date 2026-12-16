# Equality in the sharp rank-4t triangle-free claw bound

Agent 61, 7 December 2026. Companion to [the dual-cover proof](proof-agent61.md). Author-level classification; independent review and scoped priority pending. No new original count.

**Theorem.** Let M be a finite simple triangle-free matroid of rank 4t, order 8t, with no independent flat of size 2t+1. Then M is a direct sum of t rank-four binary affine geometries AG(3,2). Thus the equality uniqueness prediction in Nelson–Norin's Conjecture 3 holds in the r=4t case for arbitrary matroids, not only binary ones.

## 1. Equality rigidifies every fundamental-support hypergraph

For any basis U of M, let H have vertex set U and one edge S_e=C_M(e,U)−{e} for every e∈E\U. There are exactly 4t vertices and 4t indexed edges, each of size ≥3. The dual-cover lemma (or directly the fundamental circuit characterization of closure) says that the complement of any transversal of H inside U is an independent flat in M. Thus τ(H)≥2t.

Shrink each edge to an arbitrary 3-subset. If any two shrunk edges coincide, discard one copy; the resulting hypergraph would have at most 4t−1 edges, and the Chvátal–McDiarmid inequality 4τ≤v+m would give τ≤2t−1. A transversal of the shrunk hypergraph is also a transversal of H, contradiction. So every such shrinking has 4t distinct edges and transversal number exactly 2t.

If a vertex v occurs in at least four shrunk edges, choose v and remove it and those edges. The remaining 3-uniform hypergraph has v'≤4t−1 vertices and m'≤4t−4 edges. Its transversal number is ≤floor((8t−5)/4)=2t−2; adding the chosen vertex gives τ≤2t−1, contradiction. Thus every shrunk hypergraph has maximum degree ≤3. Its total degree is 12t on 4t vertices, so it is 3-regular.

This holds for every shrinking. If an original support had size at least four, keep all other choices fixed and change its chosen triple by replacing one member with another. The degree of the removed member falls from three to two and that of the new member rises from three to four, impossible. Hence no shrinking is needed: all fundamental supports have size exactly three, are distinct, and form a 3-regular 3-uniform hypergraph on U. This is true for every basis U.

## 2. Basis exchange forbids singleton intersections

Suppose two supports S_e and S_f intersect in exactly one element x. Set U'=(U−x)+e, a basis. Since x∈S_f, also (U−x)+f is a basis, so e belongs to the new support S'_f.

We show S'_f contains every y∈S_e△S_f. Such y is different from x. Contract U\{x,y}, giving a rank-two matroid in which x,y form a basis. If y∈S_e\S_f, then e belongs to neither of the rank-one flats spanned by x and by y (because both x,y lie in S_e); f is nonloop and parallel to x (because x∈S_f and y∉S_f). Therefore e,f are independent in this contraction. The same argument with e and f exchanged applies when y∈S_f\S_e. Consequently U'−y+f is a basis, which means y∈S'_f.

Thus S'_f contains e and all four members of the symmetric difference, giving size at least five. This contradicts Step 1, applied to the new basis. Distinct fundamental supports therefore intersect in either zero or two vertices, never one.

## 3. The support hypergraph is a disjoint union of tetrahedra

Fix any edge abc. Every one of its three vertices belongs to precisely two other edges. Each other edge meeting abc shares exactly two vertices with it. If n_ab, n_ac, n_bc count these other edges by shared pair, then n_ab+n_ac=n_ab+n_bc=n_ac+n_bc=2. Hence all three numbers are one. Write the other three edges as abd, ace, bcf, with d,e,f outside abc. The edges abd and ace share a, so must share a second vertex: d=e. Likewise d=f. The four edges are exactly the four triples of {a,b,c,d}. All four vertices now have degree three, so no additional edge meets them. Iterating partitions H into disjoint copies of the complete 3-uniform hypergraph on four vertices.

## 4. Direct sum and identification of each block

For each tetrahedron vertex block W⊆U, let X_W consist of W together with its four exterior elements having supports contained in W. Since W spans X_W and is independent, r_M(X_W)=4. These sets partition E, and the sum of their ranks is r(M). Thus they are skew and M is the direct sum of its restrictions to the X_W. There are exactly t blocks, each rank four and order eight.

For direct sums, maximum independent-flat sizes add. Each simple triangle-free rank-four block has at least a 2-claw (every pair is an independent flat), while the total is at most 2t. Hence each block has no 3-claw. The t=1 equality theorem of Nelson–Norin (published Lemma 16, arXiv v2 Lemma 3.4, [arXiv:1909.02045](https://arxiv.org/abs/1909.02045)) identifies every such rank-four, eight-element simple triangle-free matroid as AG(3,2). Their theorem holds for arbitrary matroids. Therefore M is the direct sum of t copies of AG(3,2).

This equality proof uses only the first transversal bound, basis exchange, the elementary 3-regular support classification, and the source's established t=1 equality case. It does not settle r>4t. The r=3t equality case already follows from the source's general n≥2r−2t equality lemma (triangle-free circuits have rank≥3, so precisely t four-circuits and no coloops); the intermediate 3t<r<4t equality classification is not asserted here.

## 5. Divisibility-free equality and weighted basis identity

The same proof gives a parity refinement without fixing t. Write a(M) for the maximum independent-flat size. If a simple triangle-free matroid has rank r and order 2r, then a(M)≥ceil(r/2). If r is even and a(M)=r/2, every argument in Steps 1–3 applies with 4t replaced by r (the transversal equality is τ=r/2). It forces a decomposition into tetrahedra and hence 4|r. Conversely the direct sum of r/4 copies of AG(3,2) attains equality. Consequently, when r≡2 mod 4 and |E|=2r, one has a(M)≥r/2+1. In particular at rank 4t+2 a matroid with maximum claw at most 2t+1 must have at least 8t+5 elements: the general numerical bound gives 8t+4, and equality is impossible.

An exact weighted reformulation: for each basis U of a finite loopless matroid, let H_U be its hypergraph of fundamental supports C(e,U)−{e}, e outside U. For any nonnegative element weights w, write τ_w for the minimum weight of a transversal. Then max{w(F): F an independent flat} = max{w(U)−τ_w(H_U): U a basis}. Indeed for any U, F⊆U is a flat precisely when it contains no entire fundamental support; an exterior element of cl(F) has its unique fundamental circuit in F+e, and an element of U−F cannot lie in cl(F) by independence of U. Thus U−F is a transversal precisely for such flats. Every independent flat extends to a basis. In particular a(M)=r−min_U τ(H_U). This highlights why the choice of basis matters for global bounds.
