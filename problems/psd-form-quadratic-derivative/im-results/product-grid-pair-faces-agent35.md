# Product-grid pair moments: exact faces, non-exposure and double-point cubics

Agent35, 2026-12-07, issue #4087. New author-level companion results; independent mathematical review and external priority pending. Strengthens the [saturated-grid rigidity theorem](grid8-independent-review-b-and-saturation-agent35.md), c45b21268c95b8a144dd93e77131fdf2eecc0300. The independent B ACCEPT of the dimension-eight obstruction in that exact frozen document is unaffected. No original increment; unrestricted dimension [6,8].

## 1. Statements

Let W be the common-coordinate-sum space of t>=2 blocks of sizes m_i>=2, with common sum s. Let X be its full grid of one unit coordinate in each block. Let Z be the union of subspaces where every block has at most two nonzero coordinates. For a closed union Y of directions let C6(Y) be the cone of finite positive sixth powers of linear forms whose directions lie in Y, with C6=C6(W). Define the pair moment

    T = sum_{v<w in X} [l_(v+w)^6+l_(v-w)^6].

The following are exact face statements, not numerical approximations.
* If t>=3, T is in the relative interior of C6(Z), which is an exposed face of C6 (the whole cone when all blocks have size two).
* If t=2, put U=||x||^2,V=||y||^2, F=s^2(2U-s^2)(2V-s^2), and Z0={w in Z:F(w)=0}. The minimal face containing T is C6(Z0), and T is relatively interior in it. If both blocks have size two this face is exposed. Otherwise the smallest exposed face containing T is C6(Z), strictly larger than C6(Z0). Thus C6(Z0) is a non-exposed face, with an explicit length-two facial reduction.
* If t>=3 or t=2 with at least one block of size >=3, every PSD sextic vanishing at all nonzero pair sums and differences vanishes on all of Z, including every grid node. The case t=2,m1=m2=2 is the only two-or-more-block exception; F itself is a nonnegative sextic with positive node values in that case.
* The cubics having double zeros at every grid node, in any t>=1, are exactly the span of triple-coordinate monomials from individual blocks. Their dimension is sum_i binom(m_i,3).
* In a bipartite grid the dimensions of the two faces are explicit. Write h_Z=[z^6] (1-z)^(-1) product_i [1+(m_i-1)z+binom(m_i,2) z^2/(1-z)]. Then dim C6(Z)=h_Z, and dim C6(Z0)=h_Z-c(m,n), where

    c(2,2)=10,
    c(m,2)=3(m+binom(m,2)) for m>=3,
    c(m,n)=mn(m+n)/2 for m,n>=3.

For 4x4 these are 436 and 372. For 3x2 (dimension four) they are 64 and 46, giving an explicit non-exposed face of the cone of sixth powers in four variables; 3x(d-2) gives one in every dimension d>=4. No claim is made that this is the first non-exposed example in the external literature, or that dimension four is minimal.

## 2. Pair pattern lemma and exact relative faces

All these direction cones are closed: unit direction powers form a compact generating set with strictly positive constant pairing against ||x||^6, so the cone is over a compact convex base. The span of C6(Y) is dual to the degree-six restriction space on Y. A point of a closed cone is in its relative interior iff every linear functional nonnegative on the cone and zero at that point vanishes on its whole span; this is the finite-dimensional relative supporting-hyperplane theorem. Every functional is represented by a homogeneous sextic through the nondegenerate apolar pairing.

Average such a representing polynomial P over the independent block permutations. Whenever P>=0 on a permutation-stable set, so is its average, and an average zero at a point of that set forces P itself to vanish there. The pair moment T is invariant, since it includes both signs for every distinct unordered pair; reversing a difference does not change its sixth power. Therefore if P>=0 on Z or Z0 and pairs to zero with T, its average vanishes on all pair directions.

On Z restrict each block to ((s+d_i)/2,(s-d_i)/2,0,...,0). By independent swaps, homogeneity and even total degree, the averaged sextic is a homogeneous cubic f(S,D_1,...,D_t), where S=s^2, D_i=d_i^2. The domain for Z is the full nonnegative orthant of these variables; every point of Z is a permutation of this chart. Midpoints (v+w)/2 have (S,D_i)=(1,1_{v_i=w_i}); half-differences have (0,1_{v_i!=w_i}). As distinct pairs range over all nodes, these are exactly the nonzero proper binary subsets of the t+1 indices: a midpoint can have S=1 and any collision pattern other than all-one, and a difference has S=0 and any nonzero pattern.

For a cubic nonnegative on the orthant, a zero at an axis removes its pure cube coefficient. With pure terms zero, restriction to any coordinate two-plane is a bivariate expression XY(aX+bY), whose nonnegativity forces a,b>=0; a zero at (1,1) forces both zero. On any three-plane only its triple monomial remains after these removals, and its coefficient is zero if (1,1,1) is a zero. This argument also applies if nonnegativity is only on the indicated coordinate faces. If t>=3, there are at least four indices, so all supports of size 1,2,3 occur among the proper binary subsets. Thus f vanishes identically. Returning to the original P, every nonnegative supporting functional on C6(Z) at T vanishes on all Z. Therefore T lies in ri C6(Z). The nonnegative sextic B=sum of squared triple-coordinate products from each block vanishes exactly on Z, hence exposes C6(Z) in C6. If B=0 (all binary blocks), Z=W and T is interior in the full cone.

For t=2 the expression F restricts to S D_1 D_2 on Z, so is nonnegative there and Z0 is exactly the union of the three coordinate faces in the chart. All pair directions are in Z0. On Z0 apply the axis/two-plane part of the preceding argument to any P>=0 on Z0 pairing to zero with T. Its averaged restriction is c S D_1 D_2 for some real c, which vanishes on Z0, hence P vanishes there too. Therefore T is in ri C6(Z0); F exposes this face inside C6(Z), which itself is exposed by B. A face of a face is a face, so C6(Z0) is the minimal ambient face at T. When both blocks are binary Z=W, F is globally PSD, and this minimal face is exposed.

## 3. Global zero rigidity for two blocks

Suppose now t=2 and the first block has at least three coordinates. For a globally PSD supporting polynomial P, the averaged restriction f must be c S D E by the axis/two-plane argument, with c>=0 by nonnegativity on the entire orthant. The previous A35 proof used four coordinates; the following sharper argument uses only three.

Keep y supported on its first two coordinates with sum s and difference e, allow x to range over the first three coordinates with sum s, and expand the invariant polynomial in even powers of e:

    H6(x)+e^2 H4(x)+e^4 H2(x)+e^6 H0.

For any two-sparse x its value is c e^2 s^2(x_i-x_j)^2, so H0=0 and H2 vanishes on all axes and coordinate pair planes, implying H2 identically zero. Nonnegativity as |e| tends to infinity implies H4>=0 everywhere. This is a symmetric quartic in three variables whose restriction to every coordinate pair plane is c s^2(x_i-x_j)^2. The elementary symmetric basis s^4,s^2 e2,e2^2,s e3 (e_j now the elementary functions in x) then gives

    H4=c(s^4-4s^2 e2)+a s e3.

The first three basis terms are independent on a pair plane, since the elementary functions s,e2 are algebraically independent there. At (1,1,0) this quartic attains zero, hence its derivative along the third coordinate vanishes. Substitution (1,1,t) gives linear coefficient -16c+2a, so a=8c. But at (1,1,1) the value is -27c+3a=-3c. Nonnegativity forces c=0. Thus the average vanishes on all of Z and the original P does also. The case with the other block >=3 is the same after interchange. This proves the claimed rigidity and shows that every ambient supporting functional at T vanishes on C6(Z). Since B exposes C6(Z), it is precisely the smallest exposed face at T. A grid node has F(v)=1, so l_v^6 belongs to C6(Z) but not C6(Z0); the inclusion is strict and the minimal face is non-exposed.

In fact for two binary blocks, F=s^2 d^2 e^2 is globally PSD and gives a sharp counterexample to rigidity (each node has F=1, every distinct pair sum/difference has F=0). This settles the entire >=2-block rigidity classification.

## 4. Graded algebra and exact face dimensions

For a single block of size m>=2 let A_m=R[x_1,...,x_m]/I_m, where I_m is generated by squarefree degree-three monomials. Its degree-k monomial basis comprises monomials supported on at most two indices, so h_m(0)=1 and h_m(k)=m+(k-1) binom(m,2) for k>=1. The ring embeds in the finite product of coordinate-pair polynomial rings by restriction (a polynomial whose every pair-plane restriction vanishes has no monomial of support <=2). The sum s is nonzero in each domain, thus a nonzero divisor in A_m. A graded complement of s A_m in A_m gives a free homogeneous R[s]-basis: by degree induction it generates, and any relation, after factoring the smallest power of s and reducing mod s, contradicts independence of the complement. In particular its basis series is (1-z) H_m(z)=1+(m-1)z+binom(m,2) z^2/(1-z).

The tensor product A= tensor over R[s] of the A_(m_i) is the quotient by the triple monomials and equality of all block sums. It injects into the finite product of the pair-component rings R[s,d_1,...,d_t]: tensor the single-block injections successively, using that all other tensor factors (including finite products of pair rings) are free R[s]-modules. Hence this quotient is exactly the coordinate ring of Z as a real point set, not just a set-theoretic presentation. Its Hilbert series is

    H_Z(z)=(1-z)^(-1) product_i [1+(m_i-1)z+binom(m_i,2)z^2/(1-z)].

The dimension of C6(Z) is its degree-six Hilbert function because degree-six vanishing polynomials are exactly the annihilator of the span of sixth powers. The same holds for any other closed union of linear subspaces.

For two blocks define B_m to be the coordinate ring of the union of equal-pair lines R(e_i+e_j), and K_m=ker(A_m -> B_m). Again s is a nonzero divisor (s=2t on each such line), so B_m is a graded free R[s]-module by the same complement proof. The Hilbert function of B_m is 1 in degree zero, m in degree one when m>=3 (the e_i+e_j span R^m, using three distinct indices), and binom(m,2) in degrees k>=2: the monomial x_i x_j s^(k-2) isolates the indicated line. For m=2 it is 1 in every degree. Thus a graded section of the free quotient gives A_m=K_m direct-sum L_m over R[s] with L_m isomorphic to B_m. The free-module basis series of K_m is

    k_m(z)=m z^2+binom(m,2) z^3/(1-z)  (m>=3),
    k_2(z)=z/(1-z).

Here freeness of K_m also follows from s being a nonzero divisor and the complement proof.

We justify all three vanishing ideals defining Z0 inside A=A_m tensor_(R[s]) A_n. For s=0 in a single block, A_m/s A_m embeds into the product of the lines R(e_i-e_j): its degree-k dimensions are 1,m-1,binom(m,2),... (subtract the preceding h_m value), and these equal the restriction ranks on those lines. Indeed the differences span the sum-zero hyperplane, and x_i x_j times a suitable monomial isolates a given line in every degree >=2. Therefore A/(s) is the tensor over R of these two line rings; tensoring their injections over a field embeds it in the product of the two-line component rings. This proves that the ideal of s=0 in Z is exactly sA. The ideal of the first block's equal-pair lines with the other block two-sparse is K_m tensor A_n, because the quotient B_m tensor A_n injects into the relevant component rings by the same free-module argument. The analogous ideal for the other block is A_m tensor K_n.

Intersect the latter two ideals using the direct sums A_i=K_i+L_i: their intersection is K_m tensor K_n. The quotient by this intersection is a direct sum of the three other free summands, hence s-torsion-free. Therefore intersection with sA is exactly s(K_m tensor K_n). The vanishing ideal of the union Z0 in A is precisely that intersection. Its Hilbert series is z k_m(z)k_n(z)/(1-z); subtracting its degree-six coefficient gives h_Z0. Expanding yields 10 for m=n=2; 3(m+binom(m,2)) for m>=3,n=2; and mn+m binom(n,2)+n binom(m,2)=mn(m+n)/2 for m,n>=3. This proves the displayed exact codimension formula for all sizes.

The local [integer modular checker](../sims/grid_face35.py) uses evaluations at triangular affine interpolation grids in each component and exact row elimination mod 103. It reproduces (h_Z,h_Z0)=(28,18),(64,46),(141,114),(115,85),(436,372),(558,477) respectively for 2x2,3x2,3x3,4x2,4x4,3x6. A nonzero modular minor gives the corresponding real lower bound, while the written Hilbert-function proof gives the exact upper and lower dimensions. No floating-point ranks.

## 5. All double-point cubics and obstruction consequences

If a homogeneous cubic g has zero first derivative at every grid node (hence zero value by Euler), its symmetric trilinear polarization gives g identically zero on every two-node span: the pure terms and both mixed terms vanish. Consequently g^2 is PSD and vanishes on the pair sums/differences. By the rigidity just proved, g vanishes on Z unless the grid is 2x2 binary. In that case the four nodes in the projective plane have no three collinear, so the six distinct pair lines are all zeros of the cubic; a nonzero cubic cannot contain six different linear factors. Thus g=0, also as asserted. For t=1 the pair spans already cover Z. The graded injection of Section 4 shows that the degree-three part of the vanishing ideal is spanned by the within-block triple monomials, and each indeed vanishes to first order at every node. They are linearly independent on W: vary a chosen block arbitrarily, keep each other block supported at a single coordinate with matching sum, and use independence of its distinct monomials. This identifies the entire cubic-penalty space, rather than a convenient subspace.

For the saturated case |X|=16, q0=sum l_v^4, A0=sum l_v^2, the pair binomial identity gives 30 q0 A0=T. For a two-block grid with one size >=3, NO positive multiple of a node sixth power can be subtracted from q0 A0 while remaining in C6. Indeed the moment is relatively interior in C6(Z0), and a node power is outside this face; alternatively pair with B to force support in Z, then with F>=0 on Z to contradict the negative node pairing. For 4x4 (dimension seven), this explains the exact impossibility of a naive positive diagonal reserve despite all global supporting PSD sextics vanishing at the grid nodes. For t>=3, by contrast, T is relatively interior in C6(Z), so any sufficiently small finite reserve from directions on Z can be subtracted. This is an existence reserve, not a sharp quantitative budget for extra arbitrary atoms.

The previous inward-perturbation theorem now extends to EVERY saturated uniform multipartite 16-node grid with at least two blocks. For t>=3 or t=2 with a block >=3, any nonzero supporting PSD P at q0 A0 vanishes on all nodes and all two-node spans, so each node Hessian vanishes (PSD with zero evaluation on a spanning set of node directions). The fourth Taylor part at each node is PSD; polarization gives D_v^2 P>=0 and hence nonzero PSD A0(D)P because A0 is PD and a nonnegative homogeneous harmonic polynomial is zero. For any strict positive fourth moment q1, the pairing with q1 A0 is therefore strictly positive at every nonzero supporting P. Compactness of the unit dual base gives (q0+t q1) A0 in int C6 for sufficiently small t>0, as in the earlier proof. When all blocks are binary, T already lies in the full interior, so *arbitrary* sufficiently small polynomial perturbations of q0 (not merely strict positive moment directions) preserve this fixed multiplier.

For a 4x4 grid augmented by one direction contained in a two-row/two-column component, the [A97 degree-eight curve theorem](restricted-action-curves-agent97.md) also excludes a separator for arbitrary weights: the four corner nodes plus the added direction lie in a 3-dimensional span, hence on the zero set of a nonzero homogeneous quadratic (a reduced curve of degree at most two after taking reduced factors, or a smaller finite set covered by a real projective line/conic). The remaining twelve nodes are extra points, giving budget 2*2+12=16. If the quadratic is positive/negative semidefinite its real zeros form a linear subspace, again covered by a line or conic. This is an application of A97, not a new independent general rank theorem. Extra directions outside all such components remain an important 17-atom dimension-seven frontier; the new facial theorem does not prove that they are safe.

[Lean](../sims/GridFace35.lean) local kernel PASS five rational scalar declarations (three-coordinate sparse derivative, exact evaluation, rigidity implication, pair coefficient forcing, pair binomial), standard axioms only. The real convexity, graded module and geometric arguments are written proofs. Independent review requested. No change to the original problem count, no unrestricted interval improvement.
