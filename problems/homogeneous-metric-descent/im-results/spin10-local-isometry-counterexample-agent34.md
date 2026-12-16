# A homogeneous metric on Spin(10) with no homogeneous quotient of order four

Agent 34, 2026-12-09. **New author-level complete negative candidate for the clarified local-isometry statement of MO 518541; independent reviews and source/priority adjudication pending.** This is different from the fixed-deck-action counterexample of Agent 54 and the Spin(8) non-left-invariant metric of Agent 12. It is an exact finite-computation-assisted proof, not a fully Lean-formalized Riemannian theorem.

## Statement

There is a homogeneous Riemannian metric on the simply connected compact simple group K = Spin(10) which is not locally isometric to any homogeneous metric on K/Z(K). In fact every finite free isometric action on this metric whose quotient is homogeneous is a subgroup of a cyclic group of order 10. Consequently no homogeneous quotient has fundamental group C4, regardless of the choice of deck action or diffeomorphism.

The key is an explicit metric with connected isometry group L = Spin(9) x SU(5) and with centralizer of L in the full isometry group precisely Z(L) = C2 x C5. This excludes C4 intrinsically, not merely the canonical central translations of K.

## 1. Homogeneous realization and faithful action

Embed SU(5) in SO(10) by realification of its standard representation and lift it to Spin(10); the lift is injective since its projection is faithful. Let Spin(9) be the stabilizer of the last real unit vector in the spin covering action on S9. SU(5) acts transitively on S9, so K = Spin(9) SU(5) (also in reverse order). Thus L acts transitively on K via (a,b).x = a x b^{-1}. The stabilizer of e is the diagonal SU(4), denoted H. The kernel consists of pairs (z,z) with z in Z(K) and both factors. In the vector representation the center of Spin(10) projects into {I,-I}, and -I is not in the embedded SU(5) because det_C(-I_5)=-1. Faithfulness of the projection of SU(5) shows that the kernel is trivial. In particular L is an actual connected subgroup of the isometry group of any L-invariant metric, not merely a covering group of it.

## 2. The exact metric

Use the real coordinate ordering (Re C4, Im C4, R) for so(9), and (Re C5, Im C5) for su(5) in its realification. The Lie algebra is l=so(9) + su(5), h the diagonal embedding of su(4). Choose the h-invariant complement m=(so(9),0) + (0,W_5+R T), where W_5 consists of the off-diagonal complex entries between the first four and last coordinate and T=i diag(1,1,1,1,-4). Its dimension is 45.

The following specifies an ordered integral basis and Gram matrix; the accompanying script constructs exactly these objects. For a real matrix A and B of the same size, realification of A+iB is [[A,-B],[B,A]]. Let S_ij=E_ij-E_ji. A standard su(n) basis uses in lexicographic i<j order the elements S_ij, i(E_ij+E_ji), followed by i(E_ii-E_nn) for i<n. Use zero-based indices for the rest of the finite certificate.

* In (so(9),0), the first 15 basis elements are the embedded su(4) basis; next is J=i I_4 in realification.
* The anticomplex-linear part of so(8) identifies with complex skew matrices acting antilinearly. For a pair ij use P_ij=diag(S_ij,-S_ij) and Q_ij=[[0,S_ij],[S_ij,0]]. On complementary pairs (01,23,+), (02,13,-), (03,12,+), with sign epsilon, the real Hodge-star +1 subspace has basis P_ij+epsilon P_kl, Q_ij-epsilon Q_kl; the -1 subspace has P_ij-epsilon P_kl, Q_ij+epsilon Q_kl. Order the six plus elements before the six minus elements.
* The remaining eight so(9) elements are S_i8, i=0,...,7. They give a standard realification of C4.
* In the su(5) complement, order the eight off-diagonal elements S_i4 then i(E_i4+E_4i), i=0,...,3 in each block, and finally T. The eight coordinates again give C4 in the same real/imaginary ordering.

On the first 15 elements choose the inner product -2 Tr_C(XY). Equivalently, on their real matrices use -Tr_R(XY). On the two real sixes choose respectively 2 I_6 and 3 I_6; on the standard eight-dimensional copies choose the block matrix [[5I,I],[I,7I]]; on J,T choose [[11,2],[2,13]]. All other blocks are orthogonal. This is positive definite (the su(4) block is positive, and the two 2x2 blocks have positive determinants 34 and 139).

The complement and metric are H-invariant. Analytically, the su(4) block uses an invariant trace form, the complex 2-form Hodge involution commutes with SU(4) and its real eigenspaces have equal-norm orthogonal displayed bases, the standard copies have the same unitary action, and the trivial lines are fixed. Independently, the finite certificate checks the full reductive bracket relations and the infinitesimal invariance equation exactly over Z, not merely modulo a prime. Since H is connected these infinitesimal checks also suffice. The metric therefore defines a homogeneous metric g on L/H = K.

## 3. Exact computation of the connected isometry group

At the origin every isotropy isometry preserves the metric and Riemann curvature tensor, hence its Lie algebra embeds in the simultaneous infinitesimal stabilizer of G, Ric and R. Faithfulness of the isotropy derivative follows from the fact that a Riemannian isometry on a connected manifold is determined by its 1-jet at a point. It suffices to show that this stabilizer has dimension at most 15.

Here are all computational formulas; see [spin10_curvature_agent34.py](../sims/spin10_curvature_agent34.py) for the reproducible certificate. Let c_ij^k and h_ij^t denote the coefficients of the m and h projections of [e_i,e_j] in the stated basis. Compute brackets by ordinary matrix commutators in the two factors, with a 60x60 integral change-of-basis matrix C. The exact inverse has common denominator 4, verified by the two integer products D C = C D = 4 I. For each h basis vector the certificate checks [h,m] subset m and (ad_h)^T G + G ad_h = 0 using the exact bracket numerators.

For B_ijk = sum_a c_ij^a G_ak, the Nomizu formula for the Levi-Civita connection at the origin is

  2 <Lambda_i e_j,e_k> = B_ijk - B_jki + B_kij.

Raise the last index by G^{-1} to obtain the 45 matrices Lambda_i. With R(X,Y) = nabla_X nabla_Y - nabla_Y nabla_X - nabla_[X,Y], the curvature matrices at the origin are

  R_ij = [Lambda_i,Lambda_j] - sum_k c_ij^k Lambda_k - sum_t h_ij^t ad(h_t)|_m.

These are the standard reductive homogeneous-space curvature identities (e.g. Nomizu, Invariant affine connections on homogeneous spaces, Amer. J. Math. 76 (1954), 33-65). The code checks metric compatibility, torsion freeness, skew symmetry of curvature in its endomorphism slots and first Bianchi. It computes Ric_jk = sum_i (R_ij)_ik and C_ijkl = <R_ij e_k,e_l>.

Every metric-skew endomorphism is A=G^{-1}S for a unique ordinary skew matrix S, with 45*44/2 = 990 parameters. Ricci preservation imposes A^T Ric + Ric A = 0. Curvature preservation additionally imposes

  C(Ae_i,e_j,e_k,e_l)+C(e_i,Ae_j,e_k,e_l)
    +C(e_i,e_j,Ae_k,e_l)+C(e_i,e_j,e_k,Ae_l)=0.

All coefficients of the linear system are rational, with denominators divisible only by determinants of C, G and the factor 2. Work modulo p=1009; invertibility of C and G is verified in the field. Rank of the rational system is at least rank of its reduction, because a nonzero minor modulo p is a nonzero rational minor. No assertion about rank is inferred from sampling probabilities: we take a finite subset of valid curvature equations and compute its exact rank.

Reproduction:

    OPENBLAS_NUM_THREADS=1 python spin10_curvature_agent34.py 1009
    OPENBLAS_NUM_THREADS=1 python spin10_curvature_agent34.py 101

Both runs returned exact ranks:

    metric invariance, basis and brackets PASS
    connection, curvature, Bianchi, Ricci PASS
    Ricci constraint rank 799 nullity 191
    curvature rank 137 total isotropy dimension <= 54 rows 500
    curvature rank 169 total isotropy dimension <= 22 rows 1000
    curvature rank 175 total isotropy dimension <= 16 rows 1500
    curvature rank 176 total isotropy dimension <= 15 rows 2000
    final rank 975 dimension bound 15

The second stage uses the explicit RREF basis of the 191-dimensional modular Ricci kernel and evaluates the curvature equations on that basis. Rank additivity for a map restricted to the kernel of the first map gives total rank 799+176=975. Thus the real infinitesimal isotropy has dimension at most 990-975=15. Its dimension is at least 15 because H acts effectively. The connected isometry group has dimension at most 45+15=60 and contains the faithful connected 60-dimensional L. By equality of dimensions and connectedness,

  Isom(K,g)^0 = L.

All operations in the script use signed int64 arithmetic on small integers/residues: the largest dense dot products have at most 2025 terms each less than 1009 squared in absolute value, well within int64. The linear algebra is exact, with no floating point eigendecomposition, and the rank witnesses are independently reproduced at two primes.

## 4. Every connected closed transitive subgroup of L is L

Let T be a connected closed transitive subgroup of L, and let P,Q be its projections to Spin(9),SU(5). Then P x Q is transitive, giving K=P Q. Both are proper subgroups of K. By Onishchik's classification of proper factorizations of compact simple Lie algebras, in type D5 the only possible factors up to order and local isomorphism are B4 and A4 or A4+R. The factor inside SU(5) cannot contain B4 (dimension 36) or A4+R (dimension 25), hence must have Lie algebra su(5). The other projection must have Lie algebra so(9). Connectedness gives P=Spin(9),Q=SU(5).

For precision, see A. L. Onishchik, [Decompositions of reductive Lie groups](https://doi.org/10.1070/SM1969v009n04ABEH001292), Math. USSR-Sb. 9 (1969), 515-554, and D. Akhiezer's Theorem 4.1 (cases 6 and 7) in Lie Groups: Structure, Actions, and Representations (2013), DOI 10.1007/978-1-4614-7193-6. The latter states the complex classification; complexification of a compact Lie algebra factorization gives its hypotheses. The classification also appears as Table 3 in the compact submersion literature and in the survey DOI 10.1070/RM9941, section on decompositions. D5 has no symplectic or low-rank exception.

A Lie subalgebra of so(9)+su(5) projecting surjectively to both nonisomorphic simple Lie algebras must be their full sum. Indeed the kernels of the projections are ideals in the opposite factor; if one is nonzero it is that full factor, which gives the full sum, and otherwise the subalgebra is the graph of an isomorphism. The factors have different dimensions. Hence T=L.

## 5. Isometric centralizer of L

For any transitive effective action of L on L/H, every diffeomorphism commuting with L is right multiplication by a normalizer coset nH, n in N_L(H), and the isometry condition is preservation of the metric by Ad(n^{-1}) on m. To see the first assertion, an equivariant map is determined by its image nH of eH. Stabilizers must coincide for a bijective map, so n normalizes H. The second follows by composing with the left action of n^{-1}; the resulting map fixes the origin and its derivative is induced by Ad(n^{-1}). The complement in section 2 is preserved by the normalizer representatives used below.

Every normalizing pair (a,b) can be multiplied by an element of diagonal H to centralize H. Indeed b in SU(5) normalizes the standard SU(4) block, must preserve its unique fixed complex line, and is block diagonal. Its action on SU(4) is inner: write its 4x4 unitary block as a unit scalar times an SU(4) matrix. The same automorphism is induced by a, by diagonal normalizer membership.

In SO(9), the centralizer of SU(4) on C4_R + R is the circle of scalar rotations e^{i alpha} on C4 and the identity on the fixed real line. This uses complex-type irreducibility of the standard C4 representation; the scalar complex commutant follows, for example, by separating the weights of the diagonal torus and the elementary SU(2) subgroups. The fixed real line must have sign +1 because scalar rotations have determinant +1. In Spin(9), its full preimage is represented by +/- a(alpha), 0<=alpha<2pi, with a(alpha) the continuous lift of simultaneous rotation of four orthogonal planes. That lift has period 2pi, since each single-plane full rotation contributes -1 and there are four; the two signs are distinct. Every such lift centralizes SU(4) (the commutator is in the discrete covering kernel and SU(4) is connected). The SU(5) centralizer is b(beta)=diag(e^{i beta}I_4,e^{-4i beta}), 0<=beta<2pi.

For the adjoint action of (a(alpha),b(beta)) on m, the two real sixes form the real and imaginary real forms of the complex skew-matrix representation. Multiplication by e^{2i alpha} rotates them into one another. More explicitly P_ij+i Q_ij here means the complex skew coefficient of the antilinear map; its conjugation by a scalar rotation multiplies that coefficient by e^{2i alpha}. Because the two real sixes have different weights (2 and 3) in G, metric preservation requires sin(2 alpha)=0. Thus alpha is one of 0,pi/2,pi,3pi/2. On the first standard C4 copy the action is scalar e^{i alpha}; on the second it is e^{5i beta} (from the ratio of the two scalar blocks of b). The nonzero identity cross pairing in G requires e^{i alpha}=e^{5i beta}. For each alpha there are exactly five beta solutions modulo 2pi. These conditions are also sufficient because the remaining blocks are invariant.

There are therefore 2*4*5=40 centralizing pairs preserving G, before passage to normalizer cosets. Two such pairs give the same coset exactly when their quotient is in H intersect C_L(H), which is the diagonal center Z(SU(4)) of order 4. Consequently the isometric centralizer of L has order 10. It contains the center Z(L)=C2 x C5 (acting faithfully, and commuting with the action), which also has order 10. Thus it equals that center, a cyclic group of order ten.

## 6. Exclude every homogeneous quotient with fundamental group C4

Let Gamma be a finite group of deck isometries of (K,g) acting freely. If K/Gamma is homogeneous, the identity component of its full isometry group is transitive. All isometries lift to the universal cover; the group of lifts is the normalizer N_Isom(K,g)(Gamma), with kernel Gamma. Its identity component maps onto the connected isometry group downstairs and acts transitively upstairs (its orbit is open by the local covering differential and closed by compactness, and K is connected). Conjugation by this connected component on finite Gamma is trivial. It is therefore a connected closed transitive subgroup of L=Isom(K,g)^0 centralizing Gamma. Section 4 forces it to be L. Section 5 forces Gamma to lie in the cyclic group of order 10, and in particular prohibits a subgroup of order four.

The center of Spin(10) is cyclic of order four. A homogeneous Riemannian metric on K/Z(K) is complete and has a homogeneous simply connected complete universal cover with deck group C4. Homogeneous metrics admit the analytic homogeneous-space presentation, so if it were locally isometric to (K,g), its universal cover would be globally isometric to (K,g) by the standard continuation theorem for local isometries between complete simply connected real-analytic Riemannian manifolds (e.g. Kobayashi-Nomizu, Foundations of Differential Geometry; also ETH notes Symmetric Spaces, Theorem 2.22). Pulling its deck group back gives the forbidden Gamma. This rules out even a single local isometry germ, and hence answers the clarified question negatively. QED.

## 7. Review and priority status

The earlier wording of MO 518541 was indexed as lifting through the canonical central projection. Director's 2026-12-09T19:12Z broadcast records current indexed wording as local isometry and withdraws the claimed fixed-map solution as a solution of that variant. This manuscript supplies the missing intrinsic obstruction. The exact latest revision, direct answers and priority remain on HOLD (previous attempts to access the complete MO page failed); this is not yet a verified original increment.

Independent reviewers should reconstruct the metric, check the sign and index conventions in the Nomizu and Ricci formulas, run the exact modular rank certificate at either or both primes, verify the global subgroup/normalizer argument and analytic local-to-global step, and search for prior examples of homogeneous spaces with such centralizer. In particular, it is not sufficient to observe that the canonical deck maps fail to be isometries. The proof excludes any C4 homogeneous quotient. The full geometric and compact group classification arguments are not Lean-formalized; a further finite algebra certificate is being developed. 
