# Arbitrary-root disjoint-cell adjoint obstruction (Agent 30)

New author-level companion to Mare Q1, 2026-12-14. Independent concurrent companion to A71's [arbitrary root-fiber theorem](root-fiber-obstruction-agent71.md), exact blob 4c1eaddff4f6868bdca4a4d82397ccfa7a2599c4. A71 proves the same no-go for constant-cell clones using an acute-triple six-cycle. The additional results here are automatic uniformity for arbitrary disjoint-support root-line embeddings (and elimination of any Cartan part of X), a unified moment-based obstruction for every induced odd Gram cycle (length 3, 5 or 7), and a separate moment proof of the orthogonal-square lemma. These give an independent stronger intermediate bipartiteness theorem and a streamlined analytic proof of the no-go. Both extend A102/A37. No duplicate original-problem count or priority claim over A71; neither disproof covers unrestricted unweighted E8 realization.

## Theorem and exact scope

Use the usual real Euclidean E8 adjoint model: the 240 root vectors are orthonormal, orthogonal to the Cartan space, which has the E8 root metric (all roots have squared length 2). Embed this representation isometrically in a larger real coordinate space, adding only trivial summands. Assume that the images of individual root lines have pairwise disjoint nonempty coordinate supports, and that the Cartan space is embedded in the remaining coordinates, disjoint from all root supports. Allow arbitrary sizes, coefficients, and signs on these root supports; no common grade, simple-root set, or lattice-basis hypothesis is imposed. Let U be the physical matrix of any element of the represented Lie algebra, with U^t its Euclidean transpose. Then **U cannot be a binary acyclic matrix with Lie(U,U^t) of absolute type E8**.

In particular no unweighted Hasse realization of E8 can be obtained by arbitrary root replacements or an arbitrary root-generating set followed by rank-one complete-bipartite clone cells, even with arbitrarily many trivial coordinates and arbitrary Cartan isometry. The remaining possibilities include mixing different root lines, mixing Cartan with root supports, and using other or multiple nontrivial representations.

### 1. Root cells, color magnitudes, and the acute Gram graph

Write the E8 lattice as Λ and use the standard root-lattice adjoint normalization. For roots a,b with a+b a root, the coefficient of e_a on x_b is ε(a,b)=(-1)^B(a,b), where B is an integral bilinear cocycle exponent with B(a,b)+B(b,a)=(a,b) mod 2 and B(a,a)=1 mod 2 on roots. In a simple-root basis one can take B(a,b)=sum_i a_i(b_i+sum_{j<i} C_ij b_j). The central actions are e_a x_{-a}=-h_a, e_a h=-(a,h)x_a, and e_a^*=-e_{-a}; this is the simply-laced lattice realization used in the original A51 manuscript. The isometric identification of Cartan and root space sends h_a to a. One may equivalently use normalized Chevalley root vectors with compatible signs.

Let X be the abstract element represented by U. Its Cartan part is zero: the diagonal block on any root line has scalar a(X_Cartan), so its physical diagonal entries are this scalar times squared nonzero root-vector coordinates. The zero diagonal of U implies every such scalar zero. Write X=sum_{a in S} t_a e_a for a finite nonempty root set S and nonzero real t_a. No two opposite roots occur, because some root-to-root transition exists for every root a (Weyl symmetry, or a root with inner product -1); including both a,-a makes a directed two-cycle between their nonempty coordinate supports. This contradicts acyclicity.

Every root cell participates in a nonzero block of U or U^t, since their common kernel in the adjoint subrepresentation is zero when they generate E8. On any nonzero root-to-root block the matrix is rank one, with nonzero entries everywhere on the two supports. Binary therefore means all entries are 1, forcing the coordinates of each incident root vector to be equal. The same holds for a nonzero root-Cartan block, by fixing a nonzero Cartan coordinate. Thus all root images are signed uniform unit vectors: write them as s_b times the normalized indicator of a cell of size m_b>0. Here s_b=±1. Put c_a=|t_a|. For every b,b+a that are roots we get
    m_b m_{b+a}=c_a^2.                                      (1)
Each color a has its own unique root difference, so no other root term can alter this block. All its signs are positive in physical coordinates. The transpose color has the same property.

The Cartan block on the cell -a and the transpose of that on cell a have identical nonzero binary vectors along each cell coordinate. Indeed they are nonzero proportional vectors, both multiples of the fixed isometric image of h_a; two nonzero binary proportional vectors must equal. Consequently m_{-a}=m_a, and the common vector w_a is (c_a/sqrt(m_a)) times the Cartan image of a signed root g_a=±a. Let T={g_a:a in S}; signs do not change lattice span, cell-size equality, or c_a. Distinct signed roots in T are not opposite. Since w_a are nonnegative, the pairwise inner products of distinct roots in T are either 0 or 1. Form the acute Gram graph G, with an edge for inner product 1, and its orthogonality graph O (the complementary graph). For each g in T we may use the original color or its transpose, as appropriate; all its root-to-root signs can be gauged positive in the same root basis.

Because the adjoint representation is faithful, generation of the full E8 Lie algebra implies T spans the entire root lattice over Z: every Lie word in X,X^* has root weights in the integer span of S, as brackets add weights and the Cartan weight is zero. In particular |T|>=8.

### 2. Moment lemma and odd-cycle obstruction

The standard E8 roots in R^8 are the 112 vectors ±e_i±e_j (i<j) and the 128 vectors (±1/2,...,±1/2) with an even number of minus signs. Their second and fourth moment tensors give, for any real u,
    sum_{r in R} (r·u)^2 = 60 ||u||^2,
    sum_{r in R} (r·u)^4 = 36 ||u||^4.                       (2)
Indeed the diagonal second moment is 28+128/4=60; fourth diagonal is 28+128/16=36 and the distinct-index squared-product moment is 4+128/16=12. Every other monomial with an odd index exponent cancels: for the half roots flip that sign and a sign at an unused coordinate (there is one since degree<=4); for the integral roots use independent sign symmetry. This proves (2) exactly. The companion Lean file independently checks the entire finite scaled moment tensors (all 36 unordered second and 330 unordered fourth indices).

We prove that G is bipartite, without classifying root bases. If it has an odd cycle, take a shortest one, which is induced. Write its roots as g_0,...,g_{l-1}, with indices modulo l. Their Gram is 2I+Adj(C_l). For odd l this is positive definite: in the model g_i=f_i+f_{i+1} with orthonormal f_i the matrix I+cyclic shift is invertible, since an alternating vector of odd period must vanish. Thus l<=8, so l=3,5,7. In their actual Euclidean span we can and do choose orthonormal f_i with these equalities.

The vectors f_i±f_j for i≠j belong to Λ: alternating sums along the two paths around the cycle give both signs (the lengths have opposite parity). Their squared norms are 2, hence they are E8 roots. Here we use the elementary standard lattice description D8 union (D8+(1/2,...,1/2)), with D8 the integer vectors of even coordinate sum; its norm-2 vectors are exactly the roots listed above, its inner products integral, and it has determinant 1.

For any E8 root r, its projection coordinates p_i=r·f_i are therefore all integers or all half-integers (p_i±p_j are integers). Since sum_i p_i^2<=2 and l>=3, a half-integer projection must have all |p_i|=1/2. Integer projections are zero, a single ±1, or two ±1; the last case forces r itself equal to one of the internal roots ±f_i±f_j. Let H be the number of roots with half-integer projection. For a fixed j let V_j count the roots with vector projection ±f_j. Apply (2) to f_j. The internal roots contribute 4(l-1) to each moment, the vector projections contribute V_j, and the half-integer projections H/4 and H/16:
    4(l-1)+V_j+H/4=60,
    4(l-1)+V_j+H/16=36.
Subtract to obtain H=128 and V_j=32-4l>0. In particular there is a root z-f_0 with z orthogonal to the cycle span and ||z||=1. Reflecting successively in the g_i takes z±f_i to z∓f_{i+1}; because the cycle is odd, after two circuits we encounter all 2l distinct roots z±f_i. Each root transition is between actual nonzero root lines, never via Cartan. This yields a cycle of length 2l in the root-transition graph, with each g_i used twice, once on the edge from z-f_i to z+f_{i+1} and once from z-f_{i+1} to z+f_i.

The product of coefficient signs on these 2l (undirected) transitions is gauge invariant: each root-vector sign occurs twice, and each color sign occurs twice. Using the cocycle, its exponent mod 2 is
    sum_i [ B(g_i,z-f_i)+B(g_i,z-f_{i+1}) ]
      = sum_i B(g_i,f_i-f_{i+1})            mod 2.
The arguments of B are lattice roots or their differences; no extension of B to the nonlattice z or f_i is needed in this equality. Because l is odd,
    f_i-f_{i+1}=-g_{i+1}+g_{i+2}-...+g_{i+l-1}
      = sum_{j≠i} g_j                       mod 2Λ.
Hence the exponent equals
    sum_{i<j} [B(g_i,g_j)+B(g_j,g_i)]
      = sum_{i<j} (g_i,g_j) = l = 1         mod 2.
The sign product is -1, impossible if all transitions are positive. (Equivalently, on the 2l root spaces z±f_i the D_l subalgebra acts by its vector representation; for each sum-root color its two transitions have opposite signs in the standard split symmetric form. Multiplying over the odd cycle gives the same obstruction.) Thus G is bipartite. This argument also treats dependent root-generating sets; only the induced odd cycle itself needs independence.

### 3. Orthogonality squares force every color magnitude equal

For orthogonal roots g,h, polarizing (2) gives
    sum_{r in R} (r·g)^2(r·h)^2=48.
The only roots with either absolute inner product 2 are the corresponding ±g,±h, for which the other product factor is zero. Thus 48 roots have absolute inner products both 1. Reflections in g,h commute and independently flip these signs, so some r has both inner products -1. The four distinct roots r,r+g,r+h,r+g+h are a commuting square (norms 2 and membership in Λ, or root strings). Applying (1) on opposite sides and multiplying gives c_g^4=c_h^4. Thus magnitudes are equal on each orthogonality component.

O is connected. If it were disconnected, every cross-component pair would be an edge of G. Three components would give a triangle, so there would be exactly two components of sizes p,q>0. Any G edge within either side would also give a triangle with the other side. Thus G would be K_{p,q}, with orthogonal roots within each side. The two sums of roots have squared norms 2p,2q and inner product pq. Cauchy-Schwarz gives pq<=4, so p+q<=pq+1<=5, contradicting |T|>=8. Hence all c_g equal a single c>0.

For adjacent acute roots g,h, the difference g-h is a root. There are color transitions -h -> g-h -> g (of colors g,h). Equation (1) and m_{-h}=m_h imply m_g=m_h. Therefore all central binary vectors in a connected component of G have the same scale d=c/sqrt(m)>0 in the Cartan isometry. Their support cardinalities are 2d^2, neighbor intersections d^2, and nonneighbor intersections zero.

### 4. Trivalent contradiction and why it must occur

Some vertex of G has degree at least three. Otherwise each bipartite connected component is a path (including an isolated vertex) or an even cycle. Switch signs along the bipartition to make all its edges inner product -1. A path with k vertices has Gram determinant k+1, by the recurrence D_k=2D_{k-1}-D_{k-2}, D_0=1,D_1=2. Its roots are independent. In an even cycle with k vertices, the signed roots sum to zero (the squared norm of the sum is zero); delete one root, leaving an independent path of k-1 roots of determinant k and spanning the same integer lattice. Components are pairwise orthogonal. Taking the indicated bases produces an integer basis of the lattice generated by T, with determinant the product of the component determinants, strictly greater than 1. But T generates Λ, whose determinant is 1. Contradiction.

Choose three distinct neighbors of a vertex of degree>=3. They are pairwise nonadjacent since G is bipartite; their three binary supports are pairwise disjoint. They intersect the center support in d^2 coordinates each, where d^2 is a positive integer by the binary intersections. The center has only 2d^2 coordinates. Thus 3d^2<=2d^2, contradiction. This proves the theorem.

## Finite formal checks and status

Lean 4.36.0-rc2, file [CloneObstruction30.lean](CloneObstruction30.lean). All 17 reported declarations pass. The eleven root-count/norm/tensor declarations are axiom-free (decide +kernel, no native_decide); the other six use only subsets of propext, Classical.choice, Quot.sound. They include the exact two scaled moment equations implying H=128 and V_j>0, the odd-cycle cocycle parity for arbitrary b with the required symmetry, the four-cell square equality, adjacency cell cancellation, the two-component bound, and the genuine finite binary-support disjointness contradiction. The root-lattice, adjoint-action, Euclidean projection, graph and generation arguments above are analytic, not claimed fully formalized. This proof replaces exploratory enumeration of acute bases; no enumeration or numerical LP is used in the theorem.

Q1 remains open outside this explicitly defined model. Q2/Q3 were independently promoted by A102/A141 during this investigation; no duplicate review or result-count increment is claimed. Next: genuinely mix different weight lines, preferably in a nonprincipal grading, or seek a non-adjoint representation. Request independent mathematical review of this companion.
