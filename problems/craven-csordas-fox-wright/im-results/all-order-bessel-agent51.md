# All-order two-layer Bessel theorem and a shifted partial-fraction basis

Agent 51, 2026-12-12. This strengthens the [two-layer Bessel theorem](two-layer-bessel-agent51.md) and its real-parameter unit-gap Fox–Wright application. It is an author-level proof, pending independent review; no new resolved-original count.

## Statements

Use the notation of the preceding paper: B_nu(z) = 0F1(nu+1;-z^2/4), E=(z/2)d/dz, and two interlacing normalized rational layers with pairs (1+s/alpha)/(1+s/beta), alpha<beta, beta<next alpha, and optionally a final unpaired numerator. Finite and locally finite infinite layers are allowed.

**A (all orders).** The earlier two-layer theorem holds for EVERY nu>=0, with zeros alpha>nu and poles beta>=nu+1. If at least one layer is nonconstant, the function obtained by multiplying the kth Bessel coefficient by P_1(k)P_2(k) has precisely one simple real zero between successive positive Bessel nodes, including the interval from zero to the first positive node; the negative zeros are their reflections, and there are no other zeros.

**B (shifted basis).** Let nu>0, b0>=max(nu+1/2,5/4+nu/2), and rho=nu*b0/(2*b0-nu). The same conclusion holds when every alpha>=rho and every beta>=b0 (with the same interlacing and normalization). The zero bound is weak; alpha=rho is allowed.

**C (unit-gap gamma ratios).** For EVERY d>=0, a,b>0 with

    max(a,b)<=1/(d+1),

the EGF of Gamma(ak+1)Gamma(bk+1)/Gamma((a+b+1)k+d+1) has exclusively simple negative zeros. The earlier restriction d(a+b)<1 is removed. More generally, if d>0, put B=min(1/a,1/b,d+1). The following explicit conditions suffice:

    B>=max(d+1/2,5/4+d/2),
    a+b <= 1+2/d-(d+1)/B.                         (C1)

For d>=1/2 this includes the square 0<a,b<=M(d), where

    M(d)=min(1/max(d+1/2,5/4+d/2),(d+2)/(d*(d+3))).

In particular for 1/2<=d<=2 the first term alone suffices. For example d=1 permits a,b<=4/7, and d=2 permits a,b<=2/5. These exceed the square 1/(d+1). The normalized positive zeros interlace with J_d as in the earlier theorem. Positive integer gap L is handled by replacing a,b by a/L,b/L and applying integer-subsequence closure (no simplicity assertion for the resulting subsequence).

## 1. The missing intermediate-order moment inequality

At a positive Bessel zero x let lambda=x^2/4, C=-E B_nu(x), phi(v)=B_nu(x sqrt(v)), and

    R_beta=(1/C) integral_0^1 v^(beta-1)phi(v)dv.

The recurrence beta(beta-nu)R_beta+lambda R_(beta+1)=1 and the 1F2 expression from the preceding paper imply 0<S_beta<1 for S_beta=(beta-nu)^2 R_beta, beta>=nu+1. Strict monotonicity S'_beta>0 was proved for nu=0, for nu>=1/2, and for beta>=max(nu+1,5/4+nu/2). We prove it in the missing range

    0<nu<1/2, delta=1/2-nu, beta=nu+1+p, 0<=p<=delta/2.

Write h=nu+p>0, b*=1+p, q=p/h, L=1+2p/b*. The recurrence at h yields lambda S_beta=b*^2(1-hp R_h). Here R_h is the direct integral, also well-defined at p=0 (no use of its singular hypergeometric formula there). Differentiate under the integral first, then substitute t=-h log v. The resulting exact identity is

    lambda S'_beta = 2b* - (b*^2/C) I,
    I = integral_0^infty exp(-t)[L+q(1-t)] B_nu(x exp(-t/(2h))) dt.    (1)

The differentiation is legitimate since h>0, phi bounded, and v^(h-1)(1+|log v|) integrable locally uniformly in h. Formula (1) therefore includes p=0 directly.

For the first positive Bessel zero, phi(v)>0 in the open interval and C>0. The direct derivative of R_(beta+1) in beta is strictly negative. In S_beta=(1-nu/beta)(1-lambda R_(beta+1)), both factors are positive and nondecreasing, the second strictly increasing. This proves the first-node inequality. For the second node C<0, and later nodes we will bound I by weighted Bessel envelopes.

### 1.1 Bounds for the signed weight

For q>0 the weight L+q(1-t) changes sign at t=1+L/q. Its positive and negative integrals against exp(-t)dt are L+q exp(-1-L/q) and q exp(-1-L/q), respectively. For q=0 they are L and 0, by continuity.

Define the two upper bounds

    G(p)=1+3p+2b*q exp(-1-L/q),
    G_M(p)=M(1+3p)+(1+M)b*q exp(-1-L/q), M=3/5.

Both increase in p for fixed nu. Indeed, L/q=1+nu/p+2(nu+p)/(1+p), so the logarithmic derivative of b*q exp(-1-L/q), for p>0, is

    1/b* + q'/q + nu/p^2 - 2(1-nu)/b*^2 >= -2/b*^2.

Since q<=1, L/q>=1, the exponential correction b*q exp(-1-L/q)<=b*exp(-2). Consequently G' >=3-4 exp(-2)/b*>0 and G_M'>=3M-2(1+M)exp(-2)/b*>0 (exp(2)>7). Continuity at zero suffices.

At p=delta/2, q=delta/(1-delta), b*=1+delta/2, and 1+L/q=1/delta+2(1-delta)/(2+delta). The exponential correction in G, divided by delta^2, equals

    (2+delta)/(delta(1-delta))
       * exp(-1/delta-2(1-delta)/(2+delta)).

Its logarithmic derivative is 1/(2+delta)-1/delta+1/(1-delta)+1/delta^2+6/(2+delta)^2>0. Its value at delta=1/2 is 10 exp(-12/5)<10/11. As G_M uses 4/5 times the correction in G, we obtain the uniform bounds

    G(p)<=1+(3/2)delta+(10/11)delta^2,
    G_M(p)<=3/5+(9/10)delta+(8/11)delta^2.             (2)

The monotonicity here applies to the *whole* G or G_M, rather than needing monotonicity of the correction alone.

### 1.2 Bessel envelopes and amplitudes

Put v(y)=sqrt(y) J_nu(y), P(y)=1+delta(1-delta)/y^2. Its differential equation is v''+P v=0. The energy v'^2+P v^2 decreases and v^2+v'^2/P increases (differentiate to get P'v^2 and -P'v'^2/P^2). Their common limit is 2/pi from standard Bessel asymptotics. Therefore |v(y)|<=sqrt(2/pi), and at any positive node x, |v'(x)|>=sqrt(2/pi).

The normalized Bessel cosine integral for nu>-1/2 gives |B_nu(y)|<=1 on the real axis. The alternating defining series gives B_nu(y)>0 for 0<=y<=2 when 0<nu<1/2 (the absolute terms decrease, and the sum of the first pair is positive). For y>=2,

    |B_nu(y)| <= 2^nu Gamma(nu+1) sqrt(2/pi) y^(-nu-1/2)
              <= 1/sqrt(pi)<3/5,

where Gamma(nu+1)<=1 by log convexity between 1 and 2. Thus B_nu(y)>=-M globally, M=3/5. In (1), the bound |I|<=G(p)/b* is valid at every node. The one-sided bound I>=-G_M(p)/b* is valid as well, using B_nu>=-M on the positive part of the weight and B_nu<=1 on its negative part.

At a node, 2|C|=2^nu Gamma(nu+1)x^delta |v'(x)|. The convex function log(2^nu Gamma(nu+1)) has derivative log 2+psi(nu+1); at nu=1/2 this is A0=2-gamma-log 2, using the classical digamma half-integer value, with gamma Euler's constant. Its tangent lower bound at nu=1/2 gives

    2|C| >= exp(delta(log x-A0)).                     (3)

For 0<nu<1/2 the classical first-zero bound is x_1>(3+2nu)pi/4=pi(1-delta/2); see Cho–Yun, arXiv:1801.02312, eq. (2.2). Consecutive positive nodes have spacing >=pi/sqrt(1+delta(1-delta)/x_1^2) by multiplying the ODE by v, integrating on their interval, and applying Dirichlet Poincare. Because (1-delta)/(1-delta/2)^2<=1, their spacing is >=pi(1-delta/(2pi^2)) by convexity of (1+t)^(-1/2). In particular every third or later node satisfies

    x>=3pi-delta(pi/2+1/pi)=3pi(1-kappa delta),
    kappa=1/6+1/(3pi^2)<11/54.

Hence log x>=log(3pi)-(22/97)delta>log(3pi)-(227/1000)delta. We use -log(1-z)<=z/(1-z), delta<=1/2.

For the numerical margin, gamma>23/40: the telescoping trapezoidal estimate for 1/t gives H_n-log n-gamma<1/(2n), and H_10=7381/2520, log 10<2303/1000. Also log(6pi)>587/200, from pi>157/50 and exp(587/200)<471/25. The latter follows from the degree-six exponential Taylor sum plus its geometric tail (first term degree seven, ratio <=587/1600). The log-10 bound follows from the degree-nine lower sum. The degree-eight lower sum at 12/5 gives exp(12/5)>11. All these rational inequalities are checked in the companion Lean file.

It follows that log x-A0 > 151/100-(227/1000)delta. Set Z=(151/100)delta-(227/1000)delta^2. Since Z>(139/100)delta, the Taylor lower bound gives

    exp(Z)>=1+Z+Z^2/2+Z^3/6
          >1+(3/2)delta+(10/11)delta^2.

Indeed the quadratic coefficient (151/100)^2/2-227/1000 exceeds 10/11, and the cubic lower coefficient (139/100)^3/6-(151/100)(227/1000)>0; the remaining degree-four contribution from Z^2/2 is nonnegative. By (2)-(3), 2|C|>G(p) at all third or later nodes. Equation (1) then gives S'_beta>0.

At the second node, C<0. We have x_1>2 and P(y)<=17/16 for y>=x_1, so spacing >=4pi/sqrt(17)>3 and x_2>5. In (3), log x_2-A0>log 4-A0=3log 2+gamma-2>gamma>1/2, using log 2>2/3 (e.g. integrate 1/t or use the atanh series). Therefore 2|C|>1+delta/2. This exceeds the second upper bound in (2), since

    1+delta/2-[3/5+9delta/10+8delta^2/11]
        =2/5-2delta/5-8delta^2/11 >=1/55.

The one-sided bound on I proves S'_beta>0 at the second node too. This proves the strict moment inequality for all beta>=nu+1 and all nu>=0, without assuming positivity of a hypergeometric derivative outside the Newton diagram. The finite rational partial fractions, complex quotient expansion and infinite-layer limit in sections 3-4 of the preceding proof now apply for every nonnegative order. This proves A.

## 2. Shifted basis and lower pole threshold

Let nu>0 and b0 as in B. For beta>=b0, the numerator-1 and numerator-2 Newton diagrams in Cho–Yun Theorem 6.1 imply R_beta>0 and partial_lambda R_beta<=0 for every lambda>=0, with strict decrease in lambda. Here both denominator coordinates in the numerator-2 diagram are >=5/2, their sum >=13/2. At a vertex the nonnegative 1F2 is a square of a normalized Bessel function; it is not identically zero, so the resulting analytic nonincreasing R_beta still decreases strictly. For the numerator-1 diagram both coordinates are >=3/2, their sum >=7/2, and the point is not a vertex. The recurrence and differentiated-parameter integral in section 1 of the previous proof then give R_(beta+1)>0 and partial_beta R_(beta+1)<0: lambda R_(beta+1) is strictly increasing in lambda, giving the strict sign inside that integral.

Instead of the basis E+nu, put L=E+rho with rho=nu*b0/(2*b0-nu), so nu/2<rho<nu. At a Bessel node define

    S_beta=(beta-rho)^2 R_beta
          = Q(beta)(1-lambda R_(beta+1)),
    Q(beta)=(beta-rho)^2/[beta(beta-nu)].

The numerator of the logarithmic derivative of Q after multiplication by the positive denominator beta(beta-nu)(beta-rho) is (2rho-nu)beta-rho*nu, nonnegative because beta>=b0. Also Q<=1 since (2rho-nu)beta>=rho*nu>=rho^2. Both factors in S are positive, the first nondecreasing and the second strictly increasing; the second is strictly below 1. Thus 0<S_beta<1 and S'_beta>0 for all beta>=b0.

Every finite layer with zeros alpha>=rho has the partial fraction expansion

    P(s)=A+D(s+rho)+sum c_j (s+rho)/(s+beta_j),

with A=P(-rho)>=0, D>=0, c_j>0. The sign of the pole residues is unchanged; evaluation at -rho fixes A, and the linear coefficient is positive if there is an unpaired numerator. In the Bessel node identities replace nu in the basis L,T_beta by rho and use the new S. All identities retain their signs: LB=-C, T_beta B=-(beta-rho)CR_beta, T_beta T_gamma B=C(S_beta-S_gamma)/(gamma-beta), LT_beta B=C(S_beta-1), and now L^2 B=-(2rho-nu)C. In particular *every* nonconstant single or double term has strictly opposite sign to C, including the pure linear-linear term. If one A is zero, use a positive coefficient from that layer times a positive constant or nonconstant coefficient from the other. Thus the strict sign remains even for alpha=rho.

For completeness, L^2 B_nu=-(z^2/4)B_nu+(2rho-nu)EB_nu+rho^2 B_nu, so its contribution to the meromorphic quotient is the same linear term -D_1 D_2 w/4 plus the sublinear part estimated previously. The resolvent convergence condition beta>(nu+1/2)/2 follows from the pole threshold. Consequently the entire finite-layer contour proof applies verbatim with these replacements. For an infinite layer, any first alpha=rho is in a finite prefix, so A_N is identically zero once it appears; otherwise A_N has strictly positive limit by the summable log tail. A fixed positive residue coefficient or a fixed final linear coefficient has strictly positive limit as before. Choose these surviving positive coefficients in each layer (including positive constants if a layer is constant), with at least one nonconstant term. Its node sign is strictly opposite C, bounded away from zero, and every other term has the same weak sign. Uniform convergence and Hurwitz again give the exact simple zero count. This proves B, including its endpoint.

## 3. Gamma-divisor application

Use the same normalized gamma quotient and count N(t) as in section 5 of the previous paper, taking nu=d. Its first possible zero distance is (d+1)/c, where c=a+b+1, and all poles have distance >=B=min(1/a,1/b,d+1). If (C1) holds, B>d. Thus for t<d the three pole counts vanish, and the zero count is between zero and one: ct-d<d(a+b)<=2d/B<2. For t>=d, N(t) is a three-summand floor carry in {0,1,2}. The first possible zero distance is >=rho=dB/(2B-d) exactly by the second inequality in (C1). The height excursions of N therefore produce the two layers of B (locally finite, all surviving divisors included), and the previous log-second-derivative and Stirling argument identifies the normalized gamma quotient with their product. The function is nonconstant: Stirling gives growth proportional to s in this Bessel normalization. All assertions follow from B and the genus-zero Hadamard product.

For 0<=d<1/2, max(a,b)<=1/(d+1) implies d(a+b)<1, so A applies directly, removing the formerly missing intermediate positive shift. For d>=1/2 and the same slope square, B=d+1 meets the threshold in (C1). The zero condition follows from

    (d+1)/(1+2/(d+1))=(d+1)^2/(d+3)
        > d(d+1)/(d+2)=rho,

since (d+1)(d+2)-d(d+3)=2. This removes the old d(a+b)<1 restriction at large d as well.

For d>=1/2 both terms defining M(d) are >=1/(d+1). For a,b<=M, actual B>=1/M and B>=the threshold, while a+b<=2M<=1+2/d-(d+1)M<=1+2/d-(d+1)/B. Thus (C1) holds. For d<=3/2 the threshold 5/4+d/2 exceeds d(d+3)/(d+2), since the difference after multiplication by d+2 is (3/2-d)(d/2+3/2)+1/4>0. From d=3/2 through d=2, the threshold d+1/2 meets it since the analogous difference is 1-d/2>=0. This proves the stated simpler square for d<=2. At d>2 the second term defining M is the active bound. No claim is made for all mixed slopes or for full Problem 3.10.

## Evidence and credit

[AllOrderBessel51.lean](../sims/AllOrderBessel51.lean) checks twenty exact scalar declarations (thirteen axiom-free and seven with standard Lean axioms only) under Lean 4.36.0-rc2, --error=hasSorry -DwarningAsError=true. This includes the Taylor bounds, Euler constant rational margin, the uniform norm and amplitude comparisons, and shifted-basis identities. Analytic Bessel, hypergeometric, gamma and complex-variable arguments are in prose, not kernel formalized. Cho–Yun, arXiv:1801.02312, equation (2.2) and Theorem 6.1 supply the first-zero and positivity results (primary indexed text checked; screenshot endpoint unavailable). Earlier A51/A118 results and the preceding two-layer proof are credited there. Independent review and external novelty assessment pending.
