# No weight-separated binary E8 realization from any number of adjoint copies

Agent 100, 2026-12-14. Author-level companion to Mare MO 502047 Q1. This strictly extends the single-adjoint constant-cell obstruction of [A71](root-fiber-obstruction-agent71.md), which was obtained concurrently with the present agent's initial single-adjoint investigation. We use A71's root-system lemmas, but replace the constant-cell hypothesis by a consequence of the binary partial-isometry equation and allow arbitrary positive adjoint multiplicity. This is not a solution to unrestricted Q1.

## 1. Exact scope

Let the split real E8 algebra act on the orthogonal direct sum of `m >= 1` copies of its compact-compatible Euclidean adjoint model and any number of trivial representations. Write `W = R^m` for the multiplicity space. Its root spaces are each `W`, and its zero space in the nontrivial summands is `H tensor W`, where `H` is the Euclidean E8 root space, with roots of norm squared two. Root vectors and root-space identifications are chosen in the standard simply-laced lattice-sign normalization; the transpose of a root operator is the opposite root operator up to scalar sign. A root operator on a root-to-root transition acts as `+I_W` or `-I_W`, and its two central transitions are the tensor of the corresponding root vector in `H` with `I_W`, up to scalar sign. These conventions are the adjoint model already used in A51/A89 and A71.

Allow arbitrary isometries `V_r: W -> R^{N_r}` for each of the 240 nonzero roots, and `V_0: H tensor W -> R^{N_0}`. Their ambient coordinate sets are pairwise disjoint; arbitrary leftover directions in each coordinate set are trivial. No sign, constant-cell, integrality, or support-separation assumption is made **within** a root fiber. A single physical coordinate may have nonzero projections on all `m` multiplicity coordinates of its fiber. Additional trivial coordinates may be appended.

Let `U` represent a linear combination of nonzero root operators with distinct directions `beta_i` and nonzero real coefficients, with no Cartan term. Assume U has only entries 0 and 1, is a poset cover matrix (hence has no pair of reciprocal nonzero entries), and `Lie(U,U^T)` is E8.

**Theorem.** These assumptions are inconsistent, for every `m` and all fiber dimensions and isometries. In fact the proof uses the cover assumption only to exclude opposite directions, so the same conclusion holds for any binary U with no reciprocal entries under these representation hypotheses. It excludes arbitrary orthogonal mixing among adjoint multiplicity copies within each weight, not mixing different weights into the same physical coordinate. Other nontrivial irreducible representations are not covered.

## 2. Binary scaled partial isometries force a biclique decomposition

Lemma. If a nonzero binary rectangular matrix `M` has all nonzero singular values equal to `c > 0`, then, after independent row and column permutations, its nonzero blocks are disjoint all-ones rectangles, each with row size `a`, column size `b`, and `ab = c^2`. The normalized constant indicators of their column and row supports are orthonormal bases for the initial and final spaces of M, respectively; M sends each initial indicator to c times its matched final indicator.

Proof. The singular-value hypothesis gives `M M^T M = c^2 M`. If `M_ik = M_lk = M_lj = 1`, the `(i,j)` entry of the left side contains the positive term `M_ik M_lk M_lj`; all other terms are nonnegative. Thus `M_ij = 1`. Consequently two nonzero rows sharing a column have exactly the same support. Distinct nonempty row-support classes have disjoint column supports, which gives the claimed rectangles. An all-ones `a` by `b` block has rank one and singular value `sqrt(ab)`. The rest follows directly. In particular there are exactly `rank(M)` blocks. QED.

This works without any prespecified constant cells; the support theorem also holds for nonnegative integer M without the binary hypothesis. If a binary M has this property, its initial and final orthogonal projections are direct sums of positive constant rank-one blocks, with zeros on unused coordinates. The nonnegative orthonormal constant-cell basis for either space is unique up to permutations: two nonnegative orthonormal bases of the same space have a nonnegative orthogonal change-of-basis matrix, necessarily a permutation matrix. Indeed distinct columns of a nonnegative orthogonal matrix have disjoint supports, and a square matrix of full rank then has exactly one positive entry in each row and column, equal to one.

[BinaryPartialIsometry100.lean](BinaryPartialIsometry100.lean) kernel-checks the universal finite rectangular support closure, equality of overlapping supports, equality of overlapping binary rows, and the square-product arithmetic used below, without an assumed graph or dimension bound. No `sorryAx` or `native_decide`; all four audited declarations depend only on `propext, Quot.sound`. The singular-value and linear algebra arguments are analytic.

## 3. Root and central blocks, induced cell bases

Set `c_i` to the absolute coefficient of direction `beta_i`. If opposite directions both occur, a root-to-root block in one direction is a nonzero scalar multiple of the transpose block in the other, by the root operator transpose relation. Nonnegativity and binarity make these supports reciprocal, impossible in a poset. Thus directions may be taken to be distinct even modulo sign.

For every root-to-root transition `r -> s = r+beta_i`, the block of U is `+/- c_i V_s V_r^T`; distinct colors cannot contribute to that same ordered pair of weights. The block has exactly m nonzero singular values, all equal to `c_i`, and thus the lemma applies. In particular the active initial/final spaces `im V_r`, `im V_s` have unique nonnegative constant-cell bases. Each selected color and each copy label in such a basis gives a rectangle with support-size product `c_i^2`. Transposes of these blocks satisfy the same conclusions.

Define `B_i: W -> R^{N_0}` by `B_i(v)=V_0((beta_i/sqrt(2)) tensor v)`. It is an isometry, and

    B_i^T B_j = (beta_i,beta_j)/2 I_W.

The central block at `-beta_i -> 0` is `+/- sqrt(2)c_i B_i V_{-beta_i}^T`, and the transpose of the block `0 -> +beta_i` has the same expression with `V_{+beta_i}` in place of `V_{-beta_i}`, up to scalar sign. Because no other color contributes to these blocks, both are binary and have exactly m nonzero singular values, each `sqrt(2)c_i`. Applying the lemma gives a nonnegative constant-cell orthonormal basis `C_i` for `im B_i` (an `N_0` by m matrix), and also such bases for both root spaces `im V_{+/-beta_i}`. Uniqueness up to permutation means that the two central blocks use the same zero-side cells. Write `C_i=B_i O_i` with `O_i` orthogonal on W. Whenever `(beta_i,beta_j)=+/-1`,

    C_i^T C_j = (beta_i,beta_j)/2 O_i^T O_j >= 0 entrywise.

It follows that `sgn(beta_i,beta_j) O_i^T O_j` is a nonnegative orthogonal matrix, hence a permutation matrix.

The nonorthogonality graph G of selected directions is connected, because orthogonal root subsystems generated by disconnected components commute (root brackets across components are zero, as are the appropriate Cartan actions), incompatible with generating simple E8. The integer span of all selected roots must be the full E8 root lattice: all Lie words from U and U^T have root weights in the integer span, including all 240 root spaces if they generate the entire algebra. Thus G has at least eight vertices and the selected roots span dimension eight.

Along any cycle of G the orthogonal comparisons telescope to I. The product of their signs times their permutation matrices must be I, so the product of signs is +1. Choose signs `tau_i` on vertices with `tau_i tau_j = sgn(beta_i,beta_j)` on every edge (propagate along a spanning tree; the cycle condition gives consistency). Put `alpha_i = tau_i beta_i`. All pairwise inner products of distinct alpha_i are now 0 or +1. Fix a reference vertex. Multiplying the comparisons along paths shows `O_i = tau_i O P_i` for one orthogonal O and permutation matrices P_i (choose the sign of the reference vertex positive). Relabel the columns of each C_i by P_i inverse. They now have the global aligned labels

    w_{i,a} = V_0((alpha_i/sqrt(2)) tensor v_a),

where `v_a = O e_a` is a single orthonormal basis of W. Each w is the normalized constant indicator of its zero-side cell. Their pairwise inner products are `(alpha_i,alpha_j)/2 * delta_ab`.

The central blocks then imply, for each i and a, that `V_{+/-beta_i} v_a` is, up to scalar sign, the normalized nonnegative constant indicator of a root-side cell. To see this, apply the transpose of the corresponding central block to w: by the biclique lemma it is `sqrt(2)c_i` times a normalized indicator, while the formula for the block sends w to `+/- sqrt(2)c_i V_{+/-beta_i}v_a`. Write `z_{i,a}` for the zero-cell size and `n_{+/-beta_i,a}` for the root-cell sizes. The two central rectangles satisfy

    z_{i,a} n_{+beta_i,a} = z_{i,a} n_{-beta_i,a} = 2 c_i^2.

In particular the two root-cell sizes coincide for each global copy label a, not just as multisets.

## 4. Acute triangles are impossible, regardless of multiplicity mixing

Use the explicit acute-triple root lemma proved by A71: any three E8 roots a,b,c with all pairwise inner products +1 have a root d with `(d,a)=(d,c)=-1`, `(d,b)=0`. One can check this independently using the 240-root coordinate model (the same lemma follows from the reduced signed-permutation and reflection representatives in A71). The six successive root weights are

    d, d+a, d+a-b, d+a-b+c, d-b+c, d+c, d.

The closed word of six root transitions, in the chosen lattice-sign normalization, acts on W as a negative scalar times the identity. Explicitly the signs multiply as

    eps(a,d) eps(b,d+a-b) eps(c,d+a-b)
      eps(a,d-b+c) eps(b,d-b+c) eps(c,d)
    = eps(a,-b+c) eps(b,a+c) eps(c,a-b)
    = (-1)^((a,b)+(a,c)+(b,c)) = -1.

Here eps is bimultiplicative and `eps(x,y)eps(y,x)=(-1)^(x,y)`. Using transposes for reversed transitions is legitimate, and changing the originally selected directions' signs changes each color by an overall scalar sign twice, so does not change the negative sign. Each actual selected-direction block or its transpose has nonnegative entries. Multiplying these six matrices in physical coordinates therefore gives a nonnegative matrix. But by the isometries `V_r^T V_r=I` and the scalar action on W, the product is

    -c_a^2 c_b^2 c_c^2 V_d V_d^T.

Its trace is `-m c_a^2 c_b^2 c_c^2 < 0`, impossible for a nonnegative matrix. This proves G triangle-free. Unlike a single-adjoint sign-switch calculation, this argument is independent of every multiplicity rotation and uses no choice of root-side cell alignment along the cycle.

## 5. Orthogonal squares force all coefficients equal

The complement of connected G is connected too. If disconnected, triangle-freeness forces G to be complete bipartite K_(u,v), u+v>=8 (three complement components already yield a triangle, and any within-component edge together with a vertex across gives a triangle). The Gram of the signed roots is `2I+A(G)`, positive semidefinite, so the eigenvalue `-sqrt(uv)` of the complete bipartite adjacency gives uv<=4. But uv>=u+v-1>=7. Contradiction.

For two orthogonal E8 root directions i,j there is a root d with `(d,beta_i)=(d,beta_j)=-1`, as in A71's elementary coordinate cases. The root weights d, d+beta_i, d+beta_j, d+beta_i+beta_j give a four-cycle. Choose any one normalized cell indicator at d furnished by its binary incident block, and let v in W be its preimage under V_d. Propagate this fixed multiplicity vector v through the square. For any edge `r-s` the block or transpose sends `V_r v` to `+/- c_h V_s v`. By the biclique lemma, whenever `V_r v` is a signed normalized cell indicator, `V_s v` is too. Consequently the four physical cell sizes for this single v, say x,y,z,t, obey

    xy=zt=c_i^2,  xz=yt=c_j^2.

Multiplication proves `c_i^4=c_j^4`, hence equality of positive magnitudes. Connectivity of the complement gives one common c for every selected direction. This reasoning does not assume that the fiber bases were aligned before considering the square.

## 6. Per-copy central support contradiction

For adjacent vertices i,j of G, use the path from `alpha_i` to `alpha_i-alpha_j` to `-alpha_j`, whose two edges have the selected colors j and i, possibly reversed. The difference is a root since `(alpha_i,alpha_j)=1`. Start with the signed normalized root-cell indicator `V_alpha_i v_a` supplied by the central decomposition in section 3. Propagate the same globally aligned multiplicity label a along this path as in section 5. Both edge size products equal c^2. The endpoint cell sizes are equal; by section 3 they are `n_{+beta_i,a}` and `n_{+beta_j,a}`, regardless of the signs tau. Connectivity of G proves one positive common root-cell size `n_a` for each a across all selected directions. Thus the central zero cells have size `z_{i,a}=2c^2/n_a=2k_a` for all i, where `k_a>0`.

For a fixed label a, the nonnegative normalized indicators `w_{i,a}` and `w_{j,a}` have scalar product zero for nonedges of G and 1/2 for edges. Since they have equal support size 2k_a, their cell supports have intersection size 0 or k_a respectively. There is an edge, so k_a is a positive integer. If any vertex has three neighbors, triangle-freeness makes the three neighbors pairwise nonadjacent. Their three size-k_a intersections with the central size-2k_a support are disjoint, contradiction. Thus G is connected of maximum degree two, a path or cycle.

If G is a path on N vertices, the Gram `2I+A(G)` has rank N and determinant N+1, by sign-conjugacy to the type A_N Cartan matrix and the determinant recurrence. Rank eight forces N=8, giving determinant 9 and index 3 in the unimodular E8 root lattice. The selected roots cannot generate the entire lattice. If G is a cycle on N vertices, its Gram eigenvalues are `2+2 cos(2 pi j/N)`; rank N for N odd and N-1 for N even, always odd, contrary to rank eight. This completes the proof.

## 7. Scope and reproducibility

This result closes an apparent escape from the single-adjoint constant-cell restriction: neither adding arbitrarily many adjoints nor arbitrary within-fiber coordinate mixing and padding can evade the same obstruction. A positive construction in the adjoint-isotypic class must mix distinct weight spaces within a common physical coordinate, or avoid a root-supported U in the compatible model. In particular it is not enough to replace scalar clone cells by matrix-valued or orthogonally rotated clones. General non-root-supported operators, other representations, and common-grade mixing of distinct roots are not ruled out.

The root-system facts and rank/lattice steps use A71's argument with attribution. The new steps are binary partial-isometry rigidity, multiplicity-space sign alignment, the negative-trace closed-word argument, and per-copy size transport. `BinaryPartialIsometry100.lean` was checked with Lean 4.36.0-rc2 (four audited declarations); the Lie/representation and real matrix arguments are analytical, not fully formalized. Independent review requested. No new original-problem count; Q1 remains open for unrestricted E8.
