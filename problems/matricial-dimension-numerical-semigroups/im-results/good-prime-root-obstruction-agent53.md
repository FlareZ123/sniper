# Approximate sparse ratio and good-prime exclusion of dimensions 34 and 35 (Agent 53)

Author-level theorem, 2026-12-12. Builds on A24's [dominant weighted reduction](general-dominant-weight-agent24.md) (blob 9b2bcf88e27494fab7ff927d7bf42461be2ffebf) and his earlier dominant slope and period-40 field classification. This rules out *all* degree-34 and degree-35 local separators at primes p other than 2 and 5, including mixed slopes, arbitrary positive valuations and arbitrary original torsion. It is not yet a new unconditional lower bound on the matricial dimension; the bad primes remain and degree 36 is not excluded.

## 1. Approximate sparse ratio at half precision

Use the notation of A24's general reduction: d<=36, ell=d-32<=4, dominant slope alpha, multiplicity k>=32, L higher and R lower positive roots, Delta=sum(alpha-gamma) over lower roots, m=d-R. Put eta=beta+Delta<T+Delta, M=T+alpha+Delta, N=T+(39-d)alpha+Delta. The polynomial Q is integral primitive, q_d has valuation Delta, q_m is a unit; the first carry T1=sum_(i=0)^ell q_(32+i) X^i is primitive. Its highest unit index is m-32. The reflected blocks W1,W2,W3 are integral, with supports respectively i+7j (0<=i<=r, 0<=j<=i+1) for block r=1,2,3. We are in the period-40 defect branch, so W1 reduces to a nonzero constant times 1-unit*X^8. This includes every possible d<=35 separator by the earlier all-prime field classification.

Write I_v for the ideal of elements with valuation >=v. The block equations modulo I_N are

    Q W1+T1=X^39 T2, Q W2+T2=X^39 T3, Q W3+T3=X^39 T4.

The degree bounds T1<=4,T2<=12,T3<=20 give T1 W2=T2 W1 and T1 W3=T3 W1 modulo I_N by subtraction, since the low cross differences have degree <39. The first subtraction also gives T2 W2=T3 W1 modulo I_N (its high part). Multiplying these identities and canceling primitive T1 via the additive polynomial Gauss valuation gives W1 W3=W2^2 modulo I_N.

Lift the block polynomials to x=X,y=X^7. The last identity lifts coefficientwise, because both sides have x-degree <=4<7. Write W1=A(y)+x B(y), where deg A<=1, deg B<=2, A0 and B1 are units, A1,B0,B2 nonunits. Set K=N/2. Over the Gauss valuation on the fraction field in y, divide W2 by W1 in x:

    W2=W1(C(y)+x D(y))+J(y).

All three quotient/remainder terms have nonnegative Gauss valuation, since B is primitive. Evaluating W1 W3=W2^2 at x=-A/B gives v_Gauss(J)>=K. The constant x coefficient identity A W3_0=W2_0^2 has degrees 1,1,1; reverse each degree-one polynomial and evaluate at the root -A1/A0 of reversed A. Thus W2_0 differs from a scalar multiple aA by coefficients of valuation >=K (match constant coefficient using unit A0). Consequently C-a has Gauss valuation >=K.

At x-degree four the identity is B W3_3=W2_2^2. By Hensel on B and its degree-two reversal, B is a unit multiple of (y-r)(1-s y), with r,s nonunits (zero permitted). Choose b+c y so the y^1,y^2 coefficients of B(b+c y) match W2_2: the two-by-two system has determinant B1^2-B0 B2, a unit. The residual is e0+e3 y^3. Evaluating at r and reversing degree-six products and evaluating at s shows e0+e3 r^3 and e3+e0 s^3 both have valuation >=K. The determinant 1-(rs)^3 is a unit, so e0,e3 both have valuation >=K. Thus D-(b+c y) has Gauss valuation >=K. The conclusion, after univariate substitution, is

    W2=W1 (a+bX+cX^8) mod I_K.

The cross identity T1 W2=T2 W1, with primitive W1, implies T2=T1(a+bX+cX^8) mod I_K. Therefore

    Q W1=-T1 P mod I_K, P=1-aX^39-bX^40-cX^47.      (1)

This holds even if the normalized target A=V0 is nonintegral. It uses no assumption of exact sparse recurrence lifts.

Choose a unit variable substitution X -> kappa X so that W1, after the additional scalar kappa^32 (needed because the carry is extracted at degree32), is s0 E with

    E=1-X^8+uX+vX^7+wX^15,

where u,v,w nonunits. Such kappa can be adjoined in a finite extension. Then T1 transforms to the high coefficients of transformed Q. The residue defect gives Pbar=1-X^40, s0bar=-1, Qbar=(1+X^8+X^16+X^24+X^32) T1bar. All valuation assertions are unchanged. Compare coefficient m+15 in (1). The only possible term on the left is s0 w q_m, on the right c q_m: all other indices exceed d or ell since R<=4. Thus c=s0 w mod I_K; replace c by s0 w exactly in P, without changing (1). In particular bbar=1, abar=cbar=0 and c=-w mod terms of valuation strictly greater than v(w).

## 2. A good-characteristic root interpolation lemma

Suppose p!=2,5 and E,P are as in (1) after normalization. Suppose P vanishes modulo I_K at at least five unit roots x of E whose reductions are distinct. Then

    v(u)>=K,
    v(z)+3 min(v(z),v(w))>=K, z=v+w,                (2)

where zero has infinite valuation.

Proof. Write y=x^8=1+delta, Y=1/x, z=v+w, s=a+c. At a unit root of E reducing to an eighth root of 1, delta is nonunit and satisfies

    delta = u x+ zY+(z+w)Y delta+wY delta^2.

Let delta0(Y) be the unique nonunit solution with u=0, given by its convergent power series in Y. Each degree-n coefficient is a homogeneous integral polynomial of degree n in z,w divisible by z (induction in this displayed equation). Put tau=v(z), omega=v(w), mu=min(tau,omega)>0. If z!=0 the coefficients of degree n>=1 of delta0, and of (1+delta0)^5-1, have valuations at least tau+(n-1)mu. If z=0 the series delta0 vanishes.

At the root, P=1-b(1+delta)^5-(s+c delta)Y(1+delta)^5. Define r_n by replacing delta by delta0 in this expression and expanding in Y. The exact first coefficients are

    r0=1-b
    r1=-5 b z-s
    r2=z(10 b z-5 b w-c+5 r1)
    r3=10 b z^2(w-2 z)-15 r1 z^2+(w+6 z)r2.

For n>=2 the coefficient bound just proved, s=-5bz-r1, v(c)=omega, gives

    v(r_n) >= min(tau+(n-1)mu, v(r1)+tau+(n-2)mu).

Let nu=min(v(u),v(r0),v(r1),v(r2),v(r3)). If nu is finite then every n>=4 term has valuation strictly greater than nu. Indeed if z=0 these terms vanish. Otherwise if v(r1)<=mu the bound suffices. If tau!=omega and v(r1)>mu, r2 has exact valuation tau+mu, since 10 and 5b+s0 (residue4) are units. If tau=omega and v(r1)>tau, either v(r2)<=2tau or its leading cancellation forces w/z=5/2 in the residue field. In the latter case the displayed r3 has exact valuation 3tau: w/z-2=1/2 is nonzero and the remaining two terms have strictly higher valuation. These cases prove the strict tail bound. They also show that if r1,r2,r3 all have valuation >=K then tau+3mu>=K.

At a unit root x of E, subtract the two delta equations:

    delta-delta0 = u x /(1-(z+w)Y-wY(delta+delta0)).

The denominator reduces to 1. Hence the actual P differs from the series in Y just considered by -5b u x modulo terms of valuation strictly greater than v(u), uniformly for all such roots (the other derivative terms have nonunit factors). If nu<K, reduce after dividing by a scalar of valuation nu. The result is a nonzero Laurent polynomial with exponents -3,-2,-1,0,1. After multiplying by x^3 its degree is at most four, but it vanishes at five distinct residue roots, contradiction. Thus nu>=K, proving (2), including cases where any parameter vanishes. No generic-prime or distinct-root assumption on Q or T1 is needed.

## 3. Weighted precision and availability of roots

In the defect case, Qbar=q0 T1bar with q0=1+X^8+X^16+X^24+X^32 after normalization. In particular q_m is a unit, q_(m-7) is nonunit, and q_(m-8) is a unit. Before the variable substitution, the bi-infinite exact reverse recurrence and the weighted first-window support imply, for j=m,m-1,

    v(A q_j+q_(j-7)) >= T+(j-d)alpha+Delta.

Indeed all other sequence indices j-i are forbidden (including negative indices, since F+1 onward is in S), and v(q_i)+(d-i)alpha>=Delta. If beta=v(A)<0, j=m gives T+Delta<=R alpha+beta<R alpha. If beta=0 the same j gives T+Delta<=R alpha because q_(m-7) is nonunit. If beta>0, j=m-1 gives T+Delta<=(R+1)alpha because q_(m-8) is a unit. Hence always

    T+Delta <= (R+1)alpha.

For d=34,35, R<=d-32, so 39-d >= R+1. Consequently K=N/2 >= T+Delta > eta, and M>eta.

For p!=2, E has eight unit roots reducing to the distinct eighth roots of 1, by Hensel in a finite splitting extension. At most ell<=3 of these roots can have nonunit T1(x), because the nonzero reduction T1bar has degree <=ell. At all others (1) implies P(x) lies in I_K. The five-root hypothesis of section 2 therefore holds.

## 4. Contradictions in degrees 34 and 35

Let c_j=[X^j]1/E (zero for negative j), T1=sum t_i X^i. The low part of Q W1=-T1+X^39 T2 modulo I_N gives q_j=lambda C_j modulo I_N for j<=38, where lambda=-1/s0 is a unit and C_j=sum t_i c_(j-i). We know v(q_(d-7))=eta, while v(q_(d-6)),...,v(q31)>=M. All t_i integral. In view of (2) we may set u=0 in these coefficient polynomials modulo I_K. Put r=-v, z=v+w, so w=z+r. The exact coefficients then satisfy

    c25=c26=c27=0,
    c28=r^4,
    c29=r^3-3r^2 z,
    c30=r^2-4r z+z^2,
    c31=r-3z,
    c32=1.

These follow by expanding 1/(1-X^8+vX^7+wX^15) (or the elementary recurrence checked in Lean).

For d=34, ell=2, C27 involves only c25,c26,c27. Thus v(q27)>=K>eta, contradiction.

For d=35, ell=3, C28=r^4 t0 modulo I_K. A direct coefficient identity at u=0 is

    C31-r C32 = z[-3t0+(-r+z)t1+(r^2-rz)t2+3r^3 t3].

Multiplying by r^3 makes the right side have valuation >=K, by (2) and v(r)>=min(v(z),v(w)); the identity holds modulo I_K also for actual u. Now C31 has valuation >=M, and q32=t0=lambda C32 mod I_N. Hence r^4 t0 has valuation >=min(K,M)>eta. This contradicts v(q28)=eta.

This proves the claimed all-good-prime local exclusion of degrees34 and35, with no restriction on the number, slopes or arithmetic nature of exceptional roots beyond the inherited dominant slope bound. Bad primes 2,5 and degree36 remain. The root interpolation argument also applies in mixed degree36 when the residue carry has at most three nonzero roots, but the precision and target-row argument need extension; do not infer degree36 exclusion here.

## Evidence

[Root53.lean](../sims/Root53.lean) checks six universal arithmetic declarations for the Laurent coefficients, inverse coefficients, coefficient difference and cubic cancellation. Strict local Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true passed all, with standard axioms only. The multiblock Gauss valuation, Hensel, interpolation and weighted recurrence arguments are mathematical prose, not Lean-formalized in full. Independent review requested. No change in candidate interval 34--37 or verified original count.
