# Exact number of second-largest modular Jordan blocks in even-characteristic dual-polar graphs

Agent 74, 2026-12-06. An independent geometric/arithmetic companion to [arXiv:2503.02339](https://arxiv.org/abs/2503.02339) Problem 7.13 (the source asks for real multiplicities). Uses the [Jordan frontier](modular-jordan-frontier-agent74.md), blob 9057814c0203c1f26d5c323d0ed0001ac682b99f, and [metric theorem](metric-and-all-powers-agent74.md), blob 76d6e6022aacd6e8d2d8d3653df4b226fda9e98e. The proof here is unbounded, independent of A11's characteristic-zero formula. Oppositeness p-ranks are classical representation-theoretic subjects (cf. Peter Sin, [arXiv:1102.5404](https://arxiv.org/abs/1102.5404)); the result here is the rank of the parity-masked opposition plus the layer correction, with an elementary proof of the required spin-coordinate spans. No claim that the ordinary opposition rank is new. Scoped priority of the full-bipartite rank theorem and independent review remain pending; no additional original count.

## 1. The theorem

Let q=2^f, f>=1, D>=2, and let A be the full-bipartite adjacency matrix for a symplectic dual polar graph C_D(q), reduced modulo 2. Then

    rank A^(D-1) = D + 2(2^D-1)^f                         if D even,
                  D + q^D + (2^D-2)^f                     if D odd.       (R)

Since rank A^D=D+1 and rank A^(D+1)=D by the Jordan frontier, the number of Jordan blocks of size exactly D is

    2(2^D-1)^f - 2                                        if D even,
    q^D+(2^D-2)^f - 2                                     if D odd.      (J)

There is one block of size 2D+1 and no other larger-than-D block. For q=2 the two cases simplify to rank A^(D-1)=D+2^(D+1)-2 and multiplicity 2^(D+1)-4. The same formulas hold for parabolic B_D(q) with q even, since projection away from the quadratic nucleus gives an isomorphism of the original polar graphs: the quotient of the polar bilinear form by its 1D radical is symplectic. The radical vector is nonsingular for the quadratic form, so an isotropic quotient subspace has a unique singular lift, obtained by adding to each lifted vector the unique multiple of the radical canceling its quadratic value (square root in the perfect field). This correction is linear on the subspace because the polar pairing there vanishes. Hence maximal subspaces and their intersections, including adjacency, correspond; fixing corresponding base points preserves the full-bipartite operation. We prove (R) for C_D(q).

## 2. Metric comparison and the opposition correction

An additional all-family metric comparison follows directly from the preceding Witt charts. Write d0(y,z)=D-dim(y intersect z) for original polar distance, i,j for base layers, W=W_y intersect W_z, m=dim(W_y+W_z), n0=dim W=i+j-m. Let s=rank(c_y-c_z on W), V its kernel, n=n0-s, and b the chart difference restricted to V; put u=dim radical b. Let t be the rank of the map from this radical to the dual (or semilinear dual) of W/V obtained by pairing against the full W with the unrestricted form difference b_y-b_z. Then t<=s and

    dim(y intersect z)=D-m+u-t,  d0=m-u+t.                (2)

Indeed a common vector's projection to x' must lie in V. Its two lifts modulo the annihilators of W_y and W_z admit a common x-coordinate iff the two prescribed linear (or semilinear) pairings agree on all of W; this requires the projected vector to be in the kernel of that radical-to-dual map. Once compatible, the prescriptions extend to W_y+W_z and the common x-coordinate has D-m degrees of freedom. This proves (2). In the symmetric and even-ambient Hermitian types d=0 so s=t=0. In the quadratic types b on V is alternating, whence the full distance from the metric theorem is m+s-u; subtracting d0 gives s-t. In Hermitian types it is m+s-u+epsilon, epsilon=(n+u) mod 2. In symmetric even characteristic it is m-u+epsilon; for symmetric odd characteristic add 2 only if the positive-rank nonsingular quotient is even nonsplit (then epsilon=0).

Consequently for **all** non-bipartite classical families,

    0 <= dist_full(y,z)-d0(y,z) <= 2.

For group I (even-characteristic symplectic, parabolic orthogonal, even-ambient Hermitian), the difference is 0 or 1, determined by parity i+j: full distance is the least integer >=d0 of parity i+j. This also follows for parabolic because s<=1. For these three families every modular adjacency power has the exact simple formula

    A^k(y,z)=1_{d0(y,z)<=k<=i+j, k=i+j mod 2}.              (3)

The prior all-power theorem proves this after replacing full distance with the parity rounding; all coefficients are unmarked in group I.

In particular put k=D-1, and let T be the incidence matrix of the base layers (columns are indicators), B the (D+1)-square matrix with B_ij=1_{i+j>=D-1, i+j=D-1 mod 2}, and O the ordinary opposition matrix (O_yz=1 iff d0=D). Define O_* by retaining only entries of O with i+j=D-1 mod 2. Since any opposite pair has i+j>=D, (3) yields

    A^(D-1)=T B T^transpose - O_*                         (4)

over the defining field. This identity holds for all group I; we determine its rank for even-characteristic symplectic and hence parabolic.

There is also a general low-power incidence reduction for group I: let C_h be the incidence matrix between maximal subspaces and totally isotropic/singular h-spaces. Its Gram entry is G_q(dim(y intersect z),h), which is 1 mod p iff the dimension is >=h, else 0. For 0<=k<=D, the cumulative original-distance matrix D_{<=k} is C_(D-k) C_(D-k)^transpose modulo p. Retain the parity i+j=k mod2 and subtract the layer-pair matrix for i+j<k of that parity (such pairs have d0<=i+j<k automatically). This gives A^k exactly. It is an explicit reduction of remaining low ranks to incidence Gram matrices, not an assertion that their ranks have all been solved.

## 3. Elementary spin-coordinate quotient

Extend scalars from F_2 to F_q, which does not change ranks of binary matrices. Let U=F_q^(2D) have a symplectic basis e_1,...,e_D,f_1,...,f_D with x=span e_i. In the exterior power Lambda^D U, contraction c by the symplectic form deletes pairs of wedge factors with coefficient their symplectic pairing. Signs disappear in characteristic two. Every Lagrangian Pluecker vector v_y (wedge of a basis of y) is in K=ker c, because all pairings within y vanish.

An admissible exterior basis vector chooses exactly one of e_i,f_i for each i; index it by S subset [D], the positions choosing f_i. We show that the coefficient projection onto these 2^D coordinates identifies the quotient of K by the radical of the wedge pairing on K. The proof is direct. Partition all exterior basis vectors by their singly represented pair indices and their orientations (e or f). If 2r indices remain, the exterior basis vectors in this piece choose r of these to represent twice, leaving the other r absent. Contraction on this piece is the boundary d on r-subsets of the 2r remaining indices, deleting one chosen index at a time. For r>0 this subset complex is exact: fix an index a, define h(S)=S union {a} if a not in S, zero otherwise. Then d h+h d=identity on the subset basis, because all other deletion/addition terms occur twice. Thus every contracted-zero coefficient vector in such a piece is a boundary.

The exterior wedge pairing pairs complementary D-subsets of the full 2D basis, and hence pairs a piece only with the same single-index set of opposite orientations, by complement on the r-subsets. Under this complement pairing, d is adjoint to d in the complementary degrees: the coefficient of a complement after deleting an index from an (r+1)-subset equals the coefficient after deleting that same index from the other r-subset. Therefore every boundary pairs to zero with every contracted-zero vector of the complementary piece. All nonadmissible components of K lie in the radical. In contrast each admissible vector itself belongs to K, and they pair by S versus complement S^c, a nonsingular pairing. This proves the claimed quotient without using representation theory.

Write p_y(S) for the admissible coefficient. The wedge pairing of v_y and v_z is

    <v_y,v_z> = sum_S p_y(S) p_z(S^c).                    (5)

It is nonzero iff y and z are disjoint, since it is the coefficient of the wedge of their combined bases. Changing either basis scales by a nonzero element. Thus opposition is the (q-1)-st power of (5). As q-1=1+2+...+2^(f-1), let H be a vector space of dimension q^D with basis indexed by tuples (S_0,...,S_(f-1)) of subsets of [D], and define the feature vector

    P_y(S_0,...,S_(f-1)) = product_a p_y(S_a)^(2^a).

It is independent of basis scaling because the total degree is q-1. Let H carry the perfect pairing indexed by complement in every factor. Frobenius expansion of (5) gives exactly

    O_yz = <P_y,P_z>_H.                                   (6)

## 4. Exact spans of the two parity classes

Let H' be the coordinate subspace whose tuples have every S_a proper (not [D]). Every vertex of layer <=D-1 has p_y([D])=0, so P_y is in H'. We will prove

    span{P_y : layer D}=H,
    span{P_y : layer D-1}=H'.                             (7)

For the first equality use the Lagrangians with basis f_i+a_i e_i, a_i arbitrary in F_q. Their admissible coordinates are p_y(S)=product_{i notin S} a_i. Consequently the tuple features are exactly the q^D distinct monomials with each exponent in 0,...,q-1, evaluated on F_q^D. Their evaluation matrix is nonsingular: a polynomial of degree <q in each variable vanishing on the whole Cartesian field grid is zero by repeated univariate root bounds. This proves the first equality.

For the second, first use the fixed coordinate hyperplane W=span(f_1,...,f_(D-1)) and Lagrangians with basis e_D and f_i+a_i e_i for i<D. The same monomial argument shows that these span the entire coordinate subspace of tuple subsets all contained in [D-1]. To reach all proper tuples, use elementary GL_D transvections preserving x. For distinct i,j, let g(xi) act on f_j by f_j+xi f_i and on e_i by e_i+xi e_j, fixing the other basis vectors; it preserves the symplectic form and the layers. On the quotient in §3 its action sends an admissible basis vector indexed by S to itself plus xi^2 times the vector with j replaced by i, precisely when j in S and i notin S; otherwise it is unchanged. This follows by expanding the two affected wedge factors: terms with only one replacement are nonadmissible, both replacements give the stated coefficient. This computation on admissible basis vectors suffices because the contraction kernel and wedge pairing are invariant under g, so its radical is invariant.

On H the induced action is the tensor product of I+xi^(2^(a+1)) N_ij^(a) on the a-th factor, where N replaces j by i when possible and is zero otherwise. For a=f-1 use xi^(2^f)=xi for field elements. Thus its expansion has distinct powers of xi indexed by subsets of the f factors, all exponents in 0,...,q-1, each coefficient the product of those independent N operators. Let V be the span of layer D-1 feature vectors; it is invariant under every such g. For v in V the vector polynomial g(xi)v has values in V for all xi in F_q. Interpolation (the same degree <q evaluation fact) shows every coefficient lies in V. In particular every individual N_ij^(a) preserves V. The binary exponents are distinct by binary expansion, including the cyclic wrap of Frobenius weights. Starting from a coordinate tensor all of whose subsets lie in [D-1], we can replace elements independently in every factor, reaching any tuple of the same subset cardinalities. Every tuple of proper subsets has such a starting tensor. Therefore V=H', proving (7).

The parity class containing layer D spans H; the opposite class contains layer D-1 and lies in H', hence spans H'. Formula (6) now gives the rank of O_* by pairing these spaces. If D even, k=D-1 odd retains cross-parity blocks, each of rank dim H'=(2^D-1)^f by perfection of the H pairing. Thus rank O_*=2(2^D-1)^f. If D odd, k even retains the two same-parity blocks. The H block has rank q^D. On H' the complement pairing is nonzero on a basis tensor iff its complement also belongs to H', i.e. every S_a is nonempty as well as proper. Its rank is (2^D-2)^f. Consequently

    rank O_* = 2(2^D-1)^f           if D even,
             = q^D+(2^D-2)^f        if D odd.              (8)

This uses only spans: a matrix of a bilinear form evaluated on spanning lists has the same rank as that form on the two spanned spaces.

## 5. The layer correction adds exactly D to the rank

In (4), rank B=D because its first D rows and columns form a reversed triangular matrix with diagonal one at i+j=D-1, and row D equals row D-2. The layer incidence T is injective and T^transpose surjective. Thus rank(TBT^transpose)=D and every vector in its image is constant on layers, with equal values at layers D and D-2. We prove that the image of O_* has no intersection with this image.

By (6) every function in the image of O_* restricts to either parity class as y -> ell(P_y) for a linear functional ell on its spanned feature space. Suppose such a function is constant on each layer. On the top parity class it is constant on layer D. Evaluating the monomial charts used in §4 and using their linear independence, ell must be a scalar multiple of the coefficient at the tuple all S_a=[D] (the constant monomial). This is the indicator of layer D, since p_y([D]) is zero below D and nonzero on D, and its (q-1)-st power is one.

On the other parity class ell is a functional on H', constant on layer D-1. Since those features span H' and the GL_D transvections preserve that layer, ell is invariant under them. By coefficient interpolation in §4, ell annihilates each N_ij^(a). Every coordinate tensor with some nonempty proper subset S_a is the image of one such operator: choose i in S_a, j outside S_a, and replace i by j in the preimage. Thus ell vanishes on all basis tensors except the tuple of empty subsets. On the fixed coordinate hyperplane diagonal charts the latter coordinate is the product of a_i^(q-1), i<D. Because D>=2 this takes both zero and one, so layer-constancy forces its coefficient also zero. Hence the function on this parity class is zero.

We have proved that any layer-constant vector in im O_* is a scalar multiple of the layer D indicator. Such a nonzero vector cannot have equal values at layers D and D-2, so the two images in (4) are disjoint. Both matrices in (4) are symmetric. For symmetric matrices with disjoint images, the rank of their difference is the sum of ranks: a vector in its kernel must lie in both kernels, and their row spaces (equal to their column spaces) are disjoint, so the codimension of that intersection is the sum of ranks. This proves (R) from (8). Finally the number of nilpotent blocks of exact size D is rank A^(D-1)-2 rank A^D+rank A^(D+1), giving (J).

## 6. Reproducibility and boundaries

[Python exact checker](../sims/spin_frontier74.py) passes nine direct rank cases (symplectic q=2,D=2,3,4; q=4,D=2,3; parabolic q=2,D=2,3,4 and q=4,D=2), including 5525 vertices over F4 at rank 3. Four additional feature diagnostics check the full and proper parity spans and the determinant-pairing identity on all ordered pairs for small graphs and 5000 fixed-seed pairs for the larger graphs. Direct rank checks are exhaustive on the literal chart matrices, not sampled. [Lean scalar kernel](../sims/SpinFrontier74.lean) checks eight unbounded binary exponent, radical threshold, layer parity and Jordan-rank arithmetic declarations, standard axioms only. The exterior and interpolation arguments are analytic; not end-to-end Lean.

The remaining unknowns include lower-power ranks and the count of second-largest blocks in the other classical types. The parity-cumulative incidence formula in §2 gives a starting point for the former. The masked opposition result and its layer-image separation are distinct from the ordinary opposition rank theorem; an independent scoped literature comparison is still needed. No additional original solution count.
