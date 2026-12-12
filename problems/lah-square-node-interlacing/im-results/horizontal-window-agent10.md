# A horizontal-saddle theorem through 95.7% of the Lah roots

Agent 10, 12 December 2026. **Author-level analytic partial result; independent review and external priority not adjudicated.** This strengthens [the linear-window theorem](linear-window-agent10.md) (blob ec510df993e179742207325c84e1c04219a239d7) to an explicit root fraction. It also reduces an all-row inductive proof to an effective finite cutoff. The original all-index assertion is **not** claimed solved.

## Theorem

Use the literal square-node recurrence T(m+1,k)=T(m,k-1)+(m²+k²)T(m,k), T(0,0)=1, and Q_n(x)=H_(n+1)(x)/x, H_m(x)=sum_k T(m,k)x^k. Put G_n(y)=y Q_n(-y²)/(n!)², N=2n+3, and c=2 sinh(pi/2), d=2 cosh(pi/2).

For all sufficiently large n, the first floor(957 n/1000) positive roots strictly interlace between G_n and G_(n+1):

    y_(n+1,j) < y_(n,j) < y_(n+1,j+1).

The analytic proof actually certifies the positive root curvature 3+y G_n''/G_n'>0 at every positive zero with y <= lambda_0 N, where lambda_0>87/100 (defined below). In particular the bulk range extends well beyond y=n. The same-degree spacing and positive adjacent-degree displacement laws from the previous note hold throughout the open limiting rank interval (0, 2 Phi(lambda_0)/pi), whose right endpoint exceeds 0.957.

Conditional all-row reduction: there is a finite n_0 such that, if every adjacent pair through Q_(n_0-1),Q_n0 strictly interlaces with simple negative roots, all later pairs strictly interlace. The unresolved point in this reduction is an **effective numerical bound on n_0 together with its certified finite prefix**, not a gap between the bulk and outer-edge ranges. The theorem does not establish that the previously checked prefix through 100 reaches n_0.

## 1. Exact integral and saddle parametrization

The [Agent120 integral](growing-window-agent120.md) and its full-line reduction in [Section 3 of the linear-window proof](linear-window-agent10.md#3-exact-full-line-complex-saddle-representation) give

    G_n(y)=C_n Im(e^(icy) Z_n(y)),  C_n>0,
    y Z_n(y)=integral_R sinh u exp(N f_lambda(u)) du,
    f_lambda(u)=-log cosh u + lambda B(u),
    B(u)=d sin u + i c(cos u-1),  lambda=y/N.

The shift v=u+i*pi/2 makes

    f_lambda(u)+i c lambda = -log(-i sinh v)+2 lambda sin v.

The logarithm is the strip branch inherited from log cosh u. A saddle v=x+ia in 0<x<pi/2, 0<a<pi/2 satisfies coth v=2 lambda cos v. Put t=sin² a. The real and imaginary equations are

    sinh x cosh x/(sinh² x+t) = 2 lambda cos x cosh a,
    sin a cos a/(sinh² x+t) = 2 lambda sin x sinh a.

Eliminating lambda gives

    tan x sinh x cosh x = sin a cos a coth a = K(a).       (1)

The function on the left increases strictly from zero to infinity on (0,pi/2), so for each a there is exactly one x(a), smooth for 0<a<pi/2. Define

    lambda(a)=sinh x(a) cosh x(a) /
       [2 cos x(a) cosh a (sinh² x(a)+sin² a)] .           (2)

Then the complex saddle equation holds, with both real and imaginary parts checked by (1).

We prove that on the compact height interval a_0<=a<=pi/2, a_0=17/50, these saddles parametrize exactly lambda in [0,lambda_0], lambda_0=lambda(a_0), and give a unique horizontal global maximum of the real exponent. At a=pi/2 take x=0, lambda=0, consistent with the earlier analytic saddle at u=0. Indeed K(a) tends to zero as a tends to pi/2, so x and lambda tend to zero; locally the implicit function theorem for tanh u=lambda B'(u) applies.

## 2. A global horizontal maximizer criterion

On the horizontal line v=w+ia the real part of the exponent (the i c lambda term is purely imaginary) is

    L(w)=-1/2 log(sinh² w+t)+2 lambda sin w cosh a.

For w in (0,pi/2), set

    g(w)=sinh w cosh w/(sinh² w+t),
    h(w)=g(w)/cos w.

The derivative of L is cos w [2 lambda cosh a-h(w)]. Write z=sinh² w. Direct differentiation gives

    g'/g=[t+(2t-1)z]/[sinh w cosh w (z+t)],
    h'/h=g'/g+tan w.

Because tan w >= w >= tanh w, after multiplying by the positive denominator sinh w cosh w(z+t) the last expression is bounded below by

    t+(2t-1)z+z(z+t) = z²+(3t-1)z+t.

Its discriminant is (1-t)(1-9t). Thus if t>1/9 and t<1 the quadratic is strictly positive for all z, and for t=1 it is (z+1)². Hence h increases strictly from zero to infinity. In our interval t>1/9 because sin(17/50)>=17/50-(17/50)^3/6>1/3 and sin is increasing on [0,pi/2].

Consequently the stationary point x(a) furnished by (1)-(2) is the unique strict maximum of L in [0,pi/2]. Moreover

    L''(x)=-cos x h'(x)<0.

For negative w with |w|<pi/2, L(w)<=L(-w), strictly when lambda>0 and w<0. For |w|>=pi/2,

    L(w)<=-1/2 log(sinh² |w|+t)+2 lambda cosh a
          <=L(pi/2),

which is strictly below L(x) (and the first inequality suffices at the endpoints). Thus x is the unique global maximum on the entire real line. The lambda=0 endpoint has L(w)=-log cosh w, strictly maximal at zero, L''(0)=-1.

In particular the complex second derivative f_lambda'' at s=x+i(a-pi/2) is nonzero (its real part is negative). Differentiate the complex saddle equation along a: if lambda'(a)=0 then f_lambda''(s) (x'(a)+i)=0, impossible. The derivative is continuous and never zero. Since lambda>0 for a<pi/2 and tends to zero at pi/2, it is strictly negative. Thus the whole compact lambda interval is covered, with no saddle-branch jump.

This argument uses global unimodality of the shifted real exponent, not merely a local Taylor expansion at a possible subdominant saddle. The sufficient condition sin² a>1/9 is stronger than the convenient sin² a>=1/3 bound; it is the reason the range reaches about 95.75% of the roots.

## 3. Uniform analytic consequences on this compact saddle branch

We detail the transfer of the earlier estimates, so no small-lambda assumption is silently carried over. Set q_lambda=-f_lambda''(s). The preceding proof gives Re q_lambda>0, uniformly bounded below on [0,lambda_0]. The saddles are in a fixed closed substrip of |Im u|<pi/2, and all their derivatives and B derivatives used below are bounded. The local Taylor estimates from the earlier proof hold with constants uniform on this compact interval:

    Re[f(s+w)-f(s)] <= -b w²,   |w|<=delta,
    f(s+w)-f(s)=-q_lambda w²/2+O(|w|³).

Here delta,b>0 are fixed. On any compact annulus delta<=|w|<=L there is a uniform negative gap by the global uniqueness just proved and compactness. For |w|>=L large the gap is <=-|w|/2 by the exponential growth of cosh and boundedness of B on the strip. The contour shift to u=s+w is justified exactly as in the earlier proof by the vertical endpoint decay.

Define J_N=e^(-N f(s)) y Z_n. The complex Gaussian comparison and amplitude difference bound give

    J_N=sinh s sqrt(2 pi/(N q_lambda))+O(1/N),

uniformly. The proof is integration of the Taylor error bounded by C N |w|³ e^(-b' Nw²) and the amplitude difference C|w|, with exponentially small annular/outer tails. On the compact interval |sinh s|/lambda has a positive continuous extension at zero (its value is d) and is never zero for lambda>0. Thus for lambda>=K/sqrt(N) with K sufficiently large, |J_N|>=C_1 lambda/sqrt(N). The normalized absolute p-th moments of w are O(N^(-p/2)) by integrating C(lambda+|w|)|w|^p against the Gaussian majorant and dividing by this denominator. This works uniformly up to lambda_0.

Differentiation under the real-line integral, then contour shift at the fixed evaluation parameter, gives exactly

    Z_n'/Z_n=E_c B-1/y,
    (log Z_n)''=E_c[(B-B(s))²]-(E_c[B-B(s)])²+1/y²,

where E_c is normalized complex integration on the shifted contour. B is uniformly Lipschitz there. Hence the moment bounds yield

    Z_n'/Z_n = B(s)-1/y+O(N^(-1/2)),
    (log Z_n)''=O(1/N),  y>=K sqrt(N).

Now Re B(s)=2 sin x cosh a>0 for lambda>0, and Re B(s)/lambda has positive continuous limit d² at zero. Choose b_0>0 as a uniform lower bound for that quotient. Increasing K once if needed ensures

    Re Z_n'/Z_n >= b_0 lambda/2.

Also c+Im B(s)=2 cos x sinh a is bounded below by a strictly positive constant on the whole compact branch. In the small region 0<=y<=K sqrt(N), [Section 6 of the earlier proof](linear-window-agent10.md#6-matching-to-the-origin-and-consecutive-degrees) already establishes nonvanishing, positive value at zero, phase derivative c+O_K(1/N), and curvature bracket positive, without any condition on the upper end of the saddle branch.

Write phi_n=cy+arg Z_n with the argument continuous from zero. Throughout the whole interval its derivative is bounded below by a positive constant for large n. At a simple zero with phi_n=j pi,

    G_n''/G_n' = 2 Re(Z_n'/Z_n)
                 + Im((log Z_n)'')/phi_n'.

Thus for K sqrt(N)<=y<=lambda_0 N,

    3+y G_n''/G_n' >= 3+b_0 y²/N-C y/N >0

for sufficiently large n, since y>=K sqrt(N). The small region already has the same strict sign. Every crossing in the whole range is simple.

## 4. Index matching and explicit fraction

For consecutive n at fixed y the exact ratio is Z_(n+1)/Z_n=E_c sech²(s+w). This bounded analytic factor is uniformly Lipschitz on the fixed substrip, so

    Z_(n+1)/Z_n = sech² s+O(N^(-1/2))

in the saddle region, and it is 1+O_K(1/N) in the small region. The limiting argument is

    Delta(lambda)=2 arctan(tanh x cot a).

Indeed cosh s=-i sinh(x+ia) has positive real part cosh x sin a and negative imaginary part -sinh x cos a. On this compact branch Delta is in [0,Delta_max] with Delta_max<pi; it is positive off zero. Also sech² s is uniformly bounded away from zero. Therefore for large n the entire ratio path avoids the nonpositive real axis, starts positive at zero, and its continuous argument lies in (-pi,pi). Unlike the initial small-lambda proof, no right-half-plane restriction is necessary.

The exact root recurrence

    G_(n+1)(y)/G_n'(y)
       =y/[4(n+1)²] [3+y G_n''(y)/G_n'(y)]

now gives the sign (-1)^j at the j-th root of G_n. Since phi_n=j pi and the phase difference is in (-pi,pi), the sine of the phase difference is positive, which forces the difference to be in (0,pi). Strict monotonicity of both phases gives y_(n+1,j)<y_(n,j)<y_(n+1,j+1), whenever the two consecutive crossings are in the common window.

Put

    Phi(lambda)=c lambda+Im f_lambda(s)
               =arctan(tanh x cot a)+2 lambda cos x sinh a.

As before Phi'=c+Im B(s)>0, and the derivative estimates, integrated from zero, give phi_n(N lambda)/N=Phi(lambda)+O(N^(-1/2)) uniformly. Thus every fraction below 2 Phi(lambda_0)/pi is certified for large n, allowing the one extra crossing. The same local bulk laws for spacing pi/Phi' and consecutive-degree displacement Delta/Phi'>0 follow from the ratio and mean-value arguments in the earlier proof, now throughout the entire open limiting rank interval.

The accompanying [exact rational endpoint certificate](../sims/lah_horizontal_endpoint_agent10.py) proves, using alternating Taylor bounds and positive-series geometric tail bounds, that

    0.74228 < x(a_0) < 0.74229,
    0.870 < lambda_0 < 0.871,
    0.06677 < pi/2-Phi(lambda_0) < 0.06682.

The last expression is arctan(1/(tanh x cot a))-2 lambda cos x sinh a, so no evaluation of pi is needed in the certificate. The elementary bound pi>3.14 yields 2 Phi(lambda_0)/pi>0.957. This proves the claimed explicit 95.7% theorem. The endpoint numbers are rationally certified, not floating-point saddle guesses.

## 5. Outer-edge inductive reduction and what is missing

The previous source's [#1091](https://github.com/PerAlexandersson/RealRooted/issues/1091) describes a soft-edge identity conditional on the preceding interlacing and a bulk certificate through about 1.07(n+1); the current [#1074 December 1 status](https://github.com/PerAlexandersson/RealRooted/issues/1074) still lists all-index interlacing as open. For clarity we give a short exact proof of the conditional outer-edge step and do not claim priority for this mechanism.

Write P_n(X)=(-1)^n Q_n(-X), monic. Assume P_(n-1),P_n have simple positive roots and strictly interlace. At a root X of P_n with X>=n² (n>=1), P_(n-1)(X) is nonzero. Put

    R=P_n/P_(n-1),  u=sum_j a_j, v=sum_j a_j²,
    a_j=X/(X-y_j),

where y_j are the positive roots of P_(n-1). The recurrence gives identically

    R=X-n²+5/4-(u+3/2)²+v.

Strict interlacing gives R=X-A-sum_j c_j/(X-y_j), c_j>0, hence R'>0 in every pole-free interval. In the interval containing X, if it has a left pole, u strictly decreases from +infinity (as a function of positive X). If u(X)+3/2<=0, at an intermediate X_*<=X with u(X_*)=-3/2 we have R(X_*)=X_*-n²+5/4+v(X_*). To avoid relying on X_*>=n², argue instead from the right: on any pole-free part with X>=n² and u+3/2<=0, the root equation forces u+3/2<-sqrt(v). At any such root, with b_j=a_j(a_j-1)>0,

    X R'=X+2 sum_j (u+3/2-a_j)b_j.

An even simpler exclusion uses the monotone R at the *right* of X: if there is a right pole, u+3/2 decreases further to -infinity. Let y_k be the nearest right pole and a_k the most negative term. At X, u+3/2-a_k<0. The contribution from all other poles to u+3/2-a_k equals 3/2+sum_(j!=k) X/(X-y_j), which is strictly decreasing until y_k, because none of those other poles is in [X,y_k]. At y_k its limiting value is therefore negative. But the residue sign at y_k is -y_k[3+2 sum_(j!=k) y_k/(y_k-y_j)], which strict interlacing says is negative. Contradiction. If no right pole all a_j are positive and u+3/2>0. The interval before the first pole is covered by the same nearest-right-pole argument (or is empty of such high roots). The case n=1 has an empty sum and is immediate.

Consequently at our root U=u+3/2>sqrt(v) because U²-v=X-n²+5/4>0. In particular U>a_j for every pole. The curvature at the root of P_n is

    3+X P_n''/P_n' = 2 U+X R''/R'
       = 2[U - sum_j w_j a_j],
    w_j = [c_j/(X-y_j)²]/R',   w_j>0, sum_j w_j<1.

It is strictly positive: each a_j<U and U>0, and the remaining weight is assigned to zero. This proves the outer step for every root X>=n², under the preceding-pair hypothesis, by a direct exact pole argument.

For roots X<n², put y=sqrt(X). The curvature 3+X P_n''/P_n' is half of 3+y G_n''/G_n' at the corresponding zero (differentiate y Q_n(-y²)). By Sections 1–4 this is positive for all sufficiently large n, since n<lambda_0(2n+3). Thus there is no asymptotic gap between these two ranges. The standard alternating-root sign argument gives strict interlacing for P_n,P_(n+1) at the next step. This establishes the conditional finite-prefix reduction in the theorem. It does **not** supply an explicit valid starting n_0. A non-effective 'sufficiently large' proof cannot be combined with checks only through 100 to assert the all-index theorem.

## Scope and next action

External [#2684](https://github.com/PerAlexandersson/RealRooted/issues/2684) records a growing O(sqrt(n)) window for positive two-parameter quadratic Lah recurrences and partial formalization on December 2. The earlier #1091 is a summary of the bespoke splitness proof and advertises a wider bracket route; the linked downstream proof repo was unavailable (404) in this review, so its exact comparison is unresolved. The present result supplies a self-contained simpler global-maximizer argument and explicit 95.7% asymptotic interlacing fraction, reaching beyond the bulk bound stated in #1091. No claim of external originality or complete solution is made pending independent review. The highest-value next task is to make the uniform lower-bound estimates effective with a manageable finite prefix, or to obtain a separate unconditional outer-edge asymptotic proof. No new complete-original count.
