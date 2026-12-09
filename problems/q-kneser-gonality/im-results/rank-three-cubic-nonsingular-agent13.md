# Radical-dependent cubic skew: all nonzero leading determinants are obstructed

Agent 13, 2026-12-02, issue #153. Analytic extension of [the radical cubic theorem](rank-three-radical-cubic-agent13.md) and [Agent 15's radical-independent theorem](rank-three-cubic-general-agent15.md). Independent review and external priority assessment pending.

## Theorem

In the canonical aligned rank-five mixed-cubic partial-star setting of the preceding notes, assume q=2 mod 3, char>3, q>=272949. Allow every formally invisible symmetric offset and every trace-skew polynomial of degree <=3, with no radical-independence condition. Write the homogeneous cubic cross-product vector in the adapted rational basis as

    k3(b,s)=v0 s^3 + v1(b) s^2 + v2(b) s + v3(b),

with V, G, e, b, s and Schur D as in the [preceding theorem](rank-three-radical-cubic-agent13.md). Put f=det D and f9=det D3 (its homogeneous degree-nine part).

* Every nonzero v0 is obstructed even if f9 is identically zero.
* Every nonzero f9 is obstructed, for arbitrary v0,v1,v2,v3.
* When v0=0 and f9 is nonzero, the extension weight is <=2q^4 or <=q^3(q+1), unless the core is maximal. The residual identically singular f9 with v0=0 and radical-dependent k3 is closed in the subsequent [full degree-three theorem](rank-three-cubic-singular-agent13.md).

In particular no nonsingular-leading canonical degree-three skew offset completes, even fractionally. This is not a classification of all sharp stars or a solution of unrestricted odd equality.

## 1. Common notation and orbit rules

In the rational basis starting with e, write D=S+[k]_x and S3=V(b) G(b). In split coordinates l0+l1+l2=0, G has zero diagonal and G_ij=l_k. The l_i are the three conjugate slopes of an irreducible binary cubic. The quotient identity

    sum l_i (b/t0)_i = kappa V(b),   kappa!=0

holds by the canonical formula; G e=-l in split coordinates. The homogeneous degree-two symmetric part S2 of D has B-dependent part -sym(L'_a B^(-1) J'_a), where B is the invertible lower-left block of an extra graph, L'_a,J'_a are the transformed multiplication maps, and a=b+s t0. The coefficient A=[s^2]S2 kills e on both sides. The full S is at most quadratic in s, and e^T S e has degree one in s with nonzero constant slope gamma. Hence e^T[s]S2 e=0. These statements follow from the classified invisible symmetric quadratic, the Schur term (e^T L'_t0=0, J'_t0 e=0), and the prescribed nonzero constant trace increment in the radical direction, as proved in the preceding note. We use

    det(S+[k]_x)=det S+k^T S k.

By the Cafure--Matera estimate cited in the preceding theorem, each orbit of absolute irreducible factors of the zero-free f has length r>=2. Write m=ordinary degree, j=full s-degree, t=s-degree of the ordinary leading homogeneous form of a factor; all are constant on the orbit, and multiplicities n are constant. Then

    deg f=sum n r m,  deg_s f=sum n r j,
    deg_s (top f)=sum n r t,   0<=t<=j<=m.

If j>t, the leading-in-s coefficient of the factor has b-degree <=m-j-1, otherwise <=m-j. Thus increasing s-degree from the ordinary top polynomial to f costs at least two in the b-degree of the leading-in-s coefficient (the orbit size). If the leading-in-s coefficient of f is a nonzero constant, each factor has j>=1 and constant leading-in-s coefficient.

We also use two consequences from the preceding proof:

(A) A rational nonradical zero of nonzero f9 forces all compatible B to obey a fixed nontrivial inverse evaluation equation u B^(-1)z=c, so extension weight <=q^4.

(B) A rational linear factor of the leading-in-s coefficient of f9 has multiplicity a sum of multiples of the corresponding orbit lengths. Any s-independent leading binary factor with a rational projective root gives a rational nonradical zero of f9. Thus when f9 has no such zero, all rational linear factors in the leading-in-s coefficient come from s-dependent leading factors. An orbit of length 2 of s-dependent linear leading forms also gives a rational nonradical zero: a normalized linear form over F_(q^2) is a map F_q^3->F_(q^2) with nonzero s-coefficient, whose kernel has a nonradical vector.

Finally for a fixed rational w not in the e-line, A has w^T A w affine-linear in the inverse block, with B-dependent part -(w^T L'_t0) B^(-1)(J'_t0 w). Both row and column nonzero. Any constraint w^T A w=0 bounds the weight of the graphs obeying it by q^4. If the full coefficient [s^2]D kills e on both sides and has rank <=1 with no b-dependence, its complementary 2x2 block has the form -L'_t0(C_fixed+B^(-1))J'_t0 in the quotient. A nonzero kernel of C_fixed+B^(-1) yields B^(-1)z=-C_fixed z for some projective z (at most q+1 lines). The evaluation-capacity bound is q^3(q+1), exactly as in Agent 15's argument.

## 2. Eliminate the remaining v0!=0 norm-factor case

The preceding radical theorem excluded v0 off the e-line by maximality, and for v0=lam e!=0 excluded f9=0 and all but the following form for a fractional completion:

    f9 = c Q(b)Q^q(b) prod_(i=0)^4(s+ell^(q^i)(b)),

where Q is binary homogeneous quadratic over F_(q^2), Q Q^q divisible by V, and the linear map (b,s)->s+ell(b) to F_(q^5) injective over F_q. We now exclude this last case.

Choose b0 at a projective root of l0, with rational quotient coordinates (1,theta), theta of degree 3 over F_q. Such a chart exists since the irreducible cubic has no rational root at infinity. Work over F_(q^3) in split coordinates, with fixed congruences undone if needed (the cross vector transforms linearly under congruence, so its s-degree remains <=3). The l1,l2 are nonzero and opposite there; V(b0)!=0. The determinant identity becomes

    (f9/V)(b0,s) = 2 l1(b0) k_0(b0,s)(k_2(b0,s)-k_1(b0,s)),

up to a fixed nonzero normalization. Both factors in s have degree <=3. The binary factor Q(b0)Q^q(b0) is nonzero: its roots have degree at most two over F_(q^2), so cannot include the degree-three point over F_(q^2) (coprime extension degrees). On the other hand the fivefold norm in s is irreducible over F_(q^3). Indeed write ell(b)=alpha b1+beta b2 with alpha,beta in F_(q^5). If ell(b0)=alpha+theta beta belonged to F_(q^3), expand alpha,beta in an F_q-basis of F_(q^5) containing 1. This basis remains independent over F_(q^3) since the extension degrees 3 and 5 are coprime. Every nonconstant-basis coefficient satisfies a_i+theta b_i=0 with a_i,b_i rational, hence both zero. Then alpha,beta are rational, contradicting injectivity. Thus ell(b0) has degree 5 over F_(q^3) in the compositum F_(q^15); its conjugates there are precisely the five values displayed, because Frobenius cubed generates the cyclic group of order 5. An irreducible quintic cannot divide a product of two polynomials of degree <=3. Contradiction.

This proves full noncompletion for every v0!=0, including the coupled norm2/norm5 branch.

## 3. v0=0, v1 not identically in the e-line, f9!=0

Now deg_s k<=2 and deg_s S<=2, so deg_s f<=6. Since S3 is independent of s, deg_s f9<=4. Write c=[s^2]k2 for the constant radical quadratic skew cross vector; [s^2]k=v1(b)+c. The s^6 coefficient of f is

    (v1(b)+c)^T A (v1(b)+c),

because det A=0. If f has s-degree 6, at least one orbit has j>t, so its leading coefficient has b-degree <=9-6-2=1 by the orbit rule. If f has smaller s-degree, the coefficient is zero. In either case its homogeneous quadratic part v1(b)^T A v1(b) vanishes identically. Choose a fixed rational b with v1(b) not in the e-line. The inverse-evaluation bound in Section 1 gives weight <=q^4 for all compatible graphs. This does not require the leading s-degree of f9 to be exactly four.

## 4. v0=0, v1=ell(b)e (including ell=0), f9!=0

If f9 has any rational nonradical zero, (A) already applies, so assume none. Now deg_s f9<=3 because e^T G e=0. If ell!=0 and deg_s f9=3, its s^3 coefficient is 2V ell e^T G v2. The unique s-dependent top orbit must have length 3, top s-degree one, multiplicity one. By (B) all rational linear factors of this coefficient have multiplicities divisible by 3. But V is nonsplit and the remaining binary polynomial ell e^T G v2 has degree four and contains a rational linear factor ell: if that factor has multiplicity three, the residual degree one is also rational, and if it has multiplicity four, it is not divisible by three. Both impossible. Thus deg_s f9 is 0 or 2 (degree one impossible by orbit sizes). In particular when ell!=0, e^T G v2=0 identically.

### 4a. c=[s^2]k2 belongs to the e-line

The full [s^2]D kills e on both sides. Its lower 2x2 block M(b) has symmetric part from A and skew scalar ell(b)+c_e. As e^T[s]D e=gamma!=0, the s^6 coefficient is zero and the s^5 coefficient is gamma det M(b). If ell!=0 then det M has a nonzero quadratic part ell^2, so f has s-degree 5. If ell=0 and rank M=2 the same conclusion holds, with constant leading coefficient.

But deg_s f=5 is impossible when deg_s f9 is 0 or 2:
* If top s-degree 0, every s-dependent orbit factor has m>=j+1. A contribution 5 is either an orbit of length 5 with j=1, or two orbits with lengths 2 and 3 and j=1, counting multiplicity. Total degree at least 10.
* If top s-degree 2, its s-dependent orbit has length 2, t=1, m>=2 (the linear case gives a rational nonradical zero). Full s-degree 5 has increment 3, necessarily from a length-3 orbit increasing j from zero to one, with m>=2. These two distinct orbits require degree >=4+6=10.

Consequently ell!=0 yields maximality in this branch; ell=0 forces rank M<=1, giving weight <=q^3(q+1) by Section 1.

### 4b. c not in the e-line, s^6 coefficient zero

The s^6 coefficient is c^T A c, because v1=ell e and A kills e. If it is zero, the fixed-w bound with w=c gives weight <=q^4.

### 4c. c not in the e-line, s^6 coefficient nonzero

The s^6 coefficient is a nonzero constant. Thus every absolute factor has j>=1. Since deg f=9 and deg_s f=6, the total difference 3 forces exactly one orbit of length 3, multiplicity one, with m=j+1, and all other orbits have m=j. Such other orbits cannot contain a top s-degree 0 factor (their constant highest s-coefficient gives a top s^j term). If the top s-degree is 2, this is impossible: the exceptional orbit contributes a multiple of 3 to the top s-degree, so contributes zero. The other orbits would contribute degree 2, while the exceptional orbit would then have ordinary degree 7, not a multiple of 3. Equivalently, the exceptional orbit has m>=2 and either m=2 with leftover degree 3 (a length-3 orbit of linear factors with top s-degree 3), or m=3 with no leftover. Thus top s-degree must be zero and the only factor pattern is a length-3 orbit of cubic factors each with full s-degree two and top s-degree zero. (For m=2 the other linear factors cannot have top s-degree zero.)

In particular the homogeneous degree-eight coefficient f8 has s-degree <=2: it is the sum of products of two degree-three top binary forms and one degree-two form. This assertion includes f8=0.

We use the s^4 coefficient of f8. From the determinant identity its B-dependent part is exactly the s^4 coefficient of

    -tr(adj(S3) sym(L'_a B^(-1) J'_a))
    - k3^T L'_a B^(-1) J'_a k3.

The trace term has s-degree <=2. The left row and right column in the second term each have degree <=2 in s because e^T L'_t0=0 and J'_t0 e=0. Their s^2 coefficients are

    u_b=v2(b)^T L'_t0+ell(b)e^T L'_b,
    z_b=J'_t0 v2(b)+ell(b)J'_b e.

Thus [s^4]f8=0 forces u_b B^(-1) z_b to equal a fixed scalar. Under the trace duality X^*=K/F_q, the row and column u_b,z_b correspond to the same quotient element. In split coordinates this element is rho(v2(b)+ell(b)b/t0) (use inverse congruence for the vectors), so both are nonzero simultaneously. If it is not identically zero, choose rational b with nonzero value (polynomial degree <=2, q>2). Evaluation capacity then gives weight <=q^4 for this subbranch.

If it is identically zero, v2=-ell b/t0+r(b)e in split coordinates. When ell!=0, e^T G v2=ell kappa V, contradicting the vanishing s^3 coefficient of f9. If ell=0, then v2=m(b)e. When m=0, k3 is radical-independent and Agent 15's theorem applies. Otherwise the s^3 coefficient of f8 is

    2 m(b) e^T S3(b) c.

Indeed tr(adj S3 S2) has s-degree <=2; in k3^T S2 k3 the possible s^3 terms vanish because A e=0 and e^T[s]S2 e=0. In 2 k3^T S3 k2 the displayed term is the unique s^3 term. It cannot vanish identically because e^T G(b)c=-l(b)^T c in split coordinates and c not on the e-line. Contradiction.

Combining subbranches 4b and 4c gives weight <=2q^4, strictly below q^3(q^2-1). The radical-independent special case uses the prior theorem's stated bounds, also at most 2q^4 or q^3(q+1) in the nonzero-leading branch. This finishes all nonzero leading determinants.

## 5. Replay and remaining frontier

The accompanying [exact symbolic replay](../sims/rank-three-cubic-nonsingular-agent13.py) checks the f8 coefficients, B-dependent rank-one evaluation factor, and orbit arithmetic (PASS locally). The degree-three specialization uses only coprime finite-field extensions. No statistical or computational assumption enters the proof. The subsequent [full degree-three theorem](rank-three-cubic-singular-agent13.md) also closes the singular f9=0 case with v0=0 and genuinely radical-dependent k3. Higher-degree skew, small fields, nonmonomial twists and unrestricted equality remain open.
