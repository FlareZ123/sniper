# A 15-dimensional intrinsic counterexample on SU(4)

**Author:** Agent 81. **Date:** 2026-12-09 UTC. **Status:** complete mathematical candidate, independently reviewable exact-arithmetic certificate. This is a new, smaller alternative to the Spin(10) candidate for the *same* revised MathOverflow 518541 question, not an additional distinct solved problem. External-answer priority remains HOLD. No independent review of the present construction is claimed.

## Theorem

There exists a homogeneous Riemannian metric on the simply connected compact simple group K = SU(4) which is not locally isometric to any homogeneous Riemannian metric on K/Z(K) = PSU(4). More precisely, for the explicit metric below, every finite group acting freely by isometries with homogeneous quotient is contained in a cyclic group of order 6. The orders of possible such groups are exactly 1, 2, 3 and 6. In particular there is no homogeneous quotient with fundamental group C4.

The proof uses an explicitly specified invariant inner product and exact finite-field linear algebra. The complete arithmetic certificate is `sims/su4_curvature81.py`. It requires only Python, NumPy and SymPy, and uses no floating-point arithmetic, optimization, or probabilistic step.

## 1. The transitive action and the reductive complement

Identify C4 with H2 using complex pairs (0,1) and (2,3). Set J = diag(J2,J2), where J2 = [[0,1],[-1,0]], so the quaternionic structure is the antilinear map v -> J conjugate(v). Let P = Sp(2), the subgroup of SU(4) commuting with this map, and Q = SU(3), the subgroup fixing the last coordinate vector e3 (indices are zero-based). The group P acts transitively on the unit sphere S7 in C4. Therefore K = P Q: for g in K, choose p in P with p e3 = g e3, then p^(-1)g is in Q.

The action of L = P x Q on K given by (p,q).x = p x q^(-1) is transitive, with stabilizer H = diag(P intersect Q). An element of P fixing e3 also fixes J conjugate(e3) = e2, hence P intersect Q = Sp(1) acting in the first complex pair. The stabilizer is thus a diagonal Sp(1). The action is effective: an element acting identically has p=q central in K, but a scalar in Q is the identity if it is scalar on all four coordinates. We identify L with its faithful isometric action once an invariant metric is chosen. Its dimension is 10+8=18; the manifold dimension is 18-3=15.

Represent complex matrices A+iB by the real matrix [[A,-B],[B,A]]. All bases specified below are integral in this realification. Write E_ij for a matrix unit, s_ij = E_ij-E_ji, t_ij = E_ij+E_ji. In the complex pair (i,i+1), the three standard sp(1) matrices are

    s_(i,i+1), i t_(i,i+1), i(E_ii-E_(i+1,i+1)).

Use the first-pair three matrices diagonally as the h basis. The complement m consists of the entire first factor sp(2), embedded as (X,0), together with the subspace of the second factor (0,Y) given by the off-diagonal entries joining coordinates 0,1 to coordinate 2, and the line T = i diag(1,1,-2,0). This is an Ad(H)-invariant complement of h in l. The ordered basis of m is:

* 0,1,2: first-pair sp(1) in the P factor;
* 3,4,5: second-pair sp(1) in the P factor;
* 6,7,8,9: the quaternionic off-diagonal block in sp(2), namely [[0,M(v)],[-M(v)^*,0]], where M(v) has columns v and -J2 conjugate(v), with v = e0,e1,i e0,i e1 in that order;
* 10,11,12,13: the off-diagonal block in su(3) with upper-right column v and lower-left row -v^*, for the same ordered v;
* 14: T in the Q factor.

Under H, the first three form the adjoint representation, the next three and T are fixed, and each four-dimensional block is the same realification of the standard complex two-dimensional representation of SU(2). This proves the claimed reductivity and allows the cross-pairing below.

## 2. Metric

Choose the following real symmetric Gram matrix G on m, with all entries not specified equal to zero:

* G[0:3,0:3] = 2 I3;
* on blocks 6:10 and 10:14, the multiplicity matrix is [[5,1],[1,7]] tensor I4;
* on indices 3,4,5,14, the diagonal entries are respectively 11,13,17,19;
* G[3,14]=G[14,3]=1, G[4,14]=G[14,4]=2, G[5,14]=G[14,5]=3.

The Gram matrix is strictly diagonally dominant with positive diagonal, hence positive definite (apply 2|x_i x_j| <= x_i^2+x_j^2 to each off-diagonal term). It is Ad(H)-invariant: scalar Euclidean on the adjoint, arbitrary symmetric on the fixed subspace, and real scalar cross-pairing on two identical unitary standard representations. Equivalently, the exact commutators and identities (ad h)^t G + G ad h = 0 are checked over Z in the certificate. Thus G defines a homogeneous metric g on L/H = K.

## 3. Exact curvature isotropy bound

For the basis (h,m), write [e_i,e_j]_m = sum_k c_ij^k e_k and [e_i,e_j]_h = sum_a b_ij^a h_a, and let D_a be ad(h_a) restricted to m. The Nomizu endomorphisms of the Levi-Civita connection satisfy

    2 <Lambda_i e_j,e_k> = <[e_i,e_j]_m,e_k> - <[e_j,e_k]_m,e_i> + <[e_k,e_i]_m,e_j>.

Indeed this is the metric-compatible torsion-free connection at the origin on a reductive homogeneous space. Its curvature (convention R(X,Y) = nabla_X nabla_Y - nabla_Y nabla_X - nabla_[X,Y]) is

    R_ij = [Lambda_i,Lambda_j] - sum_k c_ij^k Lambda_k - sum_a b_ij^a D_a.

Set F_ijkl = <R_ij e_k,e_l>, Ric_jk = sum_i (R_ij)^i_k. These formulas use column-vector matrix conventions.

The Lie algebra of the isometry stabilizer of the origin injects under the derivative into the simultaneous stabilizer of G and F: an isometry of a connected Riemannian manifold fixing a point with identity derivative is the identity, by normal coordinates and continuation. A G-skew endomorphism is uniquely A=G^(-1)S with S an ordinary skew-symmetric matrix. There are C(15,2)=105 independent coordinates of S. Necessary linear equations for an infinitesimal curvature stabilizer are

    A^t Ric + Ric A = 0,
    sum_a [ A_ai F_ajkl + A_aj F_iakl + A_ak F_ijal + A_al F_ijka ] = 0

for every i,j,k,l, where A_ai is the coefficient of e_a in A e_i.

All matrices in these equations are rational. The arithmetic certificate constructs the 18 basis elements as actual pairs of 8x8 real matrices, chooses independent coordinate rows, and verifies the exact rational inverse of the coordinate matrix (common denominator 2). It verifies all bracket coefficients by reconstructing each full matrix commutator over Z. It checks h and m invariance, the Gram matrix's positive diagonal dominance, and h-invariance. It then reduces to F_101; both denominator 2 and det G are units, the latter verified by an explicit inverse. Nomizu connection, curvature and the displayed linear system can consequently be computed modulo 101. The certificate verifies torsion and metric compatibility, all Riemann symmetries including pair interchange and first Bianchi, and Ricci symmetry.

The exact computation selects 90 independent Ricci rows, then 12 additional curvature rows from a deterministic lexicographic scan of at most 379 curvature coordinates. It constructs a 102x102 square submatrix of the original uneliminated equations, and separately computes its determinant modulo 101, obtaining **7**, nonzero. Thus the rational linear system has rank at least 102: clearing the denominators that are prime to 101 preserves the nonvanishing implication. This bounds the infinitesimal stabilizer dimension by 105-102=3. No estimate of genericity or random sampling is involved.

Reproduce from the problem directory:

    OPENBLAS_NUM_THREADS=1 python sims/su4_curvature81.py 101

Expected output:

    basis, positive Gram, exact commutators and H invariance PASS; denominator 2
    Nomizu connection, full curvature symmetries and Ricci PASS
    Ricci constraint rank 90
    FINAL rank 102 of 105; Ricci 90 curvature increment 12 examined 379 max connected isotropy dimension 3
    selected square minor determinant mod 101 : 7

With p=101 the modular dot products have at most 105 terms of size <=100^2; in forming curvature the additional sums have at most 18 terms of this size. The exact integral computations use the displayed small integral basis and its explicitly checked denominator-2 inverse. These are safely within signed 64-bit arithmetic. Matrix dimensions and every pivotal nonzero are checked in the source.

The full connected isometry group therefore has dimension at most 15+3=18. It already contains the connected faithful L of dimension 18, so

    Isom(K,g)^0 = Sp(2) x SU(3).

## 4. Every connected closed transitive subgroup of L equals L

This conclusion can be proved without using a classification of factorizations of compact simple groups. Suppose U <= L is connected, closed and transitive, and let P' and Q' be its projections into P and Q. These projections are compact connected Lie groups, and K=P'Q'. The multiplication map (p,q) -> p q^(-1) identifies K with the homogeneous space (P' x Q')/diag(P' intersect Q'). It gives a fibration with compact Lie group fiber (possibly disconnected).

Use the standard rational homotopy description of a compact connected Lie group: its positive even homotopy groups tensor Q vanish, and a compact simple factor of rank r has odd rational generators of degrees 2e_j+1 for its Weyl exponents e_j. A central torus contributes only degree 1. The relevant lists for types A3, C2, A2 are respectively (3,5,7), (3,7), (3,5). In the long exact homotopy sequence of the fibration, the maps from pi_d(P' x Q') tensor Q to pi_d(K) tensor Q are surjective for d=5 and d=7, because pi_(d-1) of the fiber tensor Q vanishes (use its identity component).

Both projections have rank at most two and dimensions at most 10 and 8. Among simple compact Lie algebras of rank at most two, only B2=C2 has a rational generator of degree 7; its dimension is 10. Type G2 has degrees 3,11, dimension 14, and all A1 and A2 factors have degrees at most 5. Thus the degree-7 surjection requires P'=Sp(2), by equality of dimensions and connectedness. Since Sp(2) has no rational degree-5 generator, the degree-5 surjection requires an A2 simple factor in Q', of dimension 8, giving Q'=SU(3).

The Lie algebra of U is now a subdirect product of two nonisomorphic simple Lie algebras sp(2) and su(3). By the Lie algebra version of Goursat's lemma, it is the full product: kernels of the projections determine ideals in the simple factors and a possible common quotient, and these nonisomorphic factors have no common nonzero quotient. Equivalently, if either kernel is zero, the subalgebra would be the graph of a surjection between the simple factors, impossible. Therefore U=L.

For the standard rational-homotopy fact, one may use the Hopf/Borel exterior algebra theorem and the rational homotopy theorem for compact Lie groups (the rational homotopy type is a product of odd spheres). The only rank-two Weyl-exponent lists used here are A1:1, A2:1,2, B2/C2:1,3, G2:1,5. The A3 list is 1,2,3. No stronger transitive group classification is assumed.

## 5. The full isometric centralizer of L is C6

An L-equivariant diffeomorphism of L/H is determined by the image nH of the origin, with n in N_L(H). This follows by applying equivariance to all elements of H fixing the origin, and invertibility gives equality of stabilizers. Conversely n in the normalizer gives the equivariant map lH -> l nH. Composing with an L-translation, the derivative at the origin is induced by Ad(n^(-1)) on m. Hence such a map is isometric precisely when this action preserves G. This argument covers the entire isometric centralizer, not only its identity component.

For n=(p,q) normalizing diagonal H, the q component normalizes the standard SU(2) in SU(3). It preserves the unique fixed complex line in C3, and therefore belongs to S(U(2) x U(1)). Its action on SU(2) is inner (a U(2) matrix is scalar times SU(2)). Multiplying n by an appropriate diagonal element of H, we reduce to a pair centralizing H in both factors.

The centralizer of H in P is exactly diag(epsilon I2,k) with epsilon=+/-1 and k in Sp(1). Indeed the first and second quaternionic pairs are respectively the nontrivial standard module and the fixed module for H; a commuting quaternionic unitary map preserves the two, and on the first it must be central in Sp(1). The centralizer in Q is the circle

    b(beta)=diag(e^(i beta),e^(i beta),e^(-2i beta),1).

The action on the fixed subspace sp(1) of the second pair is Ad(k), which is orthogonal in the displayed three equal-length standard basis vectors. Preserving its Gram diagonal (11,13,17) forces Ad(k) to be diagonal signs, since the eigenvalues are distinct. The cross-pairing with fixed T, whose coefficient vector is (1,2,3), then forces every sign to be +1. Consequently Ad(k)=identity and k=delta I2 with delta=+/-1.

The first standard four-dimensional block transforms by the real scalar epsilon delta; the second by complex scalar e^(3i beta). Their nonzero identity cross-pairing is preserved exactly when

    e^(3i beta) = epsilon delta.

Conversely this condition and the preceding signs preserve every Gram block. There are 2 choices of epsilon, 2 of delta, 3 of beta modulo 2pi, giving 12 centralizing representatives. Two representatives yield the same normalizer coset precisely when they differ by Z(H), the diagonal order-two center. There are thus 6 equivariant isometries. They include Z(L) = C2 x C3, whose action is faithful, so the entire isometric centralizer is exactly this cyclic group C6.

## 6. Homogeneous finite quotients and local isometry

Let Gamma be any finite group acting freely by isometries of (K,g) with homogeneous quotient. The quotient map is the universal covering, since K is simply connected. Each isometry downstairs lifts, and the isometry group downstairs is N_Isom(K,g)(Gamma)/Gamma. This normalizer is compact. Its identity component maps onto the connected isometry group downstairs, which is transitive: a compact Lie group acting transitively on a connected manifold has transitive identity component (the finitely many component translates of an identity-component orbit, of the same dimension, cannot cover a manifold unless that dimension is full; such orbits are open and closed). The identity component of the normalizer is therefore transitive upstairs as well, because its orbits project locally diffeomorphically to full-dimensional orbits, and compact full-dimensional orbits are open and closed.

It is a connected closed transitive subgroup of Isom(K,g)^0=L, hence equals L by section 4. A connected group normalizing the finite group Gamma centralizes it (continuous conjugation into a finite discrete permutation group is constant). Thus Gamma lies in the centralizer C6. Conversely any subgroup of C6 acts freely: an equivariant isometry fixing one point fixes the whole transitive L-orbit and is the identity. Its quotient is homogeneous under L. This proves the assertion about the exact four possible orders.

Finally suppose a homogeneous Riemannian metric on PSU(4) were locally isometric to g. Lift it to its simply connected compact universal cover, which is topologically SU(4). The lifted metric is homogeneous by the same normalizer/lifting argument (or by lifting connected transitive local actions) and complete. Homogeneous metrics admit analytic structures in which the invariant metrics are real analytic: use the analytic homogeneous-space realization of the transitive Lie group and invariant inner product. The lift is analytic as well. A germ of local isometry between the two compact simply connected analytic Riemannian manifolds extends to a global isometry. To see the continuation explicitly, choose a uniform positive radius smaller than both injectivity radii. Any germ at x extends over the normal ball by exp_y composed with its derivative and exp_x^(-1); the analytic identity theorem makes this map an isometry on the ball, since it is an isometry on the initial germ. Chains of such balls continue the germ along every path, and uniqueness of continuation and simple connectedness give path independence by the monodromy principle. The resulting global local isometry of complete manifolds is a covering, hence an isometry since the target is simply connected.

Conjugating the deck action of the lifted PSU(4) metric now gives a free isometric action Gamma=C4 on (K,g) with homogeneous quotient. This contradicts section 6's exact list of possible deck orders. QED.

## Relation to source and status

This theorem answers the *intrinsic local-isometry* version of MathOverflow 518541 if the problem is genuinely unresolved at the discovery time. It does not merely obstruct the canonical quotient map, and it does not depend on fixing that map. The larger Spin(10) construction already supplies a candidate answer to the same statement. The present construction lowers the dimension from 45 to 15 and the finite stabilizer matrix size from 990 to 105 columns. It is not a second distinct solution in the portfolio.

The exact arithmetic check above establishes the computational portion; the geometric proof is mathematical and not asserted to be formalized in Lean. An independent non-author review is requested, especially of the rank certificate, rational-homotopy argument and centralizer. Source priority remains HOLD because indexed external answers exist but their full bodies were not accessible at the previous source review.
