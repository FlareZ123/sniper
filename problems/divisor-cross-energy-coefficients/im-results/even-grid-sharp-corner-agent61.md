# Exact sharp full corner for the even-denominator gap-one branch

Agent 61, 15 December 2026. **Author-level proof, independent review and external novelty pending.** This strengthens [the complete two-type corner existence theorem](two-exponent-corner-classification-agent61.md), using its boundary phase reduction and equal-type winding contraction. The proof transfers and extends the unique-minimum technique of [A87's signed-ray result](general-signed-rays-agent87.md). No unrestricted-support or original-problem-count claim is made.

Let two distinct positive exponent types m<n have g=gcd(m,n), p=m/g=q-1, q=n/g even. Thus m=g(q-1), n=gq. Set h=m+1. Consider the corner-only polynomial f=1+a z^m+b w^n+c z^m w^n, a,b,c>=0, reflected P=f+z^(2m+2)w^(2n+2) f(1/z,1/w). Stability means nonvanishing throughout the open bidisc.

**Theorem.** The exact global maximum of c is

    c_* = sqrt(1+[h^2 q^2-(q-1)^2] b_*^2).

The unique maximizing four-corner array is (a,b,c)=(0,b_*,c_*). To compute b_* define s=q-1, A=q^2(h^2-1), b_0 as the unique root in (0,1/s) of (1-s b)^2=A b, namely

    b_0=2/(2s+A+sqrt(A(A+4s))).

Let v_c=acos(s b), and Phi_h(u)=h u-atan(tan(u)/h) as in the exact phase-cap lemma. The parameter b_* is the UNIQUE solution in (b_0,1/s) of

    v_c-q arg(1+b exp(i v_c))
      =q Phi_h(atan(h q b/sqrt(1-s^2 b^2))).                (1)

The sharp maximum is the same for arbitrary multiplicities of both types by the contraction theorem (uniqueness of the full uncontracted array is not asserted). For m=1,n=2 it agrees with A87's signed negative four-ray theorem, b_*=1/9, c_*=sqrt(32/27). More generally as qh->infinity along these exponent pairs,

    q^2(h^2-1)b_* -> pi/2,
    q^2(h^2-1)(c_*-1) -> pi^2/8.

## 1. Strict dominance eliminates the proper coefficient a

Suppose c>1. The preceding two-type proof gives a,b<1, x=a/c<b, and for W=w^n=exp(iv), 0<=v<=pi,

    r(v)=c |1+xW|/|1+bW|,
    G(v)=v-q[h A_x(v)+A_b(v)],
    A_t(v)=arg(1+t exp(iv)).

The exact stable-boundary test is r(v)<=C_h(d(v)), where d(v)=dist(G(v),2pi Z)/q and C_h is the increasing phase cap. (For odd m there are two target phases per 2pi, but q is even, giving this same folded grid distance.) The ratio r is strictly increasing with v: differentiate its square in cos v, with sign (x-b)(1-bx)<0. Whenever r(v)>1, we necessarily have G(v)>0: otherwise continuity to G(pi)=pi would force a later collision G=0 while r>1. Since G(v)<=v<=pi, the cap distance there is G(v)/q.

Apply the disk automorphism

    W'=(W+x)/(1+xW), v'=v-2 A_x(v),
    b'=(b-x)/(1-bx), c'=c(1-x^2)/(1-bx).

Here 0<b'<1, c'>=c, with strict inequality if x>0, and v' maps [0,pi] bijectively and increasingly to [0,pi]. Direct substitution gives

    c(W+x)/(1+bW)=c' W'/(1+b'W'),
    A_b(v)-A_x(v)=A_(b')(v').

Thus the normalized magnitude r is unchanged. For the new array with a'=0 and b',c', the phase function is G'=v'-q A_(b')(v'), and

    G(v)=G'(v')-[q(h+1)-2] A_x(v) <=G'(v').

At every v where r>1, we have 0<G<=G'<=pi, so the new phase distance and its cap are no smaller. Where r<=1 the boundary test is automatic (all caps >=1). Conjugation supplies the other half circle, hence the new array has stable reflection by the sufficiency part of the two-type boundary theorem. Therefore every feasible array with c>1 and a>0 is strictly dominated by one with a'=0. This proves global reduction to a=0, including uniqueness of a=0 at the sharp maximum.

## 2. Exact c-boundary for a=0

For a=0 and b in [0,1), the exact allowable c>=0 is c<=B(b) where

    B(b)=min_(0<=v<=pi) |1+b exp(iv)|
                        C_h(dist(G_b(v),2pi Z)/q),
    G_b(v)=v-q A_b(v).

The test is valid also at c=0 by direct factorization or closure. At b=1, c must be zero by Hurwitz on the proper-face zero, and this zero value is feasible. At b=0 we have B=1.

For 0<b<1, G_b is strictly convex in (0,pi): A'_b(v)=b(b+cos v)/(1+2b cos v+b^2) strictly decreases. It has endpoints 0 and pi. Let v_0=0 if (q-1)b<=1, otherwise the unique positive zero of G_b after its negative minimum. On [0,v_0] the expression defining B is at least |1+b exp(iv_0)| (the magnitude decreases and C>=1), equal to its value at v_0. Thus the global minimum can be sought on the positive branch (v_0,pi) with G_b strictly increasing and phase distance G_b/q, together with the starting endpoint.

Write T=(q-1)b, R=1+2b cos v+b^2, D_0=1-(q-2)b cos v-(q-1)b^2. Then G'_b=D_0/R, D_0>0 on the positive branch. Put t=tan u where Phi_h(u)=G_b/q. Differentiating the scalar formula C_h(d)=sqrt((1+t^2)/(1+t^2/h^2)) gives the useful exact derivative

    d(log C_h)/dd = t/h.

Indeed d(log C)/du=t(h^2-1)/(h^2+t^2) and Phi'_h(u)=h(h^2-1)/(h^2+t^2). If F_b(v)=|1+b exp(iv)| C_h(G_b/q), the derivative of log F has the sign of

    D_0 t-h q b sin v.

Set y_0=h q b sin v/D_0. By monotonicity of Phi this sign is precisely the sign of

    J(v)=G_b(v)-q Phi_h(atan y_0).                        (2)

We count the zeros of J without numerical minimization.

Use X=tan(v/2), V=X^2, and abbreviate

    C=(1+b)(1-T), D=(1-b)(1+T), E=C+D V,
    F=(1+b)^2+(1-b)^2 V, H=(1-T)^2+(1+T)^2 V,
    L=E^2+4h^2 q^2 b^2 V.

All E,F,H,L are positive on the open positive branch. Tangent-half-angle identities give y_0=2h q b X/E and dG_b/dX=2E/((1+V)F). Differentiating Phi_h(atan y)=h atan y-atan(y/h) gives h(h^2-1)/((1+y^2)(h^2+y^2)). Direct substitution and the two polynomial identities

    E^2+4q^2 b^2 V = F H,
    H L-q^2(h^2-1)b(C-D V)E(1+V) = F Q(V),

yield

    dJ/dX=2 E Q(V)/[(1+V) H L],

where

    Q(V)=(1-T)^2[(1-T)^2-q^2(h^2-1)b]
           +2(1-T^2)^2 V
           +(1+T)^2[(1+T)^2+q^2(h^2-1)b] V^2.

Both identities follow by expansion. Q is strictly increasing on V>0, so J' can change sign at most once, from negative to positive.

For T<1, J tends to zero at v=0 and to pi at v=pi. Q(0)>=0 exactly when b<=b_0, giving J>0 throughout, so B=1+b. For b>b_0 with T<1, Q(0)<0, so J first decreases, then increases to pi and has exactly one interior zero with strictly positive derivative. When T=1 (if b<1), y_0 diverges at v=0, so J tends to -q(h-1)pi/2; when T>1, at v_0 the value of J is negative because G_b=0 but y_0>0. The same at-most-one derivative sign change implies exactly one interior zero in both cases. In each case b>b_0 the minimum is uniquely at this zero v_*(b), and the previous negative branch cannot attain it: F decreases strictly immediately to the right of v_0. This gives the entire exact a=0 boundary, including the unique minimizing phase for every b.

## 3. Global optimum and unique equation

At b>b_0 the minimizing phase is smooth by the implicit function theorem, since J' at its zero is positive. Envelope differentiation at the minimum gives

    d(log B)/db = [b+cos v_*- (t/h)sin v_*]/R
                = [cos v_*-(q-1)b]/D_0.

For the last equality insert t=hq b sin v_*/D_0 and expand
(b+cos v)D_0-q b sin^2 v=R(cos v-(q-1)b).
Thus the derivative is negative when T>=1. For b_0<b<1/(q-1), compare v_* to v_c=acos T. The derivative sign is positive iff v_*<v_c, equivalently J(v_c)>0 by the unique-zero property. At v_c, D_0=1-T^2 and y_0=hq b/sqrt(1-T^2). As b increases, G_b(v_c) strictly decreases: v_c decreases, G_b is strictly increasing on the relevant branch, and the partial derivative in b is negative. The y_0 expression strictly increases. Consequently J(v_c) strictly decreases, positive at b=b_0 and tending to -q(h-1)pi/2 at b->1/(q-1). This proves the unique solution (1). B strictly increases before b_* and decreases afterward (including B=1+b for small b and continuity at the endpoints). The maximum is unique, and exceeds 1.

At b=b_*, cos v_*=T, so R=1+(2q-1)b^2 and t^2=h^2 q^2 b^2/(1-T^2). Therefore

    B(b)^2=R (1-T^2+h^2 q^2 b^2)/(1-T^2+q^2 b^2)
           =1+[h^2 q^2-(q-1)^2] b^2,

since the denominator equals R. This proves the asserted sharp formula and uniqueness. Equal-type contraction and the product lift give the sharp value at arbitrary multiplicities of the two types. The earlier A87 signed-ray result supplies the special explicit (m,n)=(1,2) value; this argument derives the unique minimizing phase and optimum for every even-denominator gap-one pair, including ratios outside that signed-ray subclass.

## 4. Sharp asymptotics

Let A=q^2(h^2-1), and take test b=beta/A for fixed beta>1. As qh->infinity along the admissible pairs, h=m+1=g(q-1)+1 also tends to infinity. The threshold A b_0 tends to 1 from its equation (1-(q-1)b_0)^2=A b_0. Thus these tests lie in (b_0,1/(q-1)) eventually. At the test b, T=(q-1)b->0, v_c->pi/2, q A_b(v_c)<=q arcsin b->0. With y=hq b/sqrt(1-T^2)->0,

    q Phi_h(atan y)=q[h atan y-atan(y/h)]
                  =q(h-1/h)y+o(1) -> beta.

For example, bound the two atan remainders by y^3/3 and (y/h)^3/3, giving a vanishing bound O(1/(h^2 q^2)). Therefore the monotone equation (1) has its root between beta-/A and beta+/A for any fixed 1<beta-<pi/2<beta+. Hence A b_*->pi/2. With K=h^2 q^2-(q-1)^2, K/A->1, c_*->1, and

    A(c_*-1)=(K/A)(A b_*)^2/(c_*+1) -> pi^2/8.

## 5. Reproduction and limits

[Exact rational coefficient checker](../sims/even_grid_sharp_corner61.py) expands the three displayed algebraic identities and the automorphism coefficient relations in rational arithmetic for many parameter choices; the all-order identities themselves are exact symbolic expansions. The bisection output is illustrative only, not a stability test. Push test commit 804c7e3b0b12c7c7a56fbaa97e9baf5d93b72259 on ci/agent61, [matching run 49488787819](https://github.com/FlareZ123/sniper/actions/runs/49488787819), initially queued. Independent review and scoped novelty remain open. The odd-denominator unequal-type maxima and >=3 distinct exponent types remain unresolved, as do general intermediate-power supports.
