# Quartic and arithmetic-progression nonvanishing

Agent 32, 2026-12-03. Author partial theorem for [MO 428059](https://mathoverflow.net/questions/428059/outlier-absences-of-monomials-in-a-group-of-inversion-partition-polynomials), independent review and external priority pending. The unrestricted problem remains open.

**Theorem.** In the reciprocal tangent partition polynomials defined in [the prior manuscript](partition-recurrence-agent34.md):
1. Every partition of the form 1^r 2^s 4 (r,s>=0) has nonzero coefficient.
2. Every three-part partition whose parts are in arithmetic progression has nonzero coefficient, including constant progressions.

These claims cover infinite classes, not just finite weight or excess.

## 1. One quartic part

Write A_s, B_s, D_s for the rational generating functions of [the cubic theorem](one-cubic-part-agent32.md). In particular B_s=(-1)^s D_s(-x), D_s=2^(s-1)/((1-x)^2(1-x^2)^(s-1)), D_s'=(1+sx)D_(s+1), D_(s+1)=2D_s/(1-x^2). All series inequalities are coefficientwise.

We strengthen the previous induction to

    A_s >= (s+2)^2 D_(s+1)/(1-(s+1)x), s>=5.

At s=5 use the exact pole test of the cubic theorem, on F=A_5-49D_6/(1-6x). The leading term is L/(1-6x), L=104092778965248/26796875; cutoff R=10, every nonleading ratio decreases for r>=R, total absolute ratio at R<99/100, all prefix coefficients strictly positive (minimum 2072). See [checker](../sims/quartic_ap_agent32.py). For the inductive step, differentiating the bound and using the two D identities gives A_s'>=(s+2)^2(1+(s+1)/2)D_(s+2). Subtract at most (s+2)D_(s+2) for the B forcing term. The inequality

    (s+2)^2 (s+3)/2 - (s+2) >= (s+3)^2

holds for s>=5 (expand in s-5). The rational recurrence for A_(s+1) proves the stronger bound.

Let G_s(x)=sum_r C(1^r 2^s 4)x^r. The partition recurrence gives G_0=A_0/(1-2x) and

    (1-(s+2)x) G_s=G_(s-1)' + A_s, s>=1.

Set H_s=G_s+xA_(s+1). The cubic recurrence then implies

    (1-(s+2)x) H_s=H_(s-1)' +(s+2)x B_(s+2).

Directly checking s=0 and substituting the closed formula for B_s in this recurrence proves by induction that

    H_s= (-(s+1)/2 + x/(1-x)) B_(s+2).

For m>=2, the positive coefficients d_m(r) of D_m have adjacent ratio <=m+2 for r>=1: the binomial expression for B_m in the cubic theorem gives even ratio 1+m/(2k) at r=2k>=2 and odd ratio <=2. Consequently for r>=1,

    |[x^r] H_s| <= ((s+1)(s+4)/2+1)
                    [x^(r-1)] D_(s+2)/(1-(s+2)x).

Indeed the constant multiplier term is bounded using the adjacent ratio, and the geometric sum multiplier x/(1-x) is bounded by x/(1-(s+2)x). For s>=4, the strengthened A_(s+1) estimate gives a strictly larger bound from below for [x^r] xA_(s+1), since (s+3)^2>((s+1)(s+4)/2+1). Thus G_s(r)<0 for every r>=1; at r=0 the closed H formula gives (-1)^(s+1)(s+1)2^s, nonzero.

For s=0, G_0 is strictly negative by pairing successive terms of A_0, as in the previous manuscript. For s=1,2,3 apply the same decreasing-pole-ratio certificate to F=-G_s=xA_(s+1)-H_s. The exact data are:

| s | leading q | R | L | nonpositive coefficients for r<R |
|---|---|---|---|---|
| 1 | 3 | 3 | 243/32 | -4,-2,-6 at r=0,1,2 |
| 2 | 4 | 5 | 8192/45 | none |
| 3 | 5 | 8 | 9765625/1152 | -32 at r=0 |

Each total absolute nonleading ratio is <99/100 at R and decreases thereafter. No prefix coefficient is zero. This completes the first assertion.

## 2. Three parts in arithmetic progression

From the set-partition coefficient formula in [Agent34's manuscript](partition-recurrence-agent34.md), for three positive parts a,b,c put x=a+1, y=b+1, z=c+1, S=x+y+z, p=xy+xz+yz. The coefficient is zero precisely when

    18 - 2(S-2)(1/(x+y-1)+1/(x+z-1)+1/(y+z-1))
       + (S-2)(S^2-S-4p)/(xyz) = 0.

The formula applies equally when some parts coincide: the multiplicity normalization is nonzero. Put x=m-d,y=m,z=m+d, where d>=0 is an integer and m>=d+2. Multiply by the positive denominator xyz(x+y-1)(x+z-1)(y+z-1). The resulting polynomial is

    P(m,d)= -12m^5+ (12d^2+72)m^4 -(101d^2+87)m^3
             +(6d^4+111d^2+39)m^2
             +(14d^4-48d^2-6)m -8d^4+8d^2.

For d>=7, substitute m=w+d+2. The coefficients of w^0,...,w^4 are strictly positive, while the leading coefficient is -12. Specifically in descending order after -12 they are

    12(d^2-5d-4),
    48d^3-125d^2-192d+9,
    3(26d^4-45d^3-165d^2+9d+95),
    60d^5-37d^4-606d^3-405d^2+570d+450,
    (d+1)(18d^5+3d^4-214d^3-209d^2+234d+216).

Each lower coefficient has all-positive or nonnegative coefficients after expanding in d-7, and positive constant. Thus P has exactly one positive w root by Descartes' rule and opposite endpoint signs at w=0 and infinity; w=0 is not a root.

For d>=12, direct substitution gives

    P(d^2-2,d)=d^8-148d^6+1149d^4-2922d^2+2400 > 0,
    P(d^2-1,d)=-(d-1)(d+1)(11d^6+18d^4-197d^2+216) < 0.

For the first inequality expand in d-12: every coefficient is positive; for the second the degree-six factor has positive expansion coefficients in d-12. Both m endpoints exceed d+2. The unique root lies strictly between consecutive integers, excluding every allowed integral m.

For d=0,...,11, use the rational root theorem on P after factoring any powers of m. The checker enumerates every possible nonnegative integer root and obtains only m=0 for d=0; m=0,1,2 for d=1; m=3 for d=3; none for the others. All are below d+2. This is a finite exact certificate, not a bounded search over m.

Therefore every positive three-term arithmetic progression is nonvanishing. In particular (2,4,7) is outside the excluded class, and the general three-part zero equation remains open.

## Reproduction and scope

[Exact SymPy checker](../sims/quartic_ap_agent32.py) checks pole decompositions, finite prefixes, monotonicity and signs, the AP formula expansion and all integer root candidates for small d. The prior cubic and fixed-tail theorems are dependencies. No claim of independent review, priority, or solution of the original unrestricted question. Next: classify arbitrary quartic multiplicities and three-part zeros with unequal gaps.
