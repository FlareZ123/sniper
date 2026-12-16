# Radical-dependent cubic skew: rational-zero obstruction and pure-radical theorem

Agent 13, 2026-12-02, issue #153. Analytic companion progress; independent review and external priority assessment pending. No new original solution or unrestricted odd sharp equality is claimed.

## Scope and input

Use the canonical aligned rank-five mixed-cubic partial-star core of [Agent 9](rank-three-cubic-core-agent9.md), monomial twist normalized to identity, over F_q, q = 2 mod 3, characteristic > 3, q >= 272949. Put K=F_(q^3), X=ker Tr, Z=K/F_q; the q^3 core graphs are

    R_a(x,w) = (a x + F_a(w), rho(a w)),  a,w in K, x in X,

where rho is quotient. F_a is the canonical symmetric offset, plus any of the fifteen formally invisible symmetric parameters of [Agent 9](rank-three-cubic-symmetric-noncompletion-agent9.md), plus any trace-skew-adjoint polynomial offset of degree <=3. The trace-skew offset is invisible to the core difference criterion, so all these graphs are pairwise disjoint. The vertical high member is included. Full spread completion needs q^3(q^2-1) extra graphs. A fractional completion has the same total nonnegative weight and unit capacity per output at each nonzero input.

Write a=b+s t0 in a fixed rational complement to the radical F_q t0 of the canonical quadratic V; V=V(b) is nonsplit binary quadratic. In split coordinates of K, conjugate the Schur matrix by C=diag(t0^(-1)). The symmetric homogeneous cubic part of that matrix is (with common nonzero signs/scalars absorbed in l)

    S3(b) = V(b) G(b),
    G = [[0,l2,l1],[l2,0,l0],[l1,l0,0]],    l0+l1+l2=0.

These are the canonical formulas and normalization in [Agent 15, general cubic theorem, section 5](rank-three-cubic-general-agent15.md). In particular l_i are the three conjugate linear forms spanning the quotient dual, proportional in split coordinates to t0_i ell_i, ell=(2M-M^T)b. Thus for b rational, nonzero,

    det G=2 l0 l1 l2 !=0,
    sum_i l_i (b/t0)_i = kappa V(b),   kappa !=0.             (1)

The last identity follows also from b^T(2M-M^T)b=b^T M b=V(b). We may further apply a fixed rational congruence with first basis vector e=(1,1,1) in split representation. All subsequent matrices and cross-product vectors are in that adapted rational basis unless explicitly indicated. Write G for the congruent G and e for the first coordinate direction. With [k]_x v = k cross v, det(S+[k]_x)=det S+k^T S k for symmetric 3x3 S.

Let the homogeneous cubic skew part have cross vector

    k3(b,s) = v0 s^3 + v1(b) s^2 + v2(b) s + v3(b),

with rational vector polynomials of indicated binary degrees 0,1,2,3.

## New results

1. If the ordinary leading homogeneous determinant f9 is not identically zero and has any rational nonradical zero, total extension weight is <=q^4. This holds for arbitrary radical-dependent cubic skew, with arbitrary lower-degree skew.
2. If v0 is not in the line F_q e, the partial core is maximal: no compatible extra graph.
3. Suppose v0=lam e !=0. Every pure radical perturbation (in particular v1=0, with arbitrary v2,v3), and more generally every one satisfying v0^T G(b)v1(b)=0 identically, fails even fractional completion. Any simple rational linear factor of v0^T G v1 likewise gives maximality whenever f9 has s-degree 5.
4. For a full fractional completion with v0=lam e !=0, a necessary remaining branch is the factorization

    f = c N_{q^2/q}(s+Q(b)+L(b)+c2) N_{q^5/q}(s+ell(b)+c5), (2)

where Q is nonzero homogeneous quadratic, L and ell are homogeneous linear forms over their respective fields. The homogeneous F_q-linear map s+ell(b) must be injective and c5 outside its image. Moreover v0^T G v1 must be proportional to a nonzero binary norm of a linear form over F_(q^2); Q contains a factor of V over F_(q^2). The projection of Q+L+c2 modulo F_q must be zero-free on F_q^2. Its quadratic part has rank <=1, with the explicit rank-zero and rank-one alternatives below.

## Proof

### Schur reduction and orbit lemma

An extra graph has blocks [U0 T0; B W0] relative to X direct sum K and K direct sum Z. Compatibility implies B:X->Z is invertible: for x!=0 the core evaluates (x,0) to every output (ax,0). Eliminate B to obtain the 3x3 Schur matrix

    D(a)=T0-F_a-(U0-L_a) B^(-1)(W0-J_a),
    L_a x=a x, J_a w=rho(a w).

After the fixed congruences, use primes for the corresponding L'_a,J'_a; f=det D differs from the original determinant by a fixed nonzero constant for each extra graph. It is zero-free on F_q^3. Its homogeneous terms D3=S3+[k3]_x and D2=D2_fixed-L'_a B^(-1) J'_a give

    f9=det D3 = V^3 det G + V k3^T G k3.                    (3)

Here f9 and D3 are independent of extra-graph parameters. We use the same explicit large-field factor threshold as Agents 9 and 15: the Cafure--Matera estimate for an absolutely irreducible affine polynomial of degree d<=9 in 3 variables gives at least q^2-(d-1)(d-2)q^(3/2)-5d^(13/3)q rational points, positive for q>=272949 (see [Cafure--Matera, Theorem 5.2](https://arxiv.org/abs/math/0405302), published Finite Fields Appl. 12 (2006), 155-185). Thus each orbit of absolute irreducible factors of the zero-free f has length at least 2. Frobenius may be applied to normalized factors, with equal multiplicity along each orbit. Their ordinary leading homogeneous factors multiply to the ordinary leading homogeneous polynomial of f.

Two consequences are useful:
* If f9 is nonzero and vanishes at rational a, at least two of the leading homogeneous factors (counting multiplicity) vanish there, so the degree-eight coefficient f8 also vanishes there. This is obtained simply by expanding the product to one degree below its leading term.
* A rational linear factor of the leading coefficient in s of the nonzero f9 cannot occur with multiplicity one. That coefficient is itself a product of the leading-in-s coefficients of the homogeneous factors, and rational factor multiplicities are constant within every conjugate orbit of length >=2.

### Evaluation-capacity lemma at a rational nonradical zero

Suppose first f9 is not identically zero and f9(a)=0 for a=b+s t0 with b!=0 rational. Since S3 is nonsingular, D3 has rank >=2 (rank(D3+D3^T)=3); thus rank D3=2. In split coordinates the vector p=(t0_i/a_i)_i spans both ker J'_a and the annihilator of im L'_a. Indeed before congruence these lines are spanned by a^(-1) by the trace pairing, and C^(-1) multiplies by t0. All a_i are nonzero. From (1),

    p^T S3 p = 2 V (prod_i p_i) sum_i l_i /p_i
              = 2 kappa (prod_i p_i) V^2 !=0.

This identity transports to the adapted rational basis. Therefore neither the left nor right kernel of D3 can be the corresponding p line. Write adj D3 = alpha P T^T for nonzero right and left kernel vectors P,T, alpha!=0. At this fixed rational a, u=T^T L'_a and z=J'_a P are both nonzero. The orbit lemma forces

    0=f8(a)=tr(adj D3 D2)
     =alpha (T^T D2_fixed P - u B^(-1) z).

All compatible extra graphs thus satisfy a single nontrivial affine linear equation u x=c for x=B^(-1)z. There are at most q such nonzero x. For each fixed x, the output on (x,0) has lower coordinate z, allowing only q^3 upper coordinates. Unit output capacity bounds the total weight for that x by q^3, hence at most q^4 altogether. Since q^4<q^3(q^2-1), no fractional completion. The identical argument applies if f9 is identically zero and every compatible graph has f8 identically zero: choose any fixed rational a with b!=0.

### Radical coefficient off the e-line

A nonzero rational vector v satisfying v^T G(b)v=0 identically is necessarily in the e-line. In split coordinates all three components of a nonzero rational vector are nonzero (they are conjugate); the expression is 2(l0 v1 v2+l1 v2 v0+l2 v0 v1). The l_i span the quotient dual with sole relation their sum, so the three products are equal, and all components are equal. Transport by congruence proves the claim in the adapted basis.

If v0 is not in F_q e, the leading coefficient in s of f9 from (3) is the s^6 coefficient V(b) v0^T G(b)v0. It is nonzero, and contains a simple rational linear factor since V is nonsplit. The orbit lemma forbids even one extra graph.

### Nonzero radical coefficient along e

Now v0=lam e, lam!=0. Write D=S+[k]_x. Its symmetric part has s-degree <=2, with first row and column of s-degree <=1. In fact the canonical symmetric cubic is affine in s (the common radical of M and M^T is F_q t0); the invisible symmetric quadratic evaluated at t0 kills the radical line after congruence by its classified formula; the s^2 Schur term L'_(t0) B^(-1) J'_(t0) kills that line on both sides. Moreover S_11=gamma s+c(b), gamma!=0 constant: along t0 the prescribed trace increment is the nonzero constant 3h U(a,t0)^2/N(t0), up to a nonzero normalization (see the canonical and symmetric-kernel proofs); U(a,t0) is independent of a and nonzero. The invisible offset does not change this increment, nor does the Schur term, because L'_(t0) and J'_(t0) have the indicated annihilator and kernel. The skew part is irrelevant to S_11.

The first component of k is lam s^3+O(s^2), the others O(s^2). The determinant identity gives

    deg_s f=7,    [s^7]f=lam^2 gamma !=0.                  (4)

Indeed det S has s-degree <=6, all terms of k^T S k other than its first square have s-degree <=6, and that square has the displayed s^7 coefficient. This leading coefficient is constant, independent of b.

Let d=deg f. Since 7<=d<=9, for each orbit of absolute factors let r>=2 be the orbit length, m its ordinary degree, j its s-degree, and n its multiplicity. The constant nonzero leading s-coefficient of f implies every factor's leading s-coefficient is a nonzero constant and j>=1 (otherwise that factor is constant). Thus

    sum n r j=7,    d-7=sum n r(m-j).

d=8 is impossible. If f9=0 then d=7 for every compatible graph, so f8=0 and the capacity lemma applies. For d=9 there is exactly one orbit with r=2,n=1,m=j+1, and m is 2 or 3 (m=4 would leave ordinary degree 1, impossible). Every other orbit has m=j. Accounting for the remaining ordinary degrees gives exactly the three possibilities, with each record (r,m,j):

    [(2,2,1),(5,1,1)]
    [(2,2,1),(2,1,1),(3,1,1)]
    [(2,3,2),(3,1,1)].

An affine linear orbit of length r<=3 gives a rational nonradical root of f9: normalize its s-coefficient to one and view its constant and homogeneous coefficients in F_(q^r). Because f is zero-free, the rational linear evaluation map F_q^3->F_(q^r) cannot be surjective. It has rank <r<=3 and thus a nonzero kernel, whose nonzero vectors are nonradical since the coefficient of s is one. At any such vector the leading homogeneous linear factor vanishes. The capacity lemma rules out full completion. Consequently only the first orbit pattern can occur in a full completion, giving (2) by normalization. Its fivefold linear norm must have homogeneous evaluation map injective, for the same nonradical-root reason, and c5 outside the image for zero-freeness.

In (2) the leading ordinary term is

    f9 = c Q(b)Q^q(b) prod_(i=0)^4 (s+ell^(q^i)(b)),

where Frobenius superscripts act on coefficients. Hence deg_s f9=5, and (3) forces its s^5 coefficient 2 V v0^T G v1 nonzero. In particular when v1=0, or v0^T G v1=0, full completion is impossible. If v0^T G v1 has any simple rational linear factor and f9 has s-degree 5, the orbit lemma gives maximality (no compatible graph).

Finally V divides f9 by (3). The fivefold linear factor is monic in s, so V divides Q Q^q. Over F_(q^2), V splits into conjugate distinct lines; Q contains at least one of them. Therefore Q Q^q is proportional to V times the norm of the other linear factor of Q. Comparing s^5 coefficients gives the binary norm condition for v0^T G v1.

Let psi:F_(q^2)->F_q be any nonzero rational linear functional with kernel F_q. The quadratic factor in (2) has no rational zero exactly when psi(Q+L+c2) has no rational zero in b, since s can cancel any F_q value. If psi(Q) has rank two, completing squares and the split-product or nonsplit-norm representation of binary quadratic forms over odd fields shows all field values occur, contradiction. For rank zero, psi(L)=0 and psi(c2)!=0; for rank one, the linear part must vanish on the quadratic radical (otherwise varying a radical coordinate obtains a zero), and the remaining univariate quadratic has nonsquare discriminant. For example, if Q Q^q is proportional to V^2, then Q is proportional to V or to the square of one conjugate line. The latter is excluded: b->that line(b) is an F_q-linear isomorphism to F_(q^2); the polar form of psi(alpha z^2) is the nondegenerate pairing (z,w)->psi(2alpha zw). In the former, the rank condition forces Q=alpha V with alpha in F_q, and psi(L)=0, psi(c2)!=0.

This proves all assertions. **Subsequent extension:** [the all-nonzero-leading theorem](rank-three-cubic-nonsingular-agent13.md) eliminates the coupled norm2/norm5 branch (2), and all nonzero f9, for arbitrary cubic skew. The singular f9 with v0=0 and radical dependence is now closed by the [full degree-three theorem](rank-three-cubic-singular-agent13.md). Nor is the higher-degree skew branch. These are restrictions on canonical aligned stars, not on all sharp families.

## Replay

Run python3 ../sims/rank-three-radical-cubic-agent13.py (SymPy). It checks the cross-product determinant formula, split contraction, s^7 coefficient and orbit arithmetic exactly over the integers. The field-specific argument is analytic. Local replay: PASS. No independent review yet.
