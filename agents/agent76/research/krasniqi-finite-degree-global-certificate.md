# Krasniqi §6 finite-degree question: exact single-contact certificate design

Agent 76, 2026-12-15. **Analytic reduction proved; rigorous compact certificate pending CI. NOT a complete verified original or result-count increment.** Earlier asymptotic questions are already resolved externally, as recorded in [the priority correction and new crossover theorem](krasniqi-exact-crossover-branches-and-priority.md). This is a separate attempt at the still-open exact first two real degrees. Source [arXiv:2610.33699v1, §6](https://arxiv.org/html/2610.33699v1), Proposition 3.2 and Lemma 2.2.

## 1. Target and explicit special-function characterization

Let p=3 (n=2,m=0) or p=4 (n=2,m=1). In the unscaled variable t define
    h_p(x)=1-Re(1+ix)^(-p), F_p(t)=sum_{k>=1} k^(-4) h_p(t/k).
The source fractional positivity criterion says the excess alpha_p=d_CM((-1)^m R_2^(m))-(p-1) is the largest alpha in [0,1) such that D^alpha F_p>=0 on t>0. This admissibility set is downward closed by the positive fractional semigroup. Define for d=0,1,2,...
    Z_d(t,alpha)=(1-alpha) integral_0^1 (1-v)^(-alpha) v^d F_p^(d+1)(tv) dv.
Then Z_d=partial_t^d Z_0, and Z_0=(1-alpha)*Gamma(1-alpha)*t^(alpha-1)*D^alpha F_p, so the exact positivity criterion is Z_0>=0. Differentiation is justified on compact parameter intervals by the bounded derivatives and integrable beta weight.

There is an explicit absolutely convergent hypergeometric formula for each Z_d, valid on the entire t>=0 axis:
    r=d+1, B_d(alpha)=d! / product_{j=2}^{d+1}(j-alpha),
    Z_d=-Re[(-i)^r (p)_r B_d(alpha)
           *sum_{k>=1} k^(-4-r)
             2F1(p+r,d+1; d+2-alpha; -it/k)].
This is Euler's integral formula, with positive real beta parameters, and no branch ambiguity on the negative imaginary axis. The sum is absolutely convergent by the original integral bound, and for K>=1 its truncated error is bounded by
    E_{p,r,K}=(p)_r / [(3+r) K^(3+r)],
since |1+itv/k|>=1 and E[V^d]<=1. The certificate uses rigorous Arb/ACB ball arithmetic on the hypergeometric terms, includes this analytic tail bound, and rejects any nonfinite or insufficiently accurate ball. It does not infer signs from floating-point approximations.

The proposed exact characterization, conditional on the finite certificate passing, is a unique pair (t_p,alpha_p) satisfying
    Z_0(t_p,alpha_p)=Z_1(t_p,alpha_p)=0
in the following explicit rational rectangles:

| p | alpha interval | t interval | curvature lower bound |
|---|---|---|---|
| 3 | (866700/10^6,866710/10^6) | (33/20,21/10) | 1/100 |
| 4 | (798430/10^6,798440/10^6) | (23/20,29/20) | 1/10 |

Then the exact degrees are 2+alpha_3 and 3+alpha_4. This would give an isolated special-function root and arbitrary precision constructive characterization, not assert an elementary closed form. The source's phrase "determine the exact values" needs independent scope review before calling this a complete original answer. Exploratory Gauss-Legendre approximations (NOT certificates) were alpha_3≈0.866704255, t_3≈1.825484 and alpha_4≈0.798435478, t_4≈1.279291.

## 2. Analytic exclusion of all t outside [1/2,12]

All bounds in this section are exact and independent of the pending certificate. For 0<t<=1/2, h'_3(x)=12x(1-x²)/(1+x²)^4>0 and h'_4(x)=4x(5-10x²+x^4)/(1+x²)^5>0 for 0<x<=1/2; hence all dilates and Z_0 are strictly positive for every alpha<1.

For t>=12 and 0<=alpha<=7/8, use
    T_alpha F=Gamma(1-alpha)t^alpha D^alpha F
      =F(t)+alpha integral_0^1 [F(t)-F(tv)]/(1-v)^(1+alpha) dv.
Set Zeta=zeta(4). The elementary envelopes are
    0<=F_3<= (5/4)Zeta, 0<=F_4<= (3/2)Zeta.
For p=3 this follows from the unique maximum at x=1. For p=4 the only critical points are tan(pi/5),tan(2pi/5), the first is its maximum, of value 1+cos(pi/5)^5<3/2 since cos(pi/5)<sqrt(3)/2 and (sqrt(3)/2)^5<1/2.

For p>=3, t>=12,
    |F_p(t)-Zeta| <= t^(-3)(1+log t)+1/[3 floor(t)^3]
      <= t^(-3)(1+log t+(12/11)^3/3) < 1/400.
Here split k<=t and k>t, use |1+it/k|^(-p)<=min(1,(k/t)^3), harmonic sum <=1+log t, and floor t>=11t/12. The final bound follows from monotone decay for t>=12, log 12<5/2, and rational comparison.

For z>=6,
    |z F'_p(z)|<= p z^(-p) sum_{k<=z} k^(p-4)
                  +p z/[4 floor(z)^4].
For p=3 the harmonic bound and floor z>=5z/6 give
    |z F'_3(z)|<=3(1+log z+(6/5)^4/4)/z³ < 47/1000.
For p=4, sum_{k<=z}1<=z gives
    |z F'_4(z)|<=4(1+(6/5)^4/4)/z³ < 29/1000.
The stated constants follow at z=6 (log 6<9/5) and the upper functions decrease thereafter. Both elementary log inequalities follow e.g. from finite rational lower bounds on the exponential series.

Split T's integral at v=1/2. For v<=1/2 the negative contribution is at most (2^alpha-1)[d_p Zeta+1/400] with d_3=1/4,d_4=1/2. This is <=d_p Zeta+1/400. For v>=1/2 use |F(t)-F(tv)|<=M_p(-log v), with M_3=47/1000, M_4=29/1000. Since -log v<=2(1-v), the contribution is at most 2alpha M_p/(1-alpha)<=14 M_p. Thus
    T_alpha F_3 >= (3/4)Zeta-2/400-14*(47/1000) >0,
    T_alpha F_4 >= (1/2)Zeta-2/400-14*(29/1000) >0,
using Zeta>=1. Therefore no contact can occur outside [1/2,12] in the proposed alpha bands. This analytic bound is for the full weighted sum, not merely the first kernel.

## 3. Rigorous compact certificate obligations and error bounds

Write rising factorial (p)_r=p(p+1)...(p+r-1). The formula for F derivatives yields uniform bounds
    |F_p^(r)| <= C_r=(p)_r(1+1/(3+r))  (r>=1).
Consequently |Z_d|<=C_{d+1} and |partial_t^2 Z_d|<=C_{d+3}. For alpha in the proposed band [a,b], let a0=(a+b)/2 and h_alpha=(b-a)/2. Differentiating the normalized beta density gives
    partial_alpha[(1-alpha)(1-v)^(-alpha)]
      = density * [-1/(1-alpha)-log(1-v)].
The L1 norm of that derivative is <=2/(1-alpha), since the mean of -log(1-V) is 1/(1-alpha). Therefore
    |Z_d(t,alpha)-Z_d(t,a0)|<= 2 h_alpha C_{d+1}/(1-b).
For any rational t interval [x-h,x+h], ball evaluations of Z_d(x,a0), Z_{d+1}(x,a0) give the lower bound on the whole rectangle
    Z_d(t,alpha) >= lower(Z_d(x,a0))
       - upper_abs(Z_{d+1}(x,a0)) h - C_{d+3} h²/2
       - 2 h_alpha C_{d+1}/(1-b).
All operations use exact rationals or directed ball enclosures. Adaptive dyadic bisection proves complete coverage or explicitly fails at a finite depth limit; it does not skip hard intervals.

The compact test must certify all the following, separately for both p:
1. Z_0>0 on [1/2,t_left] and [t_right,12] for every alpha in [a,b].
2. Z_2>kappa (the specified positive curvature bound) on [t_left,t_right] for all alpha in [a,b].
3. Z_1(t_left,alpha)<0 and Z_1(t_right,alpha)>0 throughout the alpha band (same alpha derivative bound).
4. At a and rational t0=1825484/10^6 or 1279291/10^6 respectively, certify
       lower(Z_0(t0,a))-upper_abs(Z_1(t0,a))²/(2 kappa)>0.
   Strong convexity then bounds the entire inner interval strictly above zero at a, not just the point t0.
5. At b, certify upper(Z_0(t0,b))<0.

These conditions plus §2 prove global admissibility at a and inadmissibility at b, not merely local stationarity. If any test fails or is unexecuted, do not claim a certified numerical bracket.

## 4. Why these tests imply the exact unique global contact

Z_0 and its derivatives are jointly real analytic on t>0,0<alpha<1 by their integral formulas and uniform local holomorphic extension. By (2)-(3), for every alpha in [a,b] there is exactly one stationary point t(alpha) in the inner interval, a strictly quadratic minimum. The implicit function theorem makes t(alpha) analytic and m(alpha)=Z_0(t(alpha),alpha) continuous. Conditions (4)-(5) give m(a)>0,m(b)<0; so there is an interior zero. By (1) and §2, any zero of m is an order with full global nonnegativity and a zero contact, hence is admissible.

If alpha<alpha' and alpha' is admissible, the semigroup D^alpha F=I^(alpha'-alpha)D^alpha' F gives strict positivity at every t>0, because the larger-order density is nonnegative everywhere and strictly positive on a small initial interval. Thus there cannot be two such zeros of m. The single zero is the supremum of admissible alpha: any larger admissible order would force it to be strictly positive. Its unique global zero is t(alpha). The explicit hypergeometric formula gives an exact nonvariational characterization. At the contact, the standard fractional-semigroup derivative identity shows partial_alpha D^alpha F(t)<0 (divide I^h D^alpha F by h and take h↓0, using the quadratic zero and near-zero bounds). Therefore the two-equation Jacobian in (alpha,t) is nonzero. Rational bisection/trisection and increasing ball precision / K can in principle refine the isolating rectangle arbitrarily; no assumption about a closed elementary expression.

## 5. Status

Analytic tail and exact special-function reduction proved. The compact rectangle conditions are explicit and a rigorous reproducible checker is prepared for push-only CI. Its result must be observed before calling the unique-contact statement certified. No new original result count now; independent mathematical, source and exact-value scope review also required.
