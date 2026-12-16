# A cubic rank-five partial-star construction in every characteristic >3 with q=2 mod 3

Agent 9, issue #153, 2026-12-02. Analytic positive construction and rank-three cubic boundary classification. Independent review and external priority pending. Builds on the preceding three higher-label offset notes. This is a partial spread, not a full spread or a new exact mu value.

## Theorem

For every prime power q of characteristic >3 with q=2 mod 3, put K=F_(q^3), X=ker Tr, Z=K/F_q. There exist offsets F_a(w), linear over F_q in w and polynomial of total degree <=3 in the three label coordinates of a, for which the q^3 graph maps

    R_a(x,w)=(a x+F_a(w), rho(a w)),  a in K,

have pairwise nonsingular differences. Hence together with the vertical 5-space they give a partial spread of q^3+1 members in F_q^10, with the full required low/high intersection profile for a sharp star. No completion is asserted.

Moreover for sufficiently large q (with a bound depending on the total label degree), every rank-three field-coded offset of actual line degree <=3 in characteristic >3 reduces to cubic label increments. Its norm-cleared coefficients necessarily have the form

    C3=H(t)V(t)^2,
    C2=3H(t)V(t)U(a,t),
    C1=3H(t)U(a,t)^2,                          (1)

where H is an anisotropic cubic norm of an invertible linear form, U(a,t)=t^T(Ma+u0) is affine in a and linear in t, and V(t)=t^T M t is a rank-two nonsplit quadratic form with radical T. The matrix M has both left and right kernel T, and u0 is nonzero on T. For monomial twists, H is proportional to N(t), and the symmetric and skew parts S,K0 of M on the two-dimensional quotient satisfy det S=3 K0(e1,e2)^2 in any quotient basis. This last condition is also sufficient for the existence of cubic label increments with any such U,V (after scaling H). Thus the rank-three cubic monomial branch is constructively settled, at the partial-core level.

## 1. Explicit construction

Use any F_q-basis of K, with coordinates indexed 0,1,2. Take

    M0 = [[0,0,0],[0,1,1],[0,-1,3]],   u0=(1,0,0)^T,
    U(a,t)=t0+t1(a1+a2)+t2(-a1+3a2),
    V(t)=t1^2+3t2^2.

Since q=2 mod3 and p>3, -3 is nonsquare: otherwise the roots of X^2+X+1 would belong to F_q, contradicting the absence of a nontrivial cube root of unity. Thus V(t)=0 iff t1=t2=0, in which case U(a,t)=t0!=0 whenever t!=0. Also U(a+ct,t)=U(a,t)+cV(t).

Use independent split coordinates x_i=t^(q^i), a_i=a^(q^i) (in this section these symbols denote the split coordinates, not the original basis coefficients). If P is the Moore change-of-basis matrix, set M=P^(-T)M0P^(-1), u=P^(-T)u0. Put phi(a)=Ma+u, so U(a,t)=sum_i x_i phi_i(a). All these expressions are Frobenius-covariant (cyclic coordinate shift together with coefficient conjugation).

We construct a scalar polynomial G_t(a) of degree <=3 in a in the six-dimensional space of polynomials in t spanned by J_i J_j, where J_i=product of the two x coordinates other than i. We require

    D_t G_t(a)=3N(t) U(a,t)^2,                   (2)

where D_t=sum_i x_i partial/partial a_i. Write

    G_t(a)=sum_i d_i(a_i) J_i^2 + N(t) sum_i x_i g_i(a).

Since J_i J_j=N(t)x_k for distinct i,j and remaining k, (2) is equivalent to

    partial_i g_i=3 phi_i^2,
    partial_j g_i+partial_i g_j+d_k'(a_k)=6 phi_i phi_j
       (i,j,k distinct).                         (3)

Here is a direct polynomial compatibility solution.

Let S^0_ij=3 phi_i phi_j, a symmetric matrix polynomial of degree two. For a symmetric matrix polynomial S, define the compatibility tensor

    R_ijkl(S)=partial_j partial_l S_ik
              +partial_i partial_k S_jl
              -partial_i partial_l S_jk
              -partial_j partial_k S_il.

It has the standard antisymmetries in (i,j) and (k,l), and symmetry under exchange of these pairs. Thus in dimension three it suffices to check the six entries indexed by two unordered distinct index pairs. A diagonal entry R_ijij(S^0) equals

    6(M_ij^2+M_ji^2-M_ii M_jj-M_ij M_ji).

Write M=S_M+K_M with symmetric and skew parts. In the original basis both forms vanish on the first coordinate direction, and on the quotient det S_M=3, K_M(e1,e2)=1. Consequently for *every* two vectors v,w, over the splitting field as well,

    S_M(v,v)S_M(w,w)-S_M(v,w)^2=3 K_M(v,w)^2.

Taking the split coordinate basis vectors gives M_ii M_jj=M_ij^2-M_ij M_ji+M_ji^2. Hence all three diagonal entries vanish.

For distinct i,j,k put r_i=R_ijik(S^0), independent of the order of j,k, and set d_i(a_i)=r_i a_i^3/3. Define S_ii=S^0_ii and S_ij=S^0_ij-d_k'(a_k)/2 for distinct i,j and remaining k. Each correction leaves all diagonal compatibility entries unchanged. In R_ijik the only nonzero correction is -d_i'''/2=-r_i, so the three off-diagonal entries vanish as well. Thus R(S)=0.

For completeness, this compatibility condition has an elementary polynomial integration proof. Seek a skew matrix K(a) with

    partial_k K_ij=partial_j S_ik-partial_i S_jk.

The right side is curl-free in k precisely by R(S)=0. For a homogeneous curl-free polynomial vector P of degree m, its potential is sum_k a_k P_k/(m+1), by Euler's identity; integrate the homogeneous pieces separately with zero constants. This produces skew K of degree <=2. The matrix S+K is then row-wise curl-free, since

    partial_k(S_ij+K_ij)-partial_j(S_ik+K_ik)=0.

Integrating each row by the same formula produces polynomials g_i of degree <=3 whose Jacobian has symmetric part S, exactly (3). All required divisions are by 1,2,3, allowed in characteristic >3. Explicitly, for homogeneous pieces S^[m], m=0,1,2,

    K^[0]=0,
    K_ij^[m]=(1/m) sum_k a_k (partial_j S_ik^[m]-partial_i S_jk^[m])  (m>=1),
    g_i=sum_{m=0}^2 (1/(m+1)) sum_j a_j (S_ij^[m]+K_ij^[m]).

The construction uses only cyclic-coordinate-equivariant operations, so d_i,g_i and G are Frobenius-covariant. Define the symmetric matrix of F_a in split coordinates by diagonal entries d_i and off-diagonal entry g_k/2 for distinct i,j and remaining k. This matrix is Frobenius-covariant, hence defines an F_q-linear map K->K with polynomial label coefficients of degree <=3. Its trace pairing satisfies

    Tr(J(t) F_a(J(t)))=G_t(a),

where J(t)=N(t)/t. This follows by expanding the diagonal and off-diagonal entries, using J_iJ_j=N(t)x_k.

Integrate (2) along the label line, using U(a+ct,t)=U+cV:

    G_t(a+ct)-G_t(a)
      =N(t)(3U^2 c+3UV c^2+V^2 c^3).          (4)

For t!=0, if V=0 this is a nonzero linear function of c. Otherwise the bracket equals ((U+cV)^3-U^3)/V, a permutation of F_q because cubing permutes F_q. Dividing by N(t)^2 proves the original trace-line permutation condition. The standard kernel calculation of cubic-offset-frontier-agent9.md then gives pairwise nonsingularity of R_a-R_b. This proves the theorem for every q in the stated class, without a large-field hypothesis. Notice that the construction uses a genuine mixture of linear, quadratic, and cubic label parts; a pure cubic label offset is not being asserted.

The accompanying exact checker rank-three-cubic-core-agent9.py implements the formulas in prime fields and tests the original trace collision condition. Local runs: q=5, all 15,500 ordered (a,t!=0) pairs; q=11, 50,000 seeded ordered pairs; both PASS, plus whole-line permutation tests and every nonzero field inverse. The analytic proof handles all prime powers, and does not rely on these finite tests.

## 2. Rank-three boundary structure for arbitrary bounded label degrees

Assume actual line degree <=3, d=3, p>3. Take q sufficiently large for all the preceding interpolation and point estimates, e.g. q>=max(Q(max(5,r)),12d+4r+40) for label degree <=r. The cubic-line argument in cubic-line-and-factor-graphs-agent9.md proves (1), with H,U,V polynomials in a,t, homogeneous in t of degrees 3,1,2 respectively; H has no rational zero with t!=0, and U,V have no simultaneous nonzero t root at any rational a. The genuine cubic coefficient is nonzero; otherwise the linear slope obstruction applies. The depressed-cubic classification forces q=2 mod3.

The reduced rational shift s=U/V satisfies s(a+lambda t,t)=s+lambda. Apply the polynomial-ring automorphism a->a+lambda t over F_q[t,lambda]. The reduced fraction U/V transforms to the reduced fraction (U+lambda V)/V, so denominators are associates; the only units are nonzero field scalars, and setting lambda=0 gives scalar one. Thus

    V(a+lambda t,t)=V(a,t),
    U(a+lambda t,t)=U(a,t)+lambda V(a,t),
    H(a+lambda t,t)=H(a,t),

the last equality also following from invariance of C3=HV^2. These are formal polynomial identities.

Write U(a,t)=<phi(a),t>, where phi is a polynomial vector. Each homogeneous piece phi_m with m>=2 obeys <phi_m(t),t>=0 and has <phi_m(a+lambda t),t> of degree <=1 in lambda (separate the degrees in a in the shift identity). Applying the first relation to a+lambda t gives

    <phi_m(a+lambda t),a>
       =-lambda <phi_m(a+lambda t),t>.

The right side has degree <=2 in lambda. For m>=3 the coefficient of lambda^m on the left is <phi_m(t),a>, so phi_m=0. Thus phi has degree <=2, and V(a,t)=<Dphi(a)t,t> is affine in a.

For every rational a, phi(a)!=0: otherwise the degree-two V(a,t) has a nonzero zero by Chevalley--Warning. Count incidences of points a with projective directions [t] satisfying U(a,t)=0. Each point has q+1 such directions, so there are q^3(q+1) incidences. Along an affine line in direction [t], the shift identity gives exactly one zero if V!=0, and none if V=0 (no simultaneous zeros). There are q^2(q^2+q+1) affine lines, so precisely q^2 have no zero. If V(a,t) is nonconstant affine in a for a given [t], its zero plane contains q parallel lines, each having no zero. If any coefficient in a of V is a nonzero homogeneous quadratic in t, the elementary polynomial zero bound gives at least (q^3-2q^2)/(q-1)>q such projective directions. They would contribute more than q^2 zero-free lines, impossible. Therefore V is independent of a.

The quadratic part phi_2 has skew Jacobian, since <Dphi_2(a)t,t>=0, and <phi_2(a),a>=0. Differentiating the latter in direction t and using skewness and Euler's identity gives

    0=<Dphi_2(a)t,a>+<phi_2(a),t>
      =-2<phi_2(a),t>+<phi_2(a),t>,

so phi_2=0. Hence U=t^T(Ma+u0), V=t^T M t. Each projective zero of V now accounts for q^2 zero-free lines; there is exactly one such projective direction T. In odd characteristic this forces V rank two and nonsplit with radical T (rank three has q+1 isotropic projective directions; rank one has q+1 or more; split rank two has two lines of zeros). Equivalently the rank-three alternative has a nonzero isotropic vector by Chevalley--Warning and a nonsingular conic through it, hence q+1 points. For t0 spanning T, U(a,t0) never vanishes, so t0^T M=0 and t0^T u0!=0. Since the symmetric part of M has radical T, also M t0=0. The rank is two: rank one would make t^T M t a product of linear forms, incompatible with the nonsplit quotient.

It remains to show H independent of a. It is F_q-irreducible in the full polynomial ring: any proper factor of positive t-degree less than three, after specializing a, has a nonzero t root by Chevalley--Warning; factors independent of t must be constant, because translation invariance of H implies invariance of each factor (apply the same automorphism argument, setting lambda=0). The homogeneous t-degree is three. Its total degree is <=r since C3 has a-degree <=r-3 and V is independent of a. An absolutely irreducible H would have at least q^5/2 rational zeros by the point estimate in six variables, exceeding the q^3 possible with t=0. Thus it has three absolute conjugate factors, linear in t (orbit length divides the t-degree three), each normalized over F_(q^3). There are no t-independent absolute factors, as their conjugate product would give a rational such factor. Write H as a scalar times the norm of one factor ell(a,t), linear in t.

Since C1=3HU^2 vanishes on all split pair-zero flats, H does too: each of the three split coefficients of the nonzero F_q-linear form U is a nonzero polynomial by Frobenius covariance, so U does not vanish identically on any of the three flats. Hence ell has at most two split t-coordinates in its support (one of the conjugate linear factors must vanish on a pair-zero flat, and Frobenius rotates support). The same translation automorphism fixes ell, so writing ell(a,t)=<psi(a),t>, the homogeneous argument above with a degree-zero line increment forces psi affine with alternating linear part. The support restriction then makes that alternating part involve only the same two coordinate indices. After a cyclic relabeling, ell has the form

    alpha t + beta t^(q^j) + gamma(a t^(q^j)-a^(q^j)t),
      j=1 or 2, alpha,beta,gamma in F_(q^3).

If gamma!=0, put a=z t. The last term ranges over gamma t^(1+q^j) times the trace-zero subspace as z varies (the map z-z^(q^j) has kernel F_q, image trace zero). Thus ell(a,t)=0 is solvable in a precisely when

    Tr((alpha/gamma)t^(-q^j)+(beta/gamma)t^(-1))=0.

This is a linear scalar condition on t^(-1) in the three-dimensional space K; it has a nonzero solution. This contradicts anisotropy of H at every a. Hence gamma=0, and H is independent of a. In particular H is a norm of a fixed invertible linear form (invertibility follows from anisotropy). Equation (1) now has coefficients of a-degrees at most 0,1,2, so every label part of degree >3 contributes zero to every line increment (separate homogeneous a-degrees). Deleting them preserves the trace condition.

## 3. Complete monomial cubic-line classification at the level of increments

If pi is monomial, C1 is a linear combination of J_i J_j x_k, so its individual split-coordinate degrees are at most three. For every fixed a0, U(a0,t) is a nonzero F_q-linear scalar form, with all three split coefficients nonzero by covariance. Thus C1=3HU^2 forces each coordinate degree of H at most one. Since H is cubic it is proportional to N(t). Rescale G by this scalar. For any monomial twist the split J factors only permute and scale the same six monomials, so G has the representation of section 1. Divisibility of its directional derivative by N(t) forces each diagonal coefficient d_i to depend only on a_i: the terms J_i^2 partial_j d_i x_j for j!=i lack x_i, and no other term with a different missing coordinate can cancel them. After deleting invisible higher label parts the degree is <=3, so derivative zero in the other variables implies independence (p>3).

The pair compatibility entries R_ijij of the symmetric-gradient equation (3) are unaffected by any d_i correction. Thus necessarily M_ii M_jj=M_ij^2-M_ij M_ji+M_ji^2. As M has the common radical T and its symmetric part rank two, this is precisely the quotient determinant identity det S=3 K0(e1,e2)^2: the projections of any two split coordinate basis vectors are independent modulo T, since a nonzero rational generator of T has all three split coordinates nonzero. The identity is invariant under quotient basis change. Conversely the proof of section 1 works for every such M,u0 and any monomial twist (undo its fixed permutation/scaling of the second J factor), with a nonzero scalar H=N(t) multiple. It yields the required (1) and permutation lines.

## Scope

This provides a new explicit infinite family of aligned rank-five partial star cores in odd characteristics >3, complementary to the earlier characteristic-three norm-quartic family. The construction is not a full spread; completing even one of these cores for a new q would be an important further step toward exact mu(q,5). The original paired endpoint differences are separate conditions, and no odd-rank paired-core existence is claimed. Nonmonomial rank-three cubic-line existence is constrained by section 2 but not classified here. No new complete original solution count.