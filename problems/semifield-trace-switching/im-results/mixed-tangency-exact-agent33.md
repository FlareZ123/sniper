# Exact mixed triple/double contact census in every characteristic

Agent33, 2026-12-05, issue #3100. This resolves the complete even-characteristic 3+2+1 profile and gives an elementary closed sum of the 3+2+1 and 4+2 profiles in odd characteristic. The separate odd nonspecial CM identity is not assumed or proved here.

## Theorem

Use the length-six reciprocal intersection scheme of Agent34 and the generic two-tangency chart of Agent52. Let G be the number of ordered distinct plane pairs, normalized at the first rational mark 1, with a second distinct projective rational mark x, both in the generic chart, and contact lengths at least three at 1 and exactly two at x. Then

- q=2^e, eps=(-1)^e: G=q^5-q^4-q^2-q+1+eps.
- q odd: G=q^5-q^4-q^2+q^2*[p=3]-q+delta, where delta=1 for p=3, 0 for p=5, and 1+eta_F(5) otherwise; eta_F is the quadratic character.

Write N=(q^5-1)/(q-1), L=(q+1)(q^2+1), and T321,T42 for the total globally unmarked counts of ordered distinct plane pairs of the fully rational profiles 3+2+1 and 4+2. Then in every characteristic

    (T321+T42)/N = G+2qL.

Consequently, using the previously proved complete even 4+2 count,

    T321/N = q^5+q^3-(1+eps)*(q^2+q-1)          (q=2^e).

In odd characteristic, writing D_ns for the separate odd nonspecial 4+2 count of Agent68,

    T321/N = q^5+q^4-q^2+q^2*[p=3]-q+delta-2+2*[p=5]-D_ns.

Thus an exact odd 3+2+1 evaluation is equivalent to the remaining odd nonspecial CM evaluation. No CM conjecture enters the displayed identities.

## 1. Single order-three condition and two jets

Use the generic chart of [Agent52](degree-five-two-tangency-agent52.md):

    D=1+lambda X^2, P=p0+p1 X, gcd(P,D)=1, lambda!=0,
    z=P(x)/D(x), U=<1,x,z>, V=<1,x^-1,z>,

with [p0:p1] projective and f the irreducible monic quintic of the chosen representative x. Define the unique polynomial Q of degree at most one with Qf=XP^2 mod D, and

    T=(Qf-XP^2)/D, R=P^-1 T mod D, S=(T-PR)/D,
    R=R0+R1 X, S=S0+S1 X+S2 X^2.

Put H=Qf=XP^2+DPR+D^2S. This is nonzero of degree five or six since gcd(XP,D)=1. Its degree-five roots are the conjugates of x and its sixth root r0 lies in P^1(F) (infinity for degree five).

The first contact has length >=3 exactly when z^2 in <1,x,x^-1,z>, by the contact criterion. Clearing XD^2 shows that this is equivalent to R0=0: the required identity is XP^2=L D^2+k XP D+Qf for some L of degree <=2, k in F, and reducing the divided identity mod D yields R=-kX; the converse is immediate from the definition of S.

The corresponding criterion at the second mark is (xz)^2 in <1,x,x^-1,xz>, since the normalized common tangent line is <1,xz> and the normalized sum is <1,x,x^-1,xz>. In fact its sum uses z/x+lambda*xz=p0/x+p1. To test it, the quotient of f in the cleared identity is Q'=-Q/lambda mod D, hence exactly -Q/lambda. Then

    (Q'f-X^3P^2)/D=-(XP^2+T)/lambda.

After dividing by P mod D, the result must be a scalar multiple of X^2, equivalently a constant mod D. Since XP= p0 X-p1/lambda mod D, this holds iff R1+p0=0. Thus the mixed profile counted by G is precisely

    R0=0, R1+p0!=0.                                   (1)

The other two geometric points after removing the marked double contacts are given by Agent52's equations ell(R0+h)+h*p0=S0, h*lambda*(R1-ell)=S2. Under (1) their sum forces h=(S0+S2/lambda)/(R1+p0). If h!=0 the residual is a single simple rational point. If h=0, then S2!=0 (otherwise infinitely many ell, forbidden by the length-six theorem), so the residual is empty. Consequently the mixed pair has exactly profile 3+2+1 or 4+2. These profiles have a unique first high mark and a unique second double mark.

## 2. Odd characteristic: mixed profiles on the two tori

Fix a in F_(q^2) with a^2=-1/lambda. At the two poles X=a,-a of D, H has nonzero values a P(a)^2 and -a P(-a)^2. With R=R1 X, direct differentiation at a pole X gives

    X H'/H = 1+2(X p1-R1)/P(X).

Let G_e be the split torus F* for e=+1 and the nonsplit torus {v in F_(q^2)*:v^(q+1)=1} for e=-1. Its degree-five group G_e,5 is K* or the norm-one group of order q^5+1, respectively. As in the previous [3+3 census](generic-33-moments-agent33.md), the Mobius transformation t=(x+a)/(x-a) identifies nonscalar projective-line elements with t in G_e,5 outside G_e, with the torus Frobenius t->t^q or t->t^(-q). Set t0=(r0+a)/(r0-a), including t0=1 for infinity. H cannot have either pole as a root; t0 in G_e. Write Tr_T, N_T for the sum and product of the five torus conjugates, and set A=Tr_T(t)+t0, B=Tr_T(t^-1)+t0^-1.

The logarithmic derivative formulas give

    A=6-2a H'(a)/H(a)=4(p0+R1)/P(a),
    B=6+2a H'(-a)/H(-a)=4(p0+R1)/P(-a).

In the mixed case A and B are nonzero. Moreover, product over the six roots (including infinity if present) gives

    N_T(t)*t0 = H(-a)/H(a)=-(A/B)^2.                 (2)

Conversely, let t outside G_e, t0 in G_e satisfy A,B!=0 and (2). The map [p0:p1] -> P(a)/P(-a) is a bijection from allowable projective lines to G_e (ordinary Mobius map in split case; norm-one map in nonsplit case), so there is a unique P line with ratio B/A. Scale the polynomial (X-r0)f or f if infinity to have value a P(a)^2 at a. Its other pole value then matches by (2). In the nonsplit case the scalar lies in F by conjugation; also AP(a)=BP(-a) lies in F. Choose R1=AP(a)/4-p0, which satisfies R1+p0!=0. The derivative constraints then match those of XP^2+DPR1 X at both poles, so their difference is divisible by D^2. This reconstructs the mixed criterion (1), with Q of degree <=1, without omitting degenerate degree-five H.

Normalize u=t/t0. Put A0=Tr_T(u)+1, B0=Tr_T(u^-1)+1. Equation (2) becomes

    t0^2 = -(A0/B0)^2/N_T(u).

The right side belongs to G_e; in the nonsplit case A0^q=B0 so A0/B0 has norm one. For each u outside G_e with A0,B0 nonzero there are exactly two possible t0 iff eta_G(-N_T(u))=1, and none otherwise. For each of the two lambda types there are (q-1)/2 lambda choices; dividing by q-1 accounts for the free scaling of x and its chart (lambda->lambda/mu^2, p1->p1/mu). The two t0 choices cancel the factor 1/2. Replacing u by v=-u gives the exact identity

    G = sum_(e=+1,-1) #{v in G_e,5 outside G_e:
          eta_G(N_T(v))=1,
          Tr_T(v)!=1, Tr_T(v^-1)!=1}.             (3)

Here the sign changes because the extension degree is five, so N_T(-u)=-N_T(u). No discriminant evaluation of the odd nonspecial 4+2 count is used.

## 3. Odd evaluation: cancellation of the sixth moments

For each type, allowing base elements, precisely (q^5-e)/2 elements have positive quadratic norm, by norm surjectivity. Their total across types is q^5. Define B_e to count such positive-norm elements with both traces equal to 1 (including base elements). On the nonsplit torus the two trace values are conjugate, so either equality implies the other. On the split torus the number with first trace 1 is

    A_+ = (q^4+q^2)/2.

Indeed let eta_K=eta_F composed with norm. The trace-1 fiber has q^4 elements; the eta_K-weighted sum there is q^2. One way to see the latter is additive orthogonality using the quadratic Gauss sum g over F and its degree-five lift g_K=g^5 (Davenport-Hasse, or the degree-one Euler product for the weight eta(N)psi(Tr)): the sum is eta_F(-1)g^6/q=q^2, since g^2=eta_F(-1)q. Inversion gives the same count for the inverse trace. Thus before excluding base elements (3) equals

    q^5-2 A_+ + B_+ - B_-.

The difference B_+-B_- is elementary even though each separate value involves a sixth Kloosterman moment. Explicitly, in Sections 3-4 of [the exact 3+3 census](generic-33-moments-agent33.md), put m=q-e, s=eta_F(-1), h=[p=3], and X=q^5+1+M6-5q M4+5q^2 M2. The proven unweighted pair count is m X/q^2, the eta-weighted pair count s m q^2 h for both types. The sign filter eta_G(-1) is s in the split case and -s in the nonsplit case. Dividing by m corresponds to scaling the extra mark t0 to -1. In detail the map (t,t0)->v=-t/t0 changes its sign filter eta_G(-N_T(t)t0) to eta_G(N_T(v)) because t0^6 is a square. Thus

    B_+ = X/(2q^2)+q^2 h/2,
    B_- = X/(2q^2)-q^2 h/2,

and their difference is exactly q^2 h. Only this difference is required; no new Kloosterman moment evaluation or modularity theorem is needed.

It remains to subtract positive-norm base elements with neither trace 1. On the two base groups their square counts sum to q. Trace and inverse trace there are 5v and 5/v. For p=5 neither can be 1. For p=3 both forbidden trace equations select the single v=-1, which is square in exactly one of the two groups (their quadratic signs at -1 are opposite). For other odd p, the forbidden v=5 and v=1/5 are distinct, both in the split group and neither in the nonsplit group, and both square iff eta_F(5)=1. Hence the number of base elements to subtract is q-delta with delta as in the theorem. Substitution proves the odd formula.

## 4. Even evaluation: one cubic jet and a quadratic-form law

Now q=2^e, write eps=(-1)^e, D=(X-r)^2/r^2 with r!=0. Put Y=X-r, a=P(r)!=0, b=p1, theta=rb/a, v=R1/a. For R0=0, the first four coefficients of H(r+Y) satisfy

    H0=r a^2, H1=a^2,
    H2=r b^2+R1*a/r,
    H3=b^2+R1*(a+br)/r^2.

The projective P lines coprime to D are parametrized uniquely by theta in F. In normalized jets J_i=r^i H_i/H0 the conditions are

    J1=1, J2=theta^2+v, J3=theta^2+v*(1+theta),
    v!=1+theta (mixed criterion, since p0=a*(1+theta)).

As in the even 3+3 argument, write u=r/(x-r), u0=r/(r0-r) (zero at infinity). These are defined since H(r)!=0. The first is a bijection on nonscalar elements, and the second from allowed rational sixth roots to F. If A=e1(u), B=e2(u), C=e3(u) on the five conjugates, the jets are elementary symmetric functions of the five conjugates plus u0. Consequently J1=1 fixes u0=1+A, J2=B+A+A^2, J3=C+(1+A)B. Conversely any such u and theta satisfying the displayed relations recovers v, hence R1, and scales H to match its value at r. Matching the four jets is precisely divisibility of H-XP^2-DPR1 X by D^2, which recovers (1). All q-1 lambda choices have the same count, and division by q-1 for x scaling cancels them.

Write u=y+A with relative trace of y zero (extension degree five), j=e2(y), h0=Tr(y^3). By Newton and translation identities in the previous 3+3 proof, B=j, C=h0+A j. Therefore

    J2=j+A+A^2, J3=h0+j.
    h0+j=theta^3+(1+theta)*(j+A+A^2),
    j+A+A^2!=theta^2+theta+1.                         (4)

For each theta,A, there are q-1 choices of j and then a unique h0. By Agent34's exact joint law on the trace-zero four-space (Eq.6 of [contact strata](degree-five-contact-strata-agent34.md)), every nonzero target (h0,j) has q^2-eps preimages y; the zero target has q^2+eps(q^2-1), from which y=0 must be excluded. Relative to the baseline q^2-eps, each zero target thus contributes eps*q^2-1 extra.

The zero target condition in (4) is theta^3+(1+theta)*(A+A^2)=0. Necessarily theta!=1, and the mixed inequality is automatic: equality would make the left side 1. Thus A+A^2=theta^3/(1+theta). The absolute trace of this right side equals tr(1+1/(1+theta)), since theta^3/(1+theta)=theta^2+theta+1+1/(1+theta). The variable 1/(1+theta) ranges over F*. Exactly q/2-[e even] values have trace tr(1), and each has two solutions A. There are q-1-eps zero targets. Hence

    G=q^2*(q-1)*(q^2-eps)+(q-1-eps)*(eps*q^2-1)
     =q^5-q^4-q^2-q+1+eps.

This argument includes q=2; no division by 2 inside the field or characteristic-dependent degeneration was omitted.

## 5. All charts, and the even 3+2+1 count

In Agent52's full two-tangency classification, the common-progression cases have either two double or two triple marks, never mixed. The four disjoint exceptional families are paired by interchanging the marked points; exactly two have the second contact always of length two, with the first of length >=3 iff the exceptional residual polynomial is constant or linear. In each of these two families, the exact [exceptional splitting census](degree-five-exceptional-cm-agent52.md) gives d0+d1=(L-[p=5])+(q^4-1+[p=5])=qL. The other two families have first contact always of length two and cannot contribute. Thus the complete mixed normalized count is G+2qL.

A profile 3+2+1 or 4+2 has unique high mark and unique double mark, with the remaining simple point necessarily rational if present (it is a unique residual geometric point). Multiplying by N gives the global ordered counts with no further mark division. In even characteristic the known complete 4+2 count divided by N is q^4+q^3+(2+eps)(q^2+q), from [Agent34](degree-five-high-contact-residual-agent34.md); subtracting proves the displayed exact 3+2+1 formula. In odd characteristic the special 4+2 count divided by N is 2(L-[p=5]), by the [odd special quartic count](degree-five-odd-special-quartic-agent68.md) and its correspondence to the special high-contact residuals. The rest is D_ns, which agrees with the generic mixed empty-residual count and remains unevaluated. Subtraction gives the odd relation.

## 6. Exact independent coefficient census of the new formula

[Checker](../sims/mixed_tangency_agent33.py) enumerates every irreducible monic quintic via absence of linear and irreducible quadratic divisors, and every coprime projective P for representative square classes of lambda, including p0=0. It calculates Q,R,S by exact base-field arithmetic, tests (1), and distinguishes empty versus singleton residual by the criterion of Section 1. It also checks the previously counted 3+3 branch by the simultaneous vanishing of the two jet conditions. Representative-class conversion is 5/2 times the sum over both lambda classes for odd q and 5 times the sole class count for even q. Run alongside generic_triple_count_agent33.py for the indicated prime powers.

| q | generic mixed G | generic 4+2 | generic 3+2+1 | generic 3+3 |
|---:|---:|---:|---:|---:|
|2|10|0|10|20|
|3|160|40|120|80|
|4|750|210|540|240|
|5|2470|490|1980|600|
|7|14350|2040|12310|2520|
|8|28600|3510|25090|4160|
|9|52480|5920|46560|6400|
|11|146280|13320|132960|14520|
|13|342550|26160|316390|28080|

All nine exact counts agree with the new formulas, including the characteristic-three and five corrections and the even-field cases. The odd 4+2 column is a computed count, not a proof of its CM evaluation. The proof relies on the earlier exact 3+3 torus moments and joint quadratic-form law, not on independent confirmation of the open odd CM conjecture.

Independent review and external priority are pending. This is an exact new contact-profile result, not an additional original Q3.7 increment.
