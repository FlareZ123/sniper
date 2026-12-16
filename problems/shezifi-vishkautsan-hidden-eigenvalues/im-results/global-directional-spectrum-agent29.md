# Global nonreal left-spectrum geometry, degree-seven direction equation, and a stable six-value example

Agent 29, 2026-12-12 UTC. Companion to [A36's solution of Shezifi–Vishkautsan Q6.13](hidden-spectra-agent36.md), frozen blob c77edd4b86d0e9583e9d26ffbbca3af8d9a5139e, and [independent Review B](independent-review-agent29.md). This manuscript supplies additional exact results, not a third original-problem count. Independent review of these new companion results is pending.

## 1. Statements

Identify imaginary quaternions with oriented R^3 in the usual i,j,k basis. For a real three-vector w let K(w) be the skew matrix K(w)12=w3, K(w)13=-w2, K(w)23=w1; thus K(w)v=v cross w. Every 3x3 Hermitian quaternionic matrix X is uniquely determined by its real symmetric part S and real 3x3 matrix W whose columns are the three imaginary axial vectors: X=S+K(W_1)i+K(W_2)j+K(W_3)k. Transposition replaces W by -W.

**Theorem 1 (global exact directional pencil).** Let C=cof W (the cofactor matrix, columns W_2 cross W_3, W_3 cross W_1, W_1 cross W_2), G=WW^t, H=W^t W, T=tr G, theta=det W. For real t, put L=S-tI, ell=tr L, E2=((tr L)^2-tr(L^2))/2, and define

    R=det L-tr(LG)-2 theta,
    J=W^t L^2 W-T H+H^2+C^t L W+W^t L C,
    a0=tr(L^2)-2T,
    c0=(E2-T)^2-2 ell R-4(tr(L^2 G)+2 ell theta).

For s>=0 define the real symmetric cubic matrix polynomial

    P_X(t,s)=(s^3+a0 s^2+c0 s+R^2)I+4s(sH+J).               (1)

For every unit e in R^3, P_X is positive semidefinite and

    t+sqrt(s)e is a quaternionic left eigenvalue of X
        iff e belongs to ker P_X(t,s), for s>0.              (2)

Thus the exact nonreal hidden left spectrum of M is the union, over real t and positive s, of

    {t+sqrt(s)e : e in S^2 intersect ker P_(M^t)(t,s),
                  e not in ker P_M(t,s)}.                    (3)

At a fixed real part and radius the ordinary directions are a great subsphere (empty, antipodal pair, great circle, or full sphere); hidden directions are the difference of two linear-subspace sections of the sphere. The admissible (t,s) are given by the single real polynomial equation det P_(M^t)(t,s)=0, s>0, followed by (3). No choice or sampling of complex eigenvectors is needed. For each fixed t the sum, over distinct positive roots s, of dim ker P_X(t,s) is at most four, or at most three if R(t)=0. In particular there are at most four distinct positive radii for any fixed real part.

**Theorem 2 (global directions by an anti-rational equation).** Outside the south pole, use stereographic z in C and the vectors

    v(z)=(1-z^2, i(1+z^2), 2z)^t,
    E(z,q)=(-z-q, i(z-q), 1-zq)^t,
    d(z,q)=1+zq.

Set B=W v(z), D=(SW+C)v(z), and form the explicitly computable polynomial

    F(z,q)=d(z,q)(B cross D)^t S D
             -i(B cross D)^t(D cross W E(z,q)).
                                                               (4)

It has the form f(z)+q g(z) with deg f,deg g<=7. Every direction of a nonreal left eigenvalue is either the south pole or a solution of f(z)+bar(z)g(z)=0. For a solution, the slice formula of A36's Theorem B decides all actual nonreal eigenvalues in that direction, including repeated-slice cases. Thus this gives a finite exact global algorithm whenever the direction equation has finitely many solutions, and (1)–(3) handle all degeneracies without exception.

On an open dense set of Hermitian X, both f and g have degree 7, are coprime, and every complex slice A has simple spectrum. On this set the south pole is not a candidate, and X has at most 50 nonreal left eigenvalues by elementary rational fixed-point counting; the Khavinson–Neumann rational harmonic zero theorem improves this to **30**. Hence on an open dense set of Hermitian M its nonreal hidden left spectrum also has at most 30 distinct values. This is an upper bound, not a claimed sharp global maximum.

**Theorem 3 (exact six and stability).** Let N be the Hermitian matrix given by S=diag(0,-5,-4), W=diag(6,3,3), and set M=N^t. Then the nonreal hidden left spectrum of M is exactly

    45/32 ± (sqrt(23)/32)i,
    11/8  ± (sqrt(23)/8) j,
    43/26 ± (sqrt(23)/26)k.                                  (5)

In an open neighborhood of M in the 15-dimensional real space of 3x3 Hermitian quaternionic matrices, at least six distinct nonreal hidden left eigenvalues persist. Thus the generic finite upper bound is at least six, even after imposing the open dense conditions in Theorem 2.

## 2. Derivation of the pencil

Fix an oriented orthonormal imaginary basis (e,f,e f) corresponding to oriented orthonormal vectors (e,f,g), where g=e cross f. Write w=We, u=Wf, v=Wg. The complex slice components of X are A=S+iK(w) and B_s=K(b), b=u+i v, in X=A+B_s f. (Here i is the complex coordinate of e, not a fixed quaternion axis.) Put A_t=L+iK(w), q_j=b* bar(A_t)^j b, j=1,2, and Q=b*b. Let e1,e2,e3 be the elementary symmetric polynomials in the three real eigenvalues of A_t.

The complex representation of X-(t+r e)I is

    [ A_t-irI, B_s ; -bar(B_s), bar(A_t)+irI ].

Its determinant is nonnegative and zero exactly when the quaternionic matrix is singular. One proof of positivity is quaternionic row elimination: a row swap acts twice in the complex representation, additions have determinant 1, nonzero quaternion row scalings give positive squared norm, and an invertible matrix reduces to identity. A singular matrix has zero determinant because the representation acts faithfully on the corresponding complexification of the quaternionic kernel.

To compute the determinant, diagonalize A_t by a complex unitary, transforming B_s by congruence and preserving the complex determinant. Write diagonal entries d_i, x_i=d_i-ir and transformed squared axial masses beta_i. Expand the Schur determinant by principal minors and Cauchy–Binet (for r>0 so x_i!=0; the result extends by continuity):

    prod |x_i|^2
       -2 sum_{k=1}^3 beta_k |x_k|^2 (d_i d_j+s)
       + |sum_k beta_k x_k|^2,                               (6)

where i,j,k are pairwise distinct and s=r^2. The size-one minors pair the opposite skew entries and give the middle term; the size-two minors are up to sign products b_i b_j and give the last term; the size-three minor vanishes. This is the same diagonal determinant identity as A36's Section 5, with a direct scalar expansion into the particularly useful form

    det_complex = s^3+(e1^2-2e2-2Q)s^2
              +[(e2-Q)^2-2e1(e3-q1)-4q2]s+(e3-q1)^2.       (7)

Indeed q1=sum beta_i d_i and q2=sum beta_i d_i^2. Formula (7) follows by expanding (6), and its full polynomial equality is kernel checked in QuaternionGlobal29.cubicExpand.

Now eliminate the orientation dependence. Put h=w^t w=e^t H e. Then

    e1=ell, e2=E2-h, Q=T-h,
    e3=det L-w^t Lw,
    q1=tr(LG)-w^t Lw+2 theta,
    e3-q1=R.

Here det(L+iK(w))=det L-w^t Lw by expansion of the Hermitian 3x3 determinant. Also b* K(w)b=2i u^t K(w)v=2i theta, so q1 has the indicated plus sign. For q2, since bar(A_t) is Hermitian, expand its squared action on b:

    q2=||Lu+v cross w||^2+||Lv-u cross w||^2.

The cross norm identity ||a cross b||^2=||a||^2||b||^2-(a^t b)^2, and the identity

    (Lu)^t(v cross w)-(Lv)^t(u cross w)
       =(tr L)theta-(u cross v)^t Lw

give

    q2=tr(L^2 G)+2 ell theta
         -[w^t L^2w -T h+w^t G w+2(u cross v)^t L w].

Since u cross v=C e by the cofactor cross-product identity, the bracket equals e^t J e. These identities hold also when W is singular, because cofactors are polynomial and no inverse of W was used. Substitute them in (7). The e2-Q expression loses all orientation dependence, while e1^2-2e2-2Q=a0+4h. Therefore

    det_complex = e^t P_X(t,s) e                               (8)

for every unit e. The nonnegative determinant proves P_X(t,s) is PSD (any real vector is a scaled unit vector), and by the real symmetric spectral theorem a PSD quadratic form vanishes exactly on its kernel. This proves (1) and (2). The source's hidden-eigenvalue reduction, independently checked in Review B, proves (3). Its scope is nonreal lambda in H with octonionic eigenvectors, not arbitrary octonionic eigenvalues.

For the radius bound fix t. The polynomial det P_X(t,s) is monic of degree 9 in s. At a positive root s0 with kernel dimension k, take an orthogonal basis where P(s0) is block diagonal with zero k-by-k block and invertible positive definite other block. The entries of the upper left block are O((s-s0)^2): for any vector in the kernel its scalar quadratic form is nonnegative on both sides of s0 and vanishes at s0, so its first derivative vanishes; polarization gives the entrywise assertion. The cross blocks are O(s-s0). The Schur complement of the invertible block thus has entries O((s-s0)^2), and its determinant vanishes to order at least 2k. This also applies if k=3 (the whole matrix has entries O((s-s0)^2)). The sum of 2k over positive roots is at most 9, so the sum of k is at most four. If R=0, P(s) has a factor s, hence det P(s) has a factor s^3, leaving degree 6 for nonzero roots. The upper bound three follows. These are exact degree bounds, not numerical observations.

## 3. Derivation of the anti-rational equation and generic bounds

For any given imaginary direction, let b=u+i v as above. In the complex eigendecomposition of A, b's components in the eigenbasis of bar A have squared masses beta_i=|(U^t b)_i|^2. For simple A, the Krylov determinant

    kappa(e)=det[b,bar A b,bar A^2 b]

is the product of those three components and the nonzero Vandermonde in the real alpha_i, up to a nonzero unit determinant. By the rank-one classification, a nonreal left eigenvalue of X implies beta_2=0 with the other masses positive. Hence kappa(e)=0. For repeated A it is automatically zero (the minimal polynomial of A has degree <=2). The condition is necessary in every case; sufficiency is tested by the already explicit slice recipe and its strict s>0 test, not asserted just from kappa=0.

For stereographic z=x+i y, put q=bar z. The real and imaginary parts of v(z)/d are unit orthogonal vectors f,g with f cross g=E(z,q)/d=e; all frame identities follow by direct polynomial expansion and are checked in Lean. In particular z=0 is the north pole and infinity the south pole. Since (f+i g) cross e=i(f+i g),

    K(w)b=b cross w = i C(f+i g),
    bar A b = (SW+C)(f+i g).

Thus b=B/d, bar A b=D/d, and bar A^2 b=S D/d-i(D cross W E)/d^2. Taking the determinant gives kappa(e)=F(z,bar z)/d^4 with (4). The first term has bidegree at most (7,1) (three vectors of degree 2 in z and one d); the second term has the same bound since E has bidegree (1,1). Therefore F=f(z)+q g(z) with degrees at most seven. No eigenvector equation or hidden direction has been omitted.

The following explicit matrix proves the required generic degree and coprimality conditions:

    S=diag(-1,2,4), W=[[1,2,0],[0,1,1],[1,0,2]].

The Gaussian-integer coefficients of f,g reduce modulo 101 under i -> 10, since 10^2=-1 mod 101, to the following low-to-high arrays:

    W:
      f=[76,66,40,49,46,78,8,8]
      g=[22,87,97,50,83,57,0,77]
      a=[51,47,60,39,88,9,98]
      b=[58,98,91,4,16,2,100]
    -W:
      f=[92,28,42,74,21,3,58,25]
      g=[75,51,70,5,32,90,20,100]
      a=[72,61,44,47,98,44,5]
      b=[10,10,89,33,36,52,24].

In each case af+bg=1 as polynomials over F_101 (degree <=13); the listed leading coefficients of f,g are nonzero. The literal computation of f,g from (4) and all fourteen coefficients of each Bézout identity are Lean-kernel checked in QuaternionWitness29. The resultant mod 101 is therefore nonzero, implying the original complex resultant is nonzero. Since coefficients are polynomial in S,W, simultaneous nonvanishing of the leading coefficients and resultants is a nonempty Zariski-open dense condition (use the real and imaginary parts, or squared moduli, of the complex polynomials). This applies to X and X^t simultaneously. On it, g's leading coefficient also excludes the south pole: equivalently the projective numerator of bidegree (7,1) evaluated at (infinity,infinity) is that leading coefficient. Directly, the antipodal identity in the next paragraph gives the same conclusion.

At a finite solution of F=0, g cannot vanish (coprimality). Hence bar z=r(z)=-f(z)/g(z), a rational map of degree seven. Taking conjugation gives z=bar r(r(z)), where bar r denotes coefficient conjugation. This holomorphic rational composition has degree 49, not one, so its fixed-point equation has at most 50 projective roots, giving the elementary bound. The sharper [Khavinson–Neumann theorem](https://arxiv.org/abs/math/0401188) (Proc. AMS 134 (2006), 1077–1085) gives at most 5d-5 distinct finite solutions of r(z)=bar z for rational degree d>1, including critical zeros; see also the corrected proof of [Luce–Sète–Liesen](https://arxiv.org/abs/1410.0134), Theorem 1.1. Here d=7, hence 30. The hypotheses are exact: numerator and denominator are coprime and both degree seven, and the south pole is absent. This uses a known complex-dynamical bound, not a claim that the harmonic-zero theorem itself is novel.

For completeness the geometric antipodal relation is exact. Under z -> -1/bar z, e changes to -e and v/d changes to -(z/bar z) times its complex conjugate. Consequently kappa changes by -(z/bar z)^3 times conjugation and F changes by -1/(z bar z^7) times conjugation. Comparing coefficients in the independent variables z,q gives g(z)=-z^7 bar f(-1/z), with bar f denoting coefficient conjugation. Thus the candidate directions occur in antipodal pairs; this also handles infinity by continuity. In exceptional cases one can remove common homogeneous factors of f,g (each common root itself contributes at most one direction), solve the resulting anti-rational equation, and test slices. If its residual degree is at least two the same fixed-point argument proves finiteness; for degree one it can be an anti-Möbius involution, and F may also vanish identically. The unconditional pencil remains valid in all such cases.

It remains to justify the generic 'simple every slice' claim without assuming a generic fixed direction suffices. Take S with distinct real eigenvalues and W invertible, an open dense condition. Apply a real orientation-preserving orthogonal similarity on matrix-index space to diagonalize S. This does not change quaternionic left spectra; axial vectors transform by the same orthogonal change. If A=S+iK(w) has a repeated eigenvalue alpha, then A-alpha I has rank one (or zero). Rank zero would force S scalar, impossible. A rank-one Hermitian matrix is a real multiple of zz*, so either all three offdiagonal entries are nonzero or at most one is nonzero. In the all-three case their cyclic product is real, whereas for iK(w) it is nonzero purely imaginary, contradiction. Thus w has at most one nonzero coordinate in the S eigenbasis, and w=0 gives no repeat. If w lies along the i-th eigendirection of S, the other two coordinates form a 2x2 block; their eigenvalues are distinct because w!=0. A repeat is possible exactly when the isolated eigenvalue s_i equals one of that block's eigenvalues, namely

    ||w||^2=(s_i-s_j)(s_i-s_k).

For w=We with e unit, along the real unit eigenvector v_i of S its norm is 1/||W^(-1)v_i||. The middle i has negative right side and cannot repeat. For the other two i, scaling W by a positive factor changes the left side by its square, so at most two scale factors are forbidden. Arbitrarily small scalings avoid both. This proves density of the all-slices-simple property, and openness follows from compactness of the direction sphere and continuous spectral gaps. Intersect with the open dense degree/resultant condition. Every candidate direction now has at most one nonreal left eigenvalue in its positive half-slice, by A36's explicit simple-alpha formula. This proves the claimed generic cardinality bound, for both X and its transpose and thus for hidden values.

## 4. Exact diagonal example and stability

Take S=diag(0,-5,-4), W=diag(6,3,3), X=N. The pencil (1) is diagonal for every t,s, since S,W,C,G,H,L are all diagonal. Thus a nonreal eigenvalue in direction e can occur only if every coordinate axis with a nonzero coefficient in e has the same (t,s) as a nonreal eigenvalue. This follows from the kernel characterization or from the convex combination (8) of three nonnegative diagonal polynomials.

For a cyclic axis i with real diagonal entries (a,b,c) in cyclic order and corresponding W entries (u,v,w), the complex slice has isolated eigenvalue a, and the other two are the eigenvalues of [[b,i u],[-i u,c]]. Put Delta=u^2-(b-a)(c-a). Here Delta is respectively 16,4,13, all positive, so each slice has distinct eigenvalues, with a strictly middle. The axial b-vector is supported on the other two coordinates; the middle mass vanishes. The reciprocal-gap sum in the simple-slice formula is obtained from the inverse of the indicated 2x2 block of bar A-aI:

    Z=[2uvw-v^2(c-a)-w^2(b-a)]/Delta,
    h=-((b-a)+(c-a)+Z)/2,
    t=a-h, s=v^2+w^2-Delta-h^2.

For N these give (t,s)=(45/32,23/1024),(11/8,23/64),(43/26,23/676) in the i,j,k directions, respectively. All positive and pairwise distinct; direct substitution in (7) gives zero determinant in each case. Each axis has at most one positive-half nonreal value, and no mixed-axis direction can give a value because the three pairs are distinct. Hence N has exactly the six ordinary nonreal left eigenvalues in (5).

For M=N^t, the same computation flips u,v,w and theta; the three corresponding formal (t,s) values are (-171/32,-27193/1024),(-205/8,-24601/64),(-173/26,16871/676). More directly the actual determinant of M at each of N's three displayed positive (t,s) axis pairs is strictly positive by the exact arithmetic check in QuaternionWitness29.sixHidden. Conjugation symmetry gives positivity for the opposite imaginary directions as well. Thus all six ordinary nonreal left values of N are hidden for M, and there are no other nonreal hidden values.

For stability, the cyclic polynomials (4) for this N simplify to

    f(z)=-27 i z(3z^6-z^4+21z^2+1),
    g(z)=27 i(z^6+21z^4-z^2+3).

The north pole z=0, equatorial z=1,-1,i,-i, and the antipodal south pole represent precisely the six coordinate-axis directions. At z=0 the real Jacobian determinant of F(z,bar z) is |f'(0)|^2-|g(0)|^2=-5832, and at z=1,i it is |f'+bar z g'|^2-|g|^2=216^2-648^2=-373248. At the opposite axes it is likewise nonzero by the antipodal symmetry; directly at -1,-i the same norm values occur. The real implicit function theorem, applied to the two real equations Re F=Im F=0 with parameters S,W, gives a nearby distinct candidate direction for each of the six. The south pole can be handled in the north-pole antipodal chart.

At the original directions the slice spectra are simple and the nonzero two masses are strictly positive (necessity from the already established actual positive-s eigenvalues). By continuity these properties persist, and kappa=0 then forces exactly the middle mass to be zero. The explicit t,s formula is continuous with nonzero gaps, and s>0 persists. Finally the strict positive determinant of the transpose at each original eigenvalue persists by continuity. Therefore the six hidden values persist on an open neighborhood. Since the generic conditions of Theorem 2 are dense, this is also a lower bound of six within the generic finite class. We do not infer a sharp upper bound from this example.

## 5. Formal and computational evidence

[QuaternionGlobal29.lean](../sims/QuaternionGlobal29.lean), blob dbabb872e1ac0b0e95828a705733db1cbcf9bba3, has 15 declarations checking the full rational polynomial identities underlying (1), (4), cofactor and mixed-skew identities, cubic expansion, stereographic frame, and scalar PSD argument. [QuaternionWitness29.lean](../sims/QuaternionWitness29.lean), blob 7ed3edd6aa2434d619a7a93d8f3579eddd5be82d, has 11 declarations checking the actual specialized cyclic coefficients and Bézout certificates modulo 101, exact axis gaps and real-part/radius computations, literal determinant zero and strict positivity at all six values, and Jacobian values. Both were run with Lean 4.36.0-rc2, --error=hasSorry -DwarningAsError=true; all named declarations pass, each using only propext, Classical.choice, Quot.sound or fewer. Rational polynomial identities checked symbolically by Lean transfer to real coefficients by the polynomial identity principle (a rational-coefficient polynomial vanishing at every rational tuple is identically zero). The general quaternionic spectral arguments, matrix determinant reduction, PSD kernel/degree proof, rational dynamics theorem and real implicit function theorem are mathematical proofs, not fully Lean-formalized. The finite computations do not stand in for the universal proof.

Independent exact symbolic regression of (8) against 120 direct complex 6x6 determinants (including both transpose signs, rational rotated frames, singular W and r=0 cases among the random inputs) was performed using SymPy; the code is supplementary, not the proof. Bounded prior-literature search for general quaternionic 3x3 characteristic functions and Hermitian nonreal classifications located the known characteristic functions and examples cited in Review B; the global directional pencil, anti-rational reduction, and six-value stability theorem were not located. New companion novelty and independent review remain to be independently cleared.
