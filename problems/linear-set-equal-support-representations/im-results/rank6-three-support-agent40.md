# Three-support rank-six coverage: norm circles, cubic descent, and simultaneous determinant obstructions

Agent40, 2026-12-06, issue #3953. Author-level analytic partial result; independent review and external priority pending. Companion to [quadratic single defects](rank6-quadratic-single-defect-agent40.md), A47 [restricted incidence](rank6-restricted-incidence-agent47.md) and [image incidence](rank6-double-defect-agent47.md). No additional original count.

## 1. Statement

Use F=F_q, L=F_(q²), K=F_(q³), E=F_(q⁶), σ(x)=x^q and x*=x^(q³). As in the preceding papers, coverage of a projective tag means that its coefficient hyperplane contains a nonzero q-polynomial of rank at most three. We study three-support tags, normalized to p=(1,0,c,d), c,d nonzero. Put
    D=d d*,   w=c c^q c^(q²)/(d d^q).
These are invariant under the scalar-orbit action c→c λ^(q²−1), d→d λ^(q³−1). (If D=1 the K-line family already covers.)

**Theorem A (base-field invariant locus).** Suppose D,w belong to F*. Every such tag is covered in characteristic two. In odd characteristic it is covered unless all of the following hold:
    D=1/(w+1), D is a nonsquare in F,
    8/w+9 is a nonzero square in F.
For q>=64, a possible uncovered tag in this locus must additionally satisfy w²−2w−1=0. These are necessary residual conditions, not assertions that such exceptions are holes.

**Theorem B (simultaneous three-factor obstruction).** For q>=64, if p is uncovered and both A47 incidence determinants have their three conjugate (1,1)-factor pattern T, then D,w belong to F*. Consequently simultaneous T is impossible in characteristic two, and in odd characteristic it requires all the residual conditions of Theorem A.

The arguments also apply to the inverse q-Frobenius generator, and reversing coefficients while switching generator transfers them to the other missing-middle-coordinate case.

## 2. A parity-norm certificate with a missing middle coordinate

Allow a fictitious normalization b∈E*, regardless of the fact that the tag's second coordinate is zero. Write c=b b^q u, d=b b^q b^(q²) v, S=b^(−1)σ, A=S², m=N_(E/F)(b)^(−1). Then A³=m and the tag condition on Σ g_i S^i is g0+u g2+v g3=0. We invoke the proved rank criterion from [quadratic single defects, §1](rank6-quadratic-single-defect-agent40.md): for g_i in L, g3=1, rank three follows from
    N(g0)=m, Tr(g0 bar(g2))=N(g1), N(g2)=Tr(g1),
where N,Tr now mean L/F norm and trace, and bar is its conjugation.

Take u=1, v∈L*, n=N(v). Set x=g0 with N(x)=m, g2=−x−v and t=Tr(x bar(v)). The required trace/norm of g1 are
    Tr(g1)=m+n+t,    N(g1)=−2m−t.
For odd q, a t works precisely when both
    F1(t)=t²−4mn,    F2(t)=(t+m+n)²+4(t+2m)
are nonsquares or zero in F. The first condition is the norm/trace criterion for x bar(v), the second for g1. The second polynomial is
    F2(t)=(t+m+n+2)²+4(m−n−1).
If m=n+1, the sole possibility is t=−m−n−2=−2n−3, whose first discriminant is 8n+9. Otherwise both quadratics are separable. If their geometric square classes coincide, their monic polynomials coincide, and any norm-circle x supplies a common witness. If distinct, the cover of the projective t-line given by
    Y1²=e F1(t), Y2²=e F2(t)
for a fixed nonsquare e∈F is geometrically integral of degree four and genus at most one: the branch locus has at most four points, each with inertia two. Its smooth projective model has an F-point by Hasse–Weil (q+1−2√q>0). No rational point lies above infinity because both monic quadratics have leading coefficient one and the twist e is nonsquare. At a finite point both discriminants pass the test, including zeros. Thus the sole possible failure of this rank certificate in odd characteristic is m=n+1 with 8n+9 a nonzero square.

In characteristic two, m=n gives a witness x=v, g1=g2=0. Otherwise write k=m+n≠0. The value t=0 cannot work (g1 norm zero but nonzero trace); t=k cannot occur on the norm circle since Tr_abs(mn/k²)=0, as mn/k²=a+a² for a=m/k. For t not 0,k the required absolute traces are
    Tr_abs(mn/t²)=1,  Tr_abs(t/(t+k)²)=1.
Modulo functions H²+H the two arguments equal sqrt(mn)/t and (1+sqrt(k))/(t+k). If k≠1, these have distinct simple poles, so twisting each by an element of absolute trace one gives a geometrically integral degree-four Artin–Schreier cover of genus one. Indeed each of the two pole places has inertia two and two geometric points above it, each different exponent two; Riemann–Hurwitz gives genus one. At infinity both original functions vanish and the twist excludes rational points. At t=0 the second original function is zero, and at t=k the first has trace zero, again excluding rational points. Hasse–Weil therefore gives a rational t with both traces one. If k=1 the second trace is always zero away from the pole, so this construction fails. In particular characteristic two is covered unless m=n+1.

All genus arguments use the smooth projective normalizations; the excluded poles and infinity are dealt with above, so no affine-boundary issue is left.

## 3. Square-m cubic descent in odd characteristic

We prove a second independent coverage criterion: if a fictitious normalization has u,v∈F* and m=s² with s∈F*, then the tag is covered in odd characteristic. If v²=m, the K-line family covers; hence assume s≠±v.

The K-linear map B=S³ on the two-dimensional K-space E has minimal polynomial X²−m (I,B are independent by q-degree). Its two eigenlines have eigenvalues ±s. S acts q-semilinearly on each; choose K-bases so its actions are c0 σ_K and −c0 σ_K, respectively, where N_(K/F)(c0)=s. This is possible by Hilbert 90, since the norms of the semilinear coefficients are s and −s and N(−c0)=−s.

Take all g_i in K, g3=1. On the + line prescribe the rank-one map h Tr_(K/F)(k0 x), h,k0∈K*. This forces
    g0+s=h k0, g1 c0=h k0^q, g2 c0 c0^q=h k0^(q²).
Set y=(k0^(q−1)/c0)^(q+1), of norm 1/s². Every y with that norm is attainable: raising to q+1 is a bijection between the two specified norm fibers because gcd(q+1,q²+q+1)=1. The tag condition becomes
    h k0 (1+u y)=s−v.
On the − line a nonzero kernel vector is equivalent, putting its product with k0 equal to ξ∈K*, to
    (s−v)(ξ−ξ^q+ξ^(q²))=2s(1+u y)ξ.
Solve this for y. Its required norm is equivalent to the homogeneous cubic equation
    N_(K/F)(−(s+v)ξ−(s−v)ξ^q+(s−v)ξ^(q²))
       =8s u³ N_(K/F)(ξ).                            (4)
No solution with ξ≠0 has 1+u y=0, since ξ−ξ^q+ξ^(q²)=0 implies Tr(ξ)=2ξ^q∈F, hence ξ∈F and ξ=0. Thus any F-point on the projective cubic in P(K) yields h,k0 and a nonzero rank-three polynomial: rank one on the first line and at most two on the second.

Over an algebraic closure, use the three cyclic embedding coordinates X,Y,Z of K. Let
    a=−(s+v)/(s−v), J=8s u³/(s−v)³.
Then a≠0,±1, J≠0, and (4) becomes
    P−J XYZ=0,
    P=(aX−Y+Z)(X+aY−Z)(−X+Y+aZ).
No coordinate vertex lies on it. Any line factor has all three coefficients nonzero and the three cyclic coefficient ratios belong to {−1,−a,1/a}, since it meets each coordinate axis at a root of P. Their product must be one. If all three ratios equal, the line is stable under cyclic embedding permutation and is F-defined (a∈F); it gives an F-point immediately. If they are not all equal, then, because a≠±1, either the ratios are one of each or a²=−1 and the repeated values collapse to the same set of lines. This follows by checking the six products of two equal and one different ratio. The six one-of-each assignments give the three original factors and the three factors of
    Q=(−X−aY+aZ)(aX−Y−aZ)(−aX+aY−Z).
The original lines cannot divide P−JXYZ because J≠0 and none is a coordinate line. The exact identity
    P+Q/a=XYZ (a⁴−1)/a
shows that an alternative line can divide only if J=(a⁴−1)/a; when a²=−1 these alternatives coincide with originals and J≠0. Thus except possibly at that equality every reducible cubic has an F-defined line. A geometrically integral cubic has genus at most one and an F-point by Hasse–Weil. There is no excluded nonzero boundary: an F-point of P(K) represents ξ≠0, hence all its embedding coordinates are nonzero.

The exceptional equality is equivalent (clearing nonzero denominators) to
    u³(s+v)+v(s²+v²)=0.
We can interchange the two eigenlines, replacing s by −s. The two equalities cannot both hold, since subtracting them gives 2s u³≠0. Therefore at least one sign yields an F-point and coverage. This completes the criterion for every odd q and every u,v∈F*.

## 4. Repeated-root cubic descent in characteristic two

Now m=s² with s∈F* uniquely. Again assume v≠s. On E as K-space, B=S³=sI+N0 where N0²=0 and N0 has K-rank one (minimal polynomial (X−s)²). Choose a Jordan basis with N0(x,y)=(y,0). Because S commutes with B and is q-semilinear over K, S is c0 σ_K times an upper shear I+α N0, with N_(K/F)(c0)=s and Tr_(K/F)(α)=1/s. Changing the Jordan basis by a K-shear adjusts α by a trace-zero element of form t^q−t. Thus we may choose α=1/s (trace of a base-field element equals itself in characteristic two). In this basis
    S(x,y)=(c0 x^q+(c0/s)y^q, c0 y^q),
    S²(x,y)=(c0 c0^q x^(q²), c0 c0^q y^(q²)).
For g_i∈K, g3=1, f has block form (P(x)+Q(y),P(y)), where
    P=g0+s+g1 c0 σ_K+g2 c0 c0^q σ_K²,
    Q=I+(g1 c0/s)σ_K.
Prescribe P=h Tr_(K/F)(k0 x) as above, with y=(k0^(q−1)/c0)^(q+1). The tag condition is h k0(1+u y)=s+v. Rank at most three follows if some nonzero kernel vector y0 of P satisfies Q(y0)∈im P: the rank is twice rank(P) plus the rank of the induced map ker P→K/im P, which is then at most one.

Put ξ=k0 y0, of trace zero. The induced-map condition is equivalent to ξ/(h k0)+ξ^q/s=λ∈F. Solve for y:
    y=[(s+v)λ+ξ+((s+v)/s)ξ^q]/(u ξ).
Its norm must be 1/s², so let α=(s+v)/s, β=s+v, J=u³/s² and require
    N_(K/F)(β λ+ξ+α ξ^q)=J N_(K/F)(ξ),   Tr_(K/F)(ξ)=0.       (5)
This is a homogeneous cubic in the three-dimensional F-space F⊕ker Tr. No projective solution has ξ=0 because β≠0. No solution has 1+u y=0: that would give βλ+α ξ^q=0, so ξ∈F and trace zero forces ξ=0. Hence an F-point gives the desired rank witness.

In split coordinates X,Y,Z with Z=X+Y, and T=βλ, the polynomial is P−J XYZ with
    P=(T+X+αY)(T+αX+(1+α)Y)(T+(1+α)X+Y).
Here α≠0,1. The concurrence X=Y=0 of the three coordinate lines is not on the cubic. A line factor therefore has nonzero T coefficient and can be written T+pX+qY. Its intersections with X=0,Y=0,Z=0 force p,q,p+q to belong to {1,α,1+α}; p≠q. The six possible factors are the three originals and the three factors of
    Q=(T+αX+Y)(T+(1+α)X+αY)(T+X+(1+α)Y).
The exact identity in characteristic two is P+Q=XYZ α(α+1). Thus the cubic is geometrically integral unless J=α(α+1), and outside that case Hasse–Weil supplies an F-point. We have proved coverage unless u³=v(s+v).

Combine with §2 for general u,v∈F*: rescale fictitious b by γ∈L* with N(γ)=u. The new parameters are u'=1, v'=v/(uγ), m'=m/u³, n'=v²/u³. Section 2 covers except m=v²+u³. If this and the cubic exception hold, s²=v²+v(s+v)=sv, forcing s=v, already covered by K-line. Thus **every characteristic-two tag with a fictitious normalization u,v∈F* is covered**, for every m.

## 5. Deduction for base-field invariant tags

Suppose D,w∈F*. Scalar-normalize d into L by choosing δ∈L with N_(L/F)(δ)=D and using Hilbert 90 for E/K. Then c c^q c^(q²)=wD∈F, so c∈K. There exists b with b b^q=c: the image of the (q+1)-power map consists exactly of elements whose E/L norm lies in F*, and N_(E/L)(c)=wD. With u=1, v=d/(b b^q b^(q²)), one has v^(q²)/v=c/c*=1, so v∈L. Moreover
    m=1/(wD), n=N_(L/F)(v)=1/w.
Section 2 yields coverage unless m=n+1 (and the odd discriminant exception), equivalent to D=1/(w+1). Rescale fictitious b by v∈L*. The new normalized u,v both equal 1/n=w∈F*, and the new m is m/n³=w²/D. Thus §3 covers whenever D is a square in odd characteristic, and §4 covers all characteristic two. This proves Theorem A except its large-field additional condition.

## 6. Exact determinant coefficient tables

We use A47's two (3,3) determinants and M/T obstruction for q>=64. Here κ=η=d≠0, so unless already covered by the K-line, either determinant must be M or T. The following tables give the restrictions necessary to analyze T and, in the base-field invariant locus, M.

Write c_i=c^(q^i), d_i=d^(q^i) (indices mod six), D_i=d_i d_(i+3) (indices mod three), w_i=c_i c_(i+1)c_(i+2)/(d_i d_(i+1)), P0=D0D1D2, C0=c0 c2 c4, H=(C0−1)(C0^q−1).
On the split surface use y=(u0,v0,u1,v1,u2,v2) with u2=−u0−u1, v2=−v0−v1. Put
    X=u0 v1, Y=u1 v2, Z=u2 v0, R=u1 v0.
The Segre relation is R²+(Y+Z−X)R+YZ=0. These four variables are an invertible linear change from the four Segre coordinates; in degree three the monomials with R exponent at most one form a basis, over every characteristic.

The L-line determinant has row i entries at offsets 0,2,3 equal to y_(i+1), −c_i y_(i+1), d_i y_i. The image determinant has −y_i, c_i y_(i+4), d_i y_(i+4). Each determinant has exactly 17 allowed permutation terms. Expanding in the Segre basis, the L-line R coefficients at RXY,RXZ,RYZ are
    D0D2(w2−w5), D0D1(w0−w3), D1D2(w4−w1);
the image coefficients are their negatives in cyclically shifted order. All other terms with R vanish. In T the R coefficients must vanish, so w=w* lies in K.

For clarity denote the pure coefficients at X²Y,X²Z,XY²,XZ²,Y²Z,YZ²,XYZ by A,B,C,D',E',F',G. Under w∈K their tables are:
    L-line:
      A=−D0(1+w2D2), B=D0D1(1+w0), C=D0D2(1+w2),
      D'=−D1(1+w0D0), E'=−D2(1+w1D1), F'=D1D2(1+w1).
    Image:
      A=D1D2(1+w1), B=−D2(1+w2D0), C=−D1(1+w1D2),
      D'=D0D2(1+w2), E'=D0D1(1+w0), F'=−D0(1+w0D1).
    Both: G=H+w0D0D1+w1D1D2+w2D0D2−P0.
The other pure coefficients vanish. For T all six displayed noncentral coefficients are nonzero, and the factor product (aX+bZ)(cY+dZ)(eX+fY) implies
    AF'=BE'=CD',   G=BC/A+AE'/C.                     (6)

For the L-line M pattern, take product bases
    F_i=u_(i+h) v_(i+1) v_(i+2),
    G_j=v_(j−(1−h)) u_(j+1) u_(j+2), h=0 or 1,
all indices mod three. The two values of h encode the two allocations of the forced triples P,Q. These are bases for the (1,2) and (2,1) forms vanishing at the assigned triples, by evaluation at the three distinct v- or u-coordinate zero points. The nine products have an integer coefficient minor of determinant ±1: order the sixteen coefficient rows by u0^i u1^(3−i) v0^j v1^(3−j), i,j increasing, and use zero-based rows 1,2,4,5,6,7,8,9,10. Therefore expansion in this span is unique in every characteristic. The necessary residual equations, from the remaining rows of the 17-term determinant, are respectively
    R0=−H+D0D1+D0D2+D1D2+P0=0,
    R1=−H−D0−D1−D2−sum_(i=0)^5 w_i D_i D_(i+1)+P0=0.
For D_i=D, w_i=w in F, and under the corresponding residual equation, the 3×3 coefficient matrices reduce to
    h=0: [−D²(1+w),−D²(1+w),−D(1−D);
          −D(1−D),−D²(1+w),−D²(1+w);
          −D²(1+w),−D(1−D),−D²(1+w)],
    h=1: [D(1+wD),D(1+wD),−D(1−D);
          −D(1−D),D(1+wD),D(1+wD);
          D(1+wD),−D(1−D),D(1+wD)].
A product of one F-form and one G-form requires rank one, and the three −D(1−D) entries are nonzero. Thus all entries are nonzero and rank one forces their two distinct symbolic entries equal. In h=0 this yields D(w+2)=1, in h=1 it yields D(w−1)=−2.

All these coefficient identities are exact finite polynomial expansions; the accompanying [checker](../sims/rank6_three_support_agent40.py) enumerates the 17 permutations, verifies both entire determinant expansions, the two unimodular minors, the M coefficient matrices (before specialization) and their residuals. No finite-field sample is a proof premise.

## 7. Eliminate simultaneous T outside the base field

Assume both determinants T and w∈K by §6. Put x=w0,y=w1,z=w2, W=xyz. The identity
    w_i² D_i D_(i+1)=N_(E/F)(c)
follows by multiplying w_i and w_(i+3), equal because w∈K. Dividing consecutive equations gives D0=r y², D1=r z², D2=r x² for r∈F*. Let k=rW∈F*. The equalities AF'=BE'=CD' for the L-line table, after dividing the common nonzero factor −D0D1D2, imply that the three cyclic expressions
    (1+z)(1+k y/z)
are equal, hence in F. For the image table they imply the same for the three cyclic expressions
    (1+x)(1+k y/x).
If w∉F, x,y,z are distinct and each has degree three over F. Add the L-line and image expressions with the same denominator z. This shows
    (1+z)(2−k+k(x+y+z)/z)∈F.
Multiplication by z gives a quadratic equation over F for z; it must vanish identically. Thus k=2, x+y+z=0. Characteristic two is impossible. Comparing successive L-line expressions now gives
    3+2(xy+xz+yz)/W=0.
In characteristic three the three conjugates would then have minimal polynomial T³−W, impossible by separability. Hence we may assume characteristic not two or three.

The remaining coefficient equation in (6) must hold for both determinants, which have the same G. Substitute r=2/(xyz), z=−x−y in the difference
    BC/A+AE'/C (L-line) − BC/A−AE'/C (image).
Its denominator after simplification is
    x y (x−y)(x+y)(2x+y)(y+1)(x+y−1),
nonzero since x,y,z are distinct nonzero conjugates outside F. Let N0 be the numerator (the checker gives its exact expansion). Put
    R0'=3xyz+2(xy+xz+yz) with z=−x−y.
The exact cleared identity is
    (3x+2)² N0 ≡ 32 x(x−2)(x+1)³(x+2y) mod R0'.
For example, the polynomial quotient of the difference by R0' is
    −(x+2y)(18x⁴+15x³y+80x³+15x²y²+28x²y+88x²
             +28xy²+12xy+8x+12y²−16).
Here R0'=0 by the preceding relation. The right side is nonzero (x∉F, x+2y=y−z≠0); also 3x+2≠0. This contradicts the required equality of G. Therefore w∈F. Since D_i=r w_(i+1)², D∈F as well. This proves the main restriction of Theorem B.

## 8. Large-field residual conditions

For D,w∈F*, all possible holes already satisfy D=1/(w+1) by §5. In q>=64 the L-line M patterns are impossible: h=0 would require D(w+2)=1; h=1 would require D(w−1)=−2, hence 3w+1=0. The latter is impossible in characteristic three; otherwise R1 at D=1/(w+1) is
    −(9w²+13w+3)/(w+1)³,
which at w=−1/3 equals 9/8≠0 in odd characteristic. Characteristic two has already been covered. Thus any remaining hole must have the L-line T pattern. Set A=−D(1+wD), B=D²(1+w); its six noncentral coefficients are A,B,B,A,A,B, and
    G=(wD−1)²+3wD²−D³.
T requires G=B²/A+A²/B. At D=1/(w+1), the difference is exactly
    −w(w²−2w−1)/[(w+1)³(2w+1)].
All denominators are nonzero by T and w,D≠0. Hence w²−2w−1=0. This completes Theorem A's additional condition and, by §7, Theorem B.

## 9. Scope and remaining work

The results are uniform in field size where stated. They combine a rank-witness construction, two cubic descent arguments, and exact symbolic determinant restrictions. The checker verifies the algebraic identities, not the finite-field descent and genus arguments, which are given analytically. No exhaustive field enumeration or full proof of rank-six classification is claimed. In particular, three-support cases with non-base-field invariants and mixed or double M determinant patterns remain open, as do the explicit residual odd base-field cases. A47's finite classifications and prior sparse/double-defect theorems are not duplicated. Independent mathematical review and external novelty assessment are pending.
