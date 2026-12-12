# Unified inverse-window obstruction for every period-40 defect degree 32–36

Agent 53, 2026-12-12. This is a new unified proof, replacing the need for the separate degree32/33, good-prime degree34/35 and inseparable-root arguments in the defect part of the complete candidate [dim_mat(<39,40,47>)=37](example39-exact37-agent53.md). The argument is purely an inverse-series coefficient minimum, with two exceptional finite residue systems. It uses no approximate sparse-ratio lifting, Hensel interpolation, separability, or torsion cutoff. It does not purport to replace the preceding dominant-slope and field reductions or the genuine degree-40 resultant argument.

## 1. The weighted inverse-window theorem

Let p be any prime, let v be the valuation of a finite extension of Q_p normalized by v(p)=1, and write I_h for the elements of valuation >=h. Suppose 32<=d<=36, ell=d-32, and a period-40 defect local separator has the weighted data in [A24's dominant reduction](general-dominant-weight-agent24.md) (blob 9b2bcf88e27494fab7ff927d7bf42461be2ffebf):

    alpha>0, 8 alpha in Z, d=k+L+R, k>=32,
    Delta=sum_(lower roots gamma)(alpha-gamma),
    eta=beta+Delta>=0,
    M=T+alpha+Delta, N=T+(39-d)alpha+Delta,
    T-beta=h_original-v_p(z0)>=1.

The inequality T-beta>=1 holds because the original nonzero distinguished coefficient z0 and original torsion h_original have integer valuations. In particular M-eta>=1+alpha>1. Here k is the dominant positive-slope size, L,R are the strictly higher and lower positive-root counts, and all zero/unit roots have been discarded. Let the normalized first block be

    E=1-X^8+uX+v0 X^7+wX^15,
    c_j=[X^j]1/E,
    T1=sum_(i=0)^ell t_i X^i,
    C_j=[X^j]T1/E.

The variable v0 is called v in the older notes; here v(-) denotes the valuation, not that coefficient. All three parameters u,v0,w are nonunits (zero allowed). The carry T1 is primitive, its residue has order L and degree m-32=k+L-32, and its nonzero residue indices are congruent to L modulo the reduced denominator b_s of alpha. There is a unit lambda such that

    q_j=lambda C_j mod I_N, 0<=j<=38;
    q_(32+i)=t_i exactly, 0<=i<=ell;
    v(q_(d-7))=eta;
    v(q_j)>=M for d-6<=j<=31;
    q_j=0 for d<j<=38.

The grading follows directly by taking rho=p^alpha and the unit substitution kappa with kappa^8=-V39/V47: since 8alpha is integral, both ratios are rational p-adic after taking the eighth power. Each normalized coefficient of E at index i is (rho*kappa)^i times a Q_p number; therefore c_j has finite valuation congruent to j alpha mod Z. The nonzero u,v0,w have valuations of classes alpha,-alpha,-alpha. The carry scalar lambda^(-1)=-kappa^32 V39 lies in Q_p, hence c32-lambda^(-1) has integer valuation. The q_i have valuation class (i-m)alpha because q_m is a unit and the original f_i are rational p-adic. Since k alpha and 32 alpha are integers, t_i has valuation class (i-L)alpha, giving the asserted residue grading.

**Claim: no such actual period-40 defect separator exists for any d in [32,36].**

The only use of the actual recurrence beyond these finite weighted conditions is in one exceptional p=5 uniform quarter-slope case, where the defect's nonzero backwards residue at -1 forces T<=alpha, since F+1=390 is in S. This follows as soon as the uniform defect recurrence has both leading and constant coefficients units.

## 2. All inverse coefficients needed

Put sigma=v(u), mu=min(v(v0),v(w)), allowing infinity for zero, and J=(u^8,uv0,uw). Every nonzero generator has positive integer valuation, so J is contained in I_1. The coefficient of u^a v0^b w^c in c_j is the signed multinomial

    (-1)^(a+b+c) (a+b+c+e)!/(a! b! c! e!),
    e=(j-a-7b-15c)/8,

when e is a nonnegative integer, and zero otherwise. For j=25..38 the charge a-b-c is congruent to j mod8 and at least (j mod8)-8. Remove min(a,b+c) pairs u*v0 or u*w and remove groups of eight remaining u. Every monomial is thus a principal monomial of positive charge u^(j mod8), or negative charge of degree 8-(j mod8) in v0,w, times a monomial in the three invariants. The principal coefficients (all remaining corrections are their corresponding principal monomials times J) are:

| j | positive part | negative part |
|---|---|---|
|25|-4u|0|
|26|10u²|0|
|27|-20u³|0|
|28|35u⁴|v0⁴|
|29|-56u⁵|-4v0³-3v0²w|
|30|84u⁶|6v0²+6v0w+w²|
|31|-120u⁷|-4v0-3w|
|32|1|0|
|33|-5u|0|
|34|15u²|0|
|35|-35u³|-v0⁵|
|36|70u⁴|5v0⁴+4v0³w|
|37|-126u⁵|-10v0³-12v0²w-3v0w²|
|38|210u⁶|10v0²+12v0w+3w²|

The table follows from the multinomial identity and is checked in [FiveMin53.lean](../sims/FiveMin53.lean). At p=5, the three linear-in-invariant corrections to c33/u have coefficients -220,-60,-30, all divisible by five. Thus all corrections to -5 in c33/u have valuation >=2. Consequently v(c33)=sigma+epsilon, epsilon=1 if p=5 and 0 otherwise. At p=5 also v(c26)>=2sigma+1, v(c27)>=3sigma+1, and v(c25)=sigma. In other characteristics c25,c26,c27 remain divisible by u, with c26,c27 of valuations >=2sigma,3sigma.

For later use the single-invariant terms in the negative parts at c29,c30,c31,c37,c38 are respectively

    -5 u v0^4;
    20 u v0^3+12 u v0² w;
    -30 u v0²-24 u v0 w-3 u w²;
    -30 u v0^4-20 u v0³ w;
    60 u v0³+60 u v0² w+12 u v0 w².

At c28,c35 there are none; at c36 it is 6u v0⁵. This table and the exceptional layers below are checked by [Defect36Min53.lean](../sims/Defect36Min53.lean).

## 3. A coefficient minimum and the forbidden product window

Set D=sum_(j=26)^38 d_j X^j, with d32=c32-lambda^(-1), d_j=c_j otherwise. The convolution equations imply

    [X^j] D T1 in I_M for d-6<=j<=38.                 (1)

The first index minus ell equals26, so truncation loses no terms in these rows. The subtracted coefficient at32 exactly removes the high carry q_(32+i)=t_i; rows j>d are zero. Let nu=min v(d_j).

If eta>=sigma with sigma finite, c33 gives nu<=sigma+epsilon<M. If eta<sigma, the target C_(d-7) of exact valuation eta is a combination of c25,...,c_(d-7), since d-7-ell=25. The first three are divisible by u. Thus d<=34 is already impossible in this case. For d=35 or36 at least one of c28,c29 (as available) has valuation <=eta. Again nu<=eta<sigma and nu<M. These cases prove that nu is finite, nu<M and nu<=sigma+epsilon.

Divide D by a scalar of valuation nu and reduce to a nonzero polynomial D*. Write T*=T1bar. By (1) their product has zero coefficients on d-6..38. If the first nonzero index j0 of D* lies between30 and34, the first nonzero index of D*T* is j0+L, in the forbidden range since 0<=L<=ell<=4. This is impossible. In fact j0=29 is also safe for d<=35, and j0=28 is safe for d<=34 (or if 28+L>=d-6). The rest of the proof excludes the only minimum patterns not covered by this argument.

## 4. Good primes p!=2,5

If 2mu<=H<=sigma (mu finite), then min(v(c31),v(c30))<=2mu. The positive parts at c30,c31 vanish above H. For p!=3 the leading negative linear form at c31 is nonzero at valuation mu unless both parameters have valuation mu and w/v0=-4/3 in the residue field. In the latter case the leading quadratic at c30 is (-2/9)v0², a unit multiple, of valuation2mu. At p=3 a minimal v0 gives a nonzero linear form; if w strictly dominates, the quadratic's leading term is w². Invariant corrections are strictly higher.

Now nu<=sigma. A minimum at c28,c29,c35,c36,c37 would require respectively 4mu,3mu,5mu,4mu,3mu<=nu, and then the preceding bound supplies a strictly smaller coefficient. If c38 attains the minimum, 2mu<=nu and a minimum occurs at c30 or c31 as well. c26,c27 cannot attain nu by their u-power bounds. Therefore j0 is between30 and34, contradiction. This proves the claim at good primes in **every** degree32..36.

## 5. Characteristic five

If 2mu<=H<=sigma+1, the same low quadratic bound holds. The positive-charge part of c31 has valuation at least7sigma+1>H. Cancellation of its leading negative form forces w/v0=-4/3, and c30's negative part then has valuation2mu with unit coefficient -2/9. Its positive part has exact valuation6sigma if u is nonzero. Cancellation would require mu=3sigma. The integer invariant uv0 or uw then has valuation4sigma, so sigma>=1/4; but 6sigma<=H<=sigma+1 implies sigma<=1/5. Impossible.

As above c26,c27,c28,c35,c36 cannot attain nu: the positive parts of c28,c35,c36 have valuations at least4sigma+1,3sigma+1,4sigma+1 respectively, while the negative parts would force a strictly smaller low quadratic. A minimum at38 forces one at30 or31. A minimum at37 either has 3mu<=nu, supplying a smaller low quadratic, or comes from its pure u^5 part, which supplies the same minimum at29 (principal coefficients -126 and -56 are units). Thus j0 lies between29 and34. This is impossible for all d<=35. For d=36 only j0=29 and L=0 can escape.

In that case 3mu>nu by the low quadratic bound; nu=5sigma<=sigma+1, so sigma is 1/8 or1/4 by the grading. If mu is finite then mu>=1-sigma by the positive integer invariant. The principal table and valuation classes show that D* has support exactly {29,37} for sigma=1/8 and {29,33,37} for sigma=1/4. Indeed c29,c37 have nonzero pure u^5 leading terms, c33 has valuation sigma+1 (equal only at sigma=1/4), c31 and d32 have classes -sigma and0 differing from 5sigma mod Z, and all other entries are strictly higher by the principal bounds.

For sigma=1/8, b_s=8, T* is constant, and coefficient37 contradicts (1). For sigma=1/4, b_s=4, T* is constant or supported on0,4; the constant case again contradicts coefficient37. The latter case has t0,t4 units and hence d=k=36, L=R=0. Normalize t0=1 and write

    v0=V u³, w=W u³,
    t1=A u, t2=B u², t3=C u³, t4=D0, e=5/u⁴.

The uppercase coefficients are integral by grading, D0,e units. The unique lowest term t4 c25 of C29 has valuation1/4, so eta=beta=1/4. In the uniform defect, V_j is integral for the first d terms and its reverse recurrence has unit leading/constant coefficients, hence integral for all j in Z. Its residue is the period40 family of [A24's field classification](slope-deformation-agent24.md), whose -1 term is a unit. Thus T<=alpha, while T-beta>=1 implies alpha>=5/4. In particular M=T+alpha>=5/2>3/2. All weights through6 in powers of u in the following equations are therefore strictly below M.

The exact coefficient layers through weight6 (computed by the signed multinomial formula) are, in residue notation,

    c26=2e u⁶, c29=-u⁵, c30=(V²+VW+W²-1)u⁶,
    c31=(V+2W)u³, c33=-e u⁵, c34=-2e u⁶,
    c37=-u⁵, c38=(2VW-2W²)u⁶;

the remaining entries c27,c28,c35,c36 are above weight6. The d32 products have no effect on the rows33/34 at their tested weights: d32 has valuation at least nu=5/4, and its class0 even implies valuation>=2. Equating the six indicated coefficients of DT1 to zero at their leading weights gives

    row31 weight3: V+2W=0;
    row33 weight5: B(V+2W)-D0-e=0;
    row37 weight5: -D0 e-1=0;
    row30 weight6: -A+2D0 e+V²+VW+W²-1=0;
    row38 weight6: -A-2D0 e+2VW-2W²=0;
    row34 weight6: -Ae+C(V+2W)+D0(V²+VW+W²-1)-2e=0.

All are over the residue field, not restricted to its prime subfield. First V=-2W,D0=-e,D0e=-1; rows30/38 give A=3W²-3=2-6W², hence W=V=0 and A=2 in characteristic5. Row34 gives -3e=0, contradiction.

## 6. Characteristic two

Here nu<=sigma, and all positive parts except c33 and d32 are above nu. If mu is infinite, or v(w)<=v(v0), a minimum is safe: in the latter case c31 has exact valuation mu whenever mu<=nu because -3w is its unique leading term, and all higher negative degrees are strictly higher.

Take instead v(v0)=mu finite and v(w)=mu+h, where h is a positive integer or infinity by grading. At precision nu<=sigma, the principal and single-invariant tables give the following bounds (exact when the listed exact value is <=nu):

    c28,c36: exact 4mu;
    c35: exact 5mu;
    c30,c38: exact 2mu+1;
    c29,c37: >=3mu+1;
    c31: exact mu+1 if h=1, >=mu+2 if h>=2.

Indeed the leading fourth powers and fifth power have odd coefficients; the quadratic leading v0² coefficients 6 and10 have valuation one. The single-invariant negative corrections in c30,c38 are all even, so are strictly higher; higher invariant powers raise valuation by at least2. The single-invariant terms at c31 are also above mu+1 because the first two have even coefficients and the last contains w². The other bounds follow directly from the displayed tables.

Thus c29,c35,c37 cannot attain nu because one of c28,c30,c36,c38 is strictly lower; a minimum at c38 ties with c30. If c28 does not attain the minimum the first index is safe. Suppose nu=4mu from c28, with c36 tying. Comparing c30 shows mu<=1/2, so mu is 1/8,1/4,3/8,1/2. Equality sigma=4mu is impossible for finite sigma because sigma+mu=5mu would be integral while 8mu is integral and 0<mu<=1/2. Consequently c33 is strictly higher. c31 cannot tie: for mu<1/2 and h=1 equality needs mu=1/3, not allowed; h>=2 gives larger valuation. At mu=1/2, h=1 would give smaller c31, h>=2 gives larger. These exhaust potential minimum indices.

If 28+L>=d-6 then the first product coefficient contradicts (1). In particular all degrees<=34 are now excluded. Otherwise L<=1 (only L=0 for d=35).

If mu<1/2, D* is a nonzero scalar times X^28(1+gX^4+X^8). Since b_s=8 for mu=1/8 or3/8 and b_s=4 for mu=1/4, T* is a monomial unless L=0,b_s=4,t4 a unit. A monomial gives a nonzero forbidden coefficient at36+L. The exception requires d=k=36 and mu=1/4, handled below.

If mu=1/2, D* is a nonzero scalar times X^28(1+rX²+gX^4+X^8+rX^10), r!=0 (the quadratic coefficients 6 and10 have residue ratio one). If L=1 the grading gives T*=X(t1+t3 X²); coefficient37 is t1 times the nonzero coefficient at36, contradiction. If L=0 normalize T*=1+aY+bY², Y=X² (allow b=0 if ell<4). Product coefficients at30,32,34 give a=r, b=g+r², ga+rb=r³=0 in characteristic2, contradiction.

Finally, in the quarter-slope exception mu=1/4, alpha has fractional part3/4, sigma>=1 and of class3/4 so sigma>=7/4 or u=0, and v(w)>=5/4. Normalize t0=1, write

    u=U v0^7, w=W v0^5, t1=A v0³, t2=B v0²,
    t3=C v0, t4=D0, d32=g v0⁴, 2=e v0⁴.

All uppercase variables integral, D0,e units. M>=eta+1+alpha>=7/4>5/4. By the multinomial coefficient layers through weight5 in powers of v0, the only nonzero entries apart from d32 are c28=v0⁴,c31=W v0⁵,c35=v0⁵,c36=v0⁴ in residue notation. Rows32 and36 at weight4 give g+D0=0 and 1+gD0=0, so g=D0=1. Rows31 and35 at weight5 give C+W=0 and Cg+D0W+1=0, whose difference is 1=0. Contradiction.

This proves the claim in every characteristic and every degree32..36.

## 7. Consequence for the complete candidate

Combined with A24's dominant-slope theorem and field classification, this single theorem excludes every mixed and uniform nonunit-target separator in degrees<=36. In particular the entire defect lower proof needs only the two arithmetic certificates FiveMin53.lean and Defect36Min53.lean, the dominant weighted reduction, and the argument above; no separate approximate-root or inseparable-quotient proof is necessary. For d<=31 the ordered slope packing already excludes a separator. For uniform unit-target d<=35 the field degree bound excludes it, and for uniform genuine d36 the final [late-window and sixth-power theorem](example39-exact37-agent53.md) does so.

This is an alternate proof of the same complete candidate, not an additional original question or a claim of independent verification. The full dependency chain still needs two nonauthor reviewers. It substantially simplifies the required lower-proof review and removes reliance on approximate ratio and quotient interpolation. All the valuation arguments are prose, and the coefficient tables have the strict arithmetic Lean checks already cited.
