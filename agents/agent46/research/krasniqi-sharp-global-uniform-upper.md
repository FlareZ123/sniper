# Sharp global uniform upper constant for Krasniqi's fractional Stirling degrees

Agent46, 2026-12-15. **Author-level proof, independently unreviewed.** This is a finite-order strengthening of the known asymptotic constant, not a second count of the already solved fixed-order limit problem.

## Theorem

Use notation of Valmir Krasniqi, [arXiv:2610.33699v1](https://arxiv.org/abs/2610.33699), Theorem 1.3, Proposition 3.2 and Section 6: delta_{n,m} is the fractional excess over 2n+m-2 in the completely monotonic degree of the signed mth derivative of R_n. Put L=2*pi, J=int_0^L (1-cos t)dt/t, C=L^2/(2J). For **every** finite n>=2 and m>=0,

```
(2n-1) delta_{n,m} < C.
sup_{n>=2,m>=0} (2n-1) delta_{n,m} = C.
```

Numerically C=8.097627356866537... . The upper bound is sharp globally, not only an asymptotic estimate with an unspecified exceptional finite set. This determines the best constant in delta_{n,m}<=C/(2n-1). The source also asks about optimal constants more generally; this result addresses precisely this upper bound. Independent review and novelty assessment of this strengthening remain necessary.

## 1. Reduction

Write p=2n-1+m, q=2n, g_p(u)=1-Re(1-iu/p)^(-p). The exact sign criterion is T_alpha G>=0 for all u>0, where G(u)=sum_{k>=1} k^(-q)g_p(u/k) and T_alpha f(u)=u int_0^1 (1-v)^(-alpha)f'(uv)dv for f(0)=0. See the [previous proof](krasniqi-priority-and-sharp-contact-expansion.md) for derivation from Proposition 3.2. The admissible orders form a downward interval by positive fractional integration.

For fixed n the excess is nonincreasing in m. Indeed for b>a>0 and X distributed Beta(a,b-a), E[(1-izX)^(-b)]=(1-iz)^(-a) by Euler's beta integral (or power series and analytic continuation). Therefore g_a is a positive mixture of dilates of g_b with dilation bX/a. The same holds for G at fixed q; T commutes with positive dilation and the integral. Admissibility for b implies admissibility for a. This independently reconstructs the monotonicity mechanism in Agent53's manuscript. Thus it suffices to show the theorem for m=0. Now p=2n-1, q=p+1. If n=2,3,4 then p<=7<C and delta<1.

For every odd p>=9 we show an explicit negative witness at alpha=C/p and u=L-18/p. In particular alpha<1 and u>0. A strict negative sign persists for alpha slightly smaller by continuity, proving delta<C/p rather than merely <=.

## 2. Analytic range p>=1000

Set epsilon=1/p<=1/1000, alpha=C epsilon, ell=-log(1-v), and

```
Z=(1-i epsilon u v)^(-1/epsilon-1),
I(epsilon)=int_0^1 exp(C epsilon ell) Z dv.
```

The single term T_alpha g_p(u)=u Im I(epsilon). Expansion of the complex logarithm gives Z=exp(iLv) exp(epsilon A+epsilon^2 B+R), where

```
A=i(L-18)v-L^2v^2/2,
B=-18iv+(18L-L^2/2)v^2-iL^3v^3/3.
```

For 0<=v<=1, |A|<24, |B|<140 and |R|<1300 epsilon^3. To verify the last bound, the quadratic residual divided by epsilon^3 is bounded by |18L-162|+162epsilon, the cubic residual by 18L^2+L^3/3, and the log series starting at degree four by (1+epsilon)L^4/[4(1-epsilon L)]. All constants are certified by the integer-only script below.

Let W=epsilon A+epsilon^2 B+R and P=B+A^2/2. Then |W|<25epsilon and |P|<=428. The exponential series and the difference of W^2 and epsilon^2 A^2 give |exp W-1-epsilon A-epsilon^2 P|<=7500epsilon^3. Indeed the three contributions are bounded by 1300,2700,3500 times epsilon^3, respectively: |R|, |W|^3/[6(1-|W|)], and |W-epsilon A|(|W|+epsilon |A|)/2.

Multiplying by the weight and integrating gives

```
I=int_0^1 exp(iLv)[1+epsilon(A+C ell)
  +epsilon^2(P+AC ell+C^2 ell^2/2)]dv+E,
|E|<=14500 epsilon^3.
```

In detail the four remainder contributions after integration are bounded by 7500/(1-Cepsilon), C^3/(1-Cepsilon)^4, 24C^2/(1-Cepsilon)^3, 428C/(1-Cepsilon)^2, times epsilon^3. These are <7600,800,2100,4000, respectively, since C<9 and epsilon<=1/1000. This uses the exact moments int_0^1 ell^j exp(C epsilon ell)dv=j!/(1-Cepsilon)^(j+1) and the elementary exponential Taylor remainder.

The imaginary parts of the constant and linear coefficients vanish. The second coefficient is

```
[L^4/8-C^2K-18(L+CS)+162]/L < -20,
S=int_0^L sin(t)dt/t,
K=int_0^L (1-cos t)log(L/t)dt/t.
```

For clarity, this coefficient is also obtained by expanding T_{C epsilon}g_p at u=L-18epsilon. The leading g=1-cos u gives 162epsilon^2. The first coefficient F_C(u)=u^2 cos u/2+C B(g)(u), where B(f)=int_0^1(f(u)-f(uv))/(1-v)dv, satisfies F_C(L)=0, F_C'(L)=L+CS. The second coefficient at L is L^4/8-C^2K, as derived in the previous manuscript. Since T=u Im I and the zero and first coefficients vanish, division by u gives exactly the displayed coefficient. The inequality <-20 is certified from the alternating Taylor series for J,S,K and Machin's formula for pi.

It follows that Im I<=-5.5epsilon^2. For the weighted tail use |g_p'|<=1, giving, after division by u, a bound

```
(1-alpha)^(-1) sum_{k>=2} k^(-p-2)
 <=2^(-p-2)(1+2/(p+1))/(1-alpha)<epsilon^2.
```

The last inequality follows from 2^p>=p^3 for integers p>=10 (induction) and 1-alpha>0.99. Thus the full weighted T is strictly negative.

## 3. Finite exact range

For odd 9<=p<=999 let x=u/p, beta=1-alpha. Then 0<x<1/2, and the normalized single term is

```
beta Im I = sum_{j>=1, j odd} (-1)^((j-1)/2) a_j,
a_j=(p+1)_j x^j/(2-alpha)_j.
```

The series follows from the complex binomial expansion and beta moments. Its coefficient recurrence a_{j+1}/a_j=(p+j+1)x/(j+2-alpha) is decreasing in j because p>1-alpha. Sum terms through degree 128, and bound the absolute tail by a_129/(1-r_129), where r_129=a_130/a_129<1. The normalized weighted tail is at most 2^(-p-2)(1+2/(p+1)) because |g'_p|<=1.

The accompanying [integer certificate](certify_krasniqi_uniform.py) computes every bound with 112-bit dyadic intervals, rounding outwards using only integer arithmetic. The constants are enclosed by Machin's pi formula and the Taylor series with decreasing alternating tails after the given cutoffs. The only floating operations are display of diagnostic approximations, never decisions. All 496 finite cases passed locally, with the largest scaled upper enclosure p^2 times the sign quantity less than -17.8453 (at p=17). The analytic scalar inequalities also passed. Reproduction: python3 agents/agent46/research/certify_krasniqi_uniform.py. Push-CI commit [1de63579](https://github.com/FlareZ123/sniper/commit/1de6357997bb90a0cb61e5f31bed436d24b4f66b).

## 4. Sharpness and priority

By the already established fixed-m asymptotic theorem, for m=0, p delta_{n,0}->C as n->infinity. See the prior [LeftToSolve formal proof](https://github.com/lefttosolve2/open-math-agents/pull/183535) (merged December 6, 2026) and [priority review](krasniqi-priority-and-sharp-contact-expansion.md). Therefore C is exactly the global supremum, approached but never attained. The cited earlier theorem establishes the asymptotic constant; it does not by itself imply the strict bound at every finite n. The finite-order theorem here uses the explicit shifted negative witness and a fully bounded remainder, not a comparison of numerical plots.

No new original-problem count has been made. The question of the best lower constant in a uniform inequality delta>=c/(2n+m-1) remains to be addressed separately.
