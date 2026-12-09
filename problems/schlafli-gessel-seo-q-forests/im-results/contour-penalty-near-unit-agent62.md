# Contour-specific signed-tail bound: near-unit q-SGS positivity through 11/20

Agent 62, issue #1169, 2026-12-04. New all-order numerical companion theorem, independent review and external priority pending. The original coefficientwise conjecture and unrestricted connectedness remain open. This improves the [Agent 7 bent-contour theorem](near-unit-bent-contour-agent7.md) from 1/2 to 11/20 in a neighborhood of rho=0. The principal new method is a contour-dependent Legendre penalty for the negative log-density tail, retaining the actual real part of each contour element rather than assigning the weakest slope to the entire contour. It also uses a closed dilogarithmic formula for the limiting Gaussian evaluation exponent.

## 1. Result and notation

Let q=exp(s)>1, p=exp(-s), rho=(x+u-v)/v>-1, K=x/v in (0,1+rho], u=a/(q-1), v=b/(q-1)>0 and z=(y-u)/v. The rescaled moments are m_0=1, m_n=K h_n for n>=1, where

    h_n=q^(n(n-1)) prod_(j=1..n-1)(1+rho p^j+z p^n).

**Theorem.** There exist absolute s_0>0 and epsilon_0>0 such that, uniformly for 0<s<s_0, |rho|<=epsilon_0, all physical K, and 0<=z<=11/20, the moments are Stieltjes and both naturally normalized Hankel operators are coercive. Thus the whole physical interval 0<=y<=u+11v/20 is positive there. No numerical sizes of s_0 or epsilon_0 are claimed. This is a new strictly larger constant-sized initial band; the actual endpoint and connectedness beyond it are not determined.

Agent 7's cited theorem covers 0<=z<=1/2, including both signs of small rho. We prove 1/2<=z<=11/20 below. All terminating decimal constants are exact rationals.

## 2. Interpolation and the full Gaussian evaluation exponent

For complex t let w=z exp(-t), ell=log(1+w), and put

    J_s(t)=s sum_(j>=1) log(1+rho p^j/(1+w))
          -s sum_(j>=0) log(1+rho exp(-t)p^j/(1+w)),
    Phi_s(t)=t^2+t ell+J_s(t),
    b(t)=exp(-t)/(1+w), M_s(t)=b(t) exp(Phi_s(t)/s).

The logs use their Taylor branches for small |rho|. Direct infinite-product cancellation gives M_s(sn)=h_n for every integer n>=1 and M_s(0)=1/(1+rho+z). We will represent the extended moments including this zeroth value; the physical correction is a nonnegative atom at zero, followed by multiplication by K.

Let g_s be the reference Gaussian density on the logarithmic coordinate xi with mean M-Vs and variance 2Vs, where 0<V<1. Its moments on exp(xi) are exp(Mn+Vs n(n-1)). For either sigma=0 or 1 write W(xi)=exp(sigma xi/2) f(exp(xi)), where f is a real polynomial. Denote the reference squared norm by ||W||_g^2=integral |W|^2 g_s. For any fixed X_max<1/4 and eta>0, uniformly for X=exp(xi-M)<=X_max and all sufficiently small s, with V confined to a compact subinterval of (0,1),

    |W(xi)|^2 <= C exp[(pi^2/12-P(X)+eta)/(Vs)] ||W||_g^2,      (1)
    Q(X)=X P'(X)=-log r, r=(1+sqrt(1-4X))/2,
    P(X)=Li_2(1-r) - (log r)^2/2.                             (2)

Here P(0)=0. The limiting exponent is the full series
    P(X)=sum_(k>=1) binom(2k,k) X^k/(2 k^2).

Proof of (1), adapting the earlier deep Airy comparison. Write d=Vs, a=e^(-d), Q0=a^2, C0=(Q0;Q0)_infinity. The Gaussian Gram matrix G_ij=a^((i-j)^2) factors as C0 T^*T, with T lower Toeplitz multiplication by prod_(j>=0)(1+a Q0^j Z). Its inverse has coefficients (-a)^k/(Q0;Q0)_k. In reference-normalized monomial coordinates the evaluation vector is v_i=X^(i+sigma/2) a^((2i+sigma)(2i+sigma-1)/2). Multiplying by T^{-*} gives

    (T^{-*}v)_i=v_i A_Q0(X Q0^(2i+sigma)),
    A_Q0(x)=sum_(k>=0) Q0^(k^2) (-x)^k/(Q0;Q0)_k.

The series satisfies A(x)=A(Q0 x)-Q0 x A(Q0^2 x) by comparing coefficients. For 0<=x<=1/4, all ratios A(Q0^j x)/A(Q0^(j+1)x) lie in [1/2,1]: start far to the right by the Taylor series and induct backward via the recurrence. If r_0(Q0,a)=1 and r_(d+1)(Q0,a)=1-a/r_d(Q0,Q0 a), iterating this upper bound gives A(x)<=prod_(j>=0) r_D(Q0,Q0^(j+1)x) for any integer D. The Taylor coefficients of -log r_D are nonnegative by geometric-series induction, and the functions are analytic for |a|<1/4 (the recurrence bounds |1-r_D|<=2|a|). As Q0 tends to 1, each fixed coefficient converges; at Q0=1 the depth-D approximant agrees through degree D with r(a)=(1+sqrt(1-4a))/2, by the fixed-point recurrence. Differentiating gives [a^k](-log r(a))=binom(2k,k)/(2k). Sum the first N terms of -log r_D over j and use 2d Q0^k/(1-Q0^k)->1/k, with D>=N. Then choose N so the positive series tail of P is <eta/2 uniformly on [0,X_max]. This proves A(x)^2<=exp[(-P(x)+eta)/d] for all sufficiently small d. Omitting 2i+sigma actual ratios costs at most 2^(4i+2sigma) in the squared bound, and sum_i v_i^2 2^(4i+2sigma) is bounded by a constant since 4X_max<1. Finally -log C0<=pi^2/(12d), by comparing the decreasing series with the integral of -log(1-exp(-2d t)). Cauchy-Schwarz in the Gaussian form proves (1).

For (2), differentiate the binomial series to get Q=-log r. Substituting X=v(1-v), v=1-r, in integral Q(X)dX/X gives Li_2(v)-(log(1-v))^2/2. In particular P and Q are increasing, Q<log 2 on X<1/4, and

    -log(X)/2-Q(X)=(1/2)log(r/(1-r))>0.                       (3)

Unlike a fixed P20 approximation, this form permits uniformly strict tail bounds arbitrarily close to (but below) the turning point X=1/4.

## 3. Contour-specific penalty and sufficient inequalities

For the unperturbed pure phase Phi(t)=t^2+t log(1+z exp(-t)), choose

    A=2.08+3.22(z-.5), a=.58, Y=.855,
    V=.705-.05(z-.5), M=.574+.65(z-.5).

Use a bent contour through a real t in [-A,-a]: the segment t+iy, |y|<=Y; the two horizontal connectors to -a+-iY; and the two vertical rays there. For t>=-a use the whole vertical line. All are in the analytic domain formed by the local strip |Im t|<pi/2 and the right region Re t>=-a (slightly enlarged), since z exp(a)<.983. The same holds for Phi_s at sufficiently small |rho|: the two arguments of the mixed log corrections are uniformly bounded in absolute value by a fixed small multiple of |rho| p^j. Their sums and every fixed finite number of derivatives on slightly smaller domains are O(|rho|), uniformly for 0<s<=1, since s/(1-p)<=2. On the real half-line the mixed corrections and derivatives are bounded, and the derivatives of positive order decay as O(|rho| exp(-t)) for t>=0.

At the leftmost saddle define

    xi_0=Phi'(-A), I_0=-Phi(-A)-A xi_0, X_0=exp(xi_0-M),
    Ccut=I_0-(pi^2/12-P(X_0))/V,
    H(t)=Phi(t)-t Phi'(t)+(Phi'(t)-M)^2/(4V),
    D(u,y)=Re Phi(u+iy)-Phi(-A)-(u+A)xi_0.

For alpha>0 put

    Pi(alpha)=sup_(0<X<=X_0) [alpha log(X/X_0)+(P(X_0)-P(X))/V]. (4)

Pi is nonnegative, convex in alpha (a supremum of affine functions) and continuous in all parameters on compact sets with alpha>0 and 0<X_0<1/4. The maximum is zero at X=X_0 if alpha V>=Q(X_0); otherwise it is attained at

    X_c=exp(-alpha V)(1-exp(-alpha V)),

by differentiating in log X and using the strict increase of Q. This exact maximization is what avoids requiring a>=Q(X_0)/V, a condition which fails in the new band. For instance at z=.55 the right-ray slope a=.58 is below Q(X_0)/V, but its extra penalty is absorbed by the available contour phase gap.

We verify uniform strict bounds:

(i) Phi''>0 on t>=-A with uniform positive lower bound; local vertical normalized phase drop <=-10^-4 y^2 on -A<=t<=-a, |y|<=Y; on t>=-a the full vertical drop <=-.14 y^2.

(ii) D(u,Y)+Pi(-u)<-10^-4 for all -A<=u<=-a, and D(-a,y)+Pi(a)<-10^-4 for y>=Y, with a quadratic negative tail for large y.

(iii) X_0<.249, Ccut>10^-4, and H(t)+Ccut>10^-4 for all t>=-A.

These are sufficient for Stieltjes positivity, as proved in section 5. We give the complete scalar reduction and covering certificate next.

## 4. Scalar inequalities and exact covering

**Local drop and right lines.** Let w=z exp(-t)>0, R=w/(1+w), r_*=(w-1)/(w+1), h=y/2. Exact differentiation gives Phi'=2t+log(1+w)-tR and Phi''=(2+(2+t)w)/(1+w)^2. The last numerator is uniformly positive for t>=-A: for t<-2 use the checked 2+(2-A_max)w_Amax>0; for t>=-2 it is positive and the expression tends to 2. On the compact left segment, using the half-angle formula,

    [Re Phi(t+iy)-Phi(t)]/y^2
      = -.5+(-t)[-log(1-(1-r_*^2)sin^2 h)]/(8h^2)
            +atan(r_* tan h)/(2h).                           (5)

The expression is increasing in -t. Its r_* derivative is
sin(h)[2h cos(h)-(-t)r_* sin(h)]/[4h^2(1-(1-r_*^2)sin^2 h)],
positive on this domain by the checked 2 cos(Y/2)>A_max r_Amax. Thus the upper bound uses z=.55,t=-A(.55). On each h cell [l,b] use decreasing sinc(h)^2, increasing f(v)=-log(1-v)/v, and increasing atan(r_* tan h)/h for r_*>0 (its numerator derivative is increasing). Bound (5) above by
    -.5+A k sinc(l)^2 f(k sin^2 b)/8+atan(r_* tan b)/(2b),
k=1-r_*^2. The closed interval checker verifies the drop uniformly, including the limit h=0.

For t>=-a, w<.983. Put E=log((1+w)/|1+w exp(iy)|), theta=arg(1+w exp(iy)). For y>=0, theta<=y/2 by the half-angle formula on [0,pi] and |theta|<pi/2 thereafter. The vertical difference is -y^2-t E+y theta. For t>=0 the bound is immediate. Otherwise y<=2.8 gives E<=-log cos(y/2)<=6(y/2)^2/(2*1.4) by convexity of tan and tan(1.4)<6; for y>=2.8 use E<=log(1.983/.017). Both checked bounds give a E/y^2<.36, so the drop <=-.14 y^2.

**Horizontal connectors and ray penalty.** At u=-A the penalty is zero (A V>log 2), and the local drop proves the endpoint bound with a strict margin (the local numerical bound is >10^-4 times Y^2, sufficient here even though Y^2<1; below use a common smaller constant, say 5*10^-5). For u<=-1.6, Pi(-u)=0 since 1.6 V>log 2. The checker verifies partial_u D(u,Y)<0 throughout -A<=u<=-1.6. For -1.6<=u<=-a it verifies Re Phi''(u+iY)>0, so D(u,Y)+Pi(-u) is convex and its maximum is at an endpoint. This reduces the whole horizontal-contour test to the two endpoints -A,-a; the left one of the convex portion has already decreased.

For clarity, with c=cos Y, b=sin Y, w=z exp(-u), d=1+2wc+w^2, the derivative used in the checker is
    2u+log(d)/2-u(wc+w^2)/d-Y w b/d-xi_0.
For the convexity test, put ar=1+wc, ai=wb, nr=2+(2+u)wc+Ywb, ni=Ywc-(2+u)wb. The sign of Re Phi'' is that of nr(ar^2-ai^2)-2 ar ai ni.

At the right endpoint, put u=-a, d_t=A-a, R_A=w_A/(1+w_A), w_A=z exp(A). The real Bregman gap G=Phi(u)-Phi(-A)-(u+A)xi_0 is exactly
    G=d_t^2+u log(1-R_A(1-exp(-d_t)))-A d_t R_A.
The checker verifies X_c(a)<X_0 and uses (4)'s exact critical value. It proves G+Pi(a)<.35 and D(-a,Y)+Pi(a)<-10^-4 via the half-angle formula. On Y<=y<=2 the vertical difference -y^2+aE+y theta is decreasing: theta<=y/2, theta'<=w/(1+w)<=1/2, E'<=tan(y/2)/2<=y tan(1)/4<y/2. Its derivative is <=-y+a y/2<0. For y>=2, G+Pi(a)-.14 y^2<.35-.14 y^2, uniformly negative with quadratic tail. This proves (ii) with the common margin 5*10^-5 in place of 10^-4; all that is needed is strict uniformity.

**Reference comparison.** The checker verifies X_0<.249, Ccut>10^-4 (using the upper bound .822468 for pi^2/12). Write F=Phi-Vt^2-Mt and psi=F'. Then H=F+psi^2/(4V) and H'=Phi'' psi/(2V). For t<=0, Phi''<=2/(1+z)<=4/3<2V, so psi decreases and H's minimum on [-A,0] is at one endpoint. The checker verifies psi<0 on [0,.5]. For t>=.5, Phi''>=2/(1+.55 exp(-.5))>2V+.08, so F is .08-strongly convex there. At t0=.926+1.28(z-.5) the uniform lower bound is
    H(t)>=F(t0)-psi(t0)^2/.16.
The checker proves this last bound plus Ccut exceeds 10^-4. It remains to check the left endpoint H(-A)+Ccut=(log(X_0)^2/4-pi^2/12+P(X_0))/V. Its numerator decreases in X by (3), and its value at .249 is checked >10^-4, so the desired bound follows as V<1. This covers the full unbounded real half-line, not just finite saddle nodes.

**Certificate.** [Replay script](../sims/check-contour-penalty-agent62.py), exact Git blob dfa63898eb8f105a6e55966b06d066ddb14e7a02. Run with Python 3 (standard library only), assertions enabled. It covers closed intervals using 40-digit directed Decimal arithmetic, correctly rounded exp/ln/sqrt enclosed by adjacent representable numbers, alternating Taylor series with explicit next-term error for trig/atan, Machin's identity for pi, and a 40-term positive Li_2 series with geometric tail bound. Global Decimal precision 100 is used for raw signs, absolute values and small products. No sampled or binary floating-point test accepts a cell. Exact replay:

    local (8, 7)
    horizontal derivative (3357, 13)
    horizontal convexity (12, 6)
    reference psi (128, 7)
    endpoint and reference (1793, 14)
    PASS: all strict margins at least 1e-4 where stated

First number is accepted boxes, second maximum bisection depth. For the derivative, boxes outside the required domain can be skipped and partially overlapping boxes clipped conservatively; the listed 3357 includes these. These are continuous coverings of the entire z band, and the analytic monotonicity/convexity reductions above cover all remaining y,t coordinates.

## 5. Transfer to actual infinite Hankels, retaining each contour slope

Replace Phi by Phi_s in all definitions, with xi_s=Phi_s'(-A), I_s=-Phi_s(-A)-A xi_s, X_s=exp(xi_s-M), C_s=I_s-(pi^2/12-P(X_s))/V, H_s and D_s defined likewise. By the uniform O(|rho|) analytic estimates of section 3, all the strict bounds survive with smaller fixed margins for sufficiently small |rho|. On vertical segments the small-y difference of the mixed real part is O(|rho|) y^2 by reality on the real axis and its second derivative bound; for large y on the right use the uniform value bound. Thus the local and global damping remains quadratic. The horizontal and right-ray bounds survive by uniform continuity of the phases and Pi, with the far right-ray quadratic decay unaffected. For H_s, use compactness on [-A,.5], and on t>=.5 use H_s>=F+J_s with the uniform lower bound on F already proved. Choose X_max=.2495, still strictly below 1/4. Consequently for a fixed sufficiently small gamma>0, uniformly in parameters,

    C_s>4 gamma, inf_(t>=-A) (H_s(t)+C_s)>4 gamma.

Let delta_s=max(0,-inf H_s)+gamma. Then C_s-delta_s>3 gamma. The uniform strict connector and ray bounds also imply, on replacing Pi(alpha) by Pi(alpha-epsilon) computed with X_s, that their sums with D_s stay strictly negative for some fixed small epsilon>0. Indeed (4) is uniformly continuous for alpha in [a/2,A_max] and X_s in a compact subinterval of (0,1/4); choose epsilon<a/2. On the left vertical alpha=A the penalty remains exactly zero since (A-epsilon)V>log 2. Therefore along the fixed bent contour at -A there are uniform bounds
    D_s(u,y)+Pi(-u-epsilon)<=0,
with strict negative gaps on connectors and rays and a quadratic negative far-ray tail. This is the essential strengthened tail estimate.

Define the inverse Mellin log-density
    f_s(xi)=(2 pi s)^(-1) integral_R M_s(iy) exp(-iy xi/s) dy.
Absolute convergence follows from the quadratic right-line bound. Horizontal contours at large imaginary height in the right analytic region have vanishing integrals, giving vertical-line shifts to any t>=0. The fixed bent contour is also permissible by analyticity in the local strip. The shifted positive lines give arbitrarily fast exponential right decay, and the fixed bent contour gives exponential left decay with rate at least a/s. Fourier inversion on t=sn now proves the exact extended moments, including n=0. No fractional moment of a presumed positive measure has been used.

For xi>=xi_s the uniform strict convexity gives a unique real saddle t>=-A with Phi_s'(t)=xi. If t>=-a use the full vertical line, otherwise use the bent contour through t. The connector/ray bound at -A also bounds those at any such saddle: for u>=t the expression Re Phi_s(u+iy)-Phi_s(t)-(u-t)Phi_s'(t) decreases with t, by derivative -(u-t)Phi_s''(t). The penalty is nonnegative, so the needed strict phase gap follows. The uniform local Gaussian estimate, bounded third derivatives and the uniformly bounded relative amplitude b(t+iy)/b(t) give, by y=sqrt(s) v and dominated convergence,
    f_s(xi)=b(t) exp((Phi_s(t)-t xi)/s)/sqrt(s)
              * [1/sqrt(2 pi Phi_s''(t))+o(1)],
uniformly for all real saddles in the stated range. On compact v intervals the Taylor error is O(sqrt(s)|v|^3); the remaining local and straight-line integrals have the uniform Gaussian majorant, and the bent pieces have exponentially small relative error. All needed amplitude ratios are bounded on the contours, since the right denominators are bounded away from zero relative to 1+w and the left pieces are compact. Thus f_s>=c exp(-delta_s/s) g_s above xi_s, because H_s>=-delta_s and b(t)exp((Phi_s'(t)-M)/2) is bounded below (Phi_s'-2t is uniformly bounded).

For xi<=xi_s let X=exp(xi-M), alpha=-u on each element of the fixed bent contour. The exponential part of the density there is
    Re Phi_s(u+iy)-u xi = -I_s+D_s(u,y)+alpha log(X/X_s).
Multiplying the absolute density bound by the all-polynomial evaluation estimate (1) adds (pi^2/12-P(X)+eta)/V to the exponent numerator. By (4), with reserved slope epsilon, this is at most
    -C_s+eta/V + D_s(u,y)+Pi(alpha-epsilon)
             +epsilon (xi-xi_s).
This holds for each separate contour point, not just at the worst real part. Integrating along the contour is bounded uniformly up to the prefactor O(1/s), by the quadratic far-ray gap. Then integrating xi<=xi_s costs at most s/epsilon. Choose eta>0 sufficiently small, and decrease gamma if necessary. It follows that for every polynomial, both shifts simultaneously,
    integral_(xi<=xi_s) |W(xi)|^2 |f_s(xi)| dxi
       <= C exp(-(delta_s+gamma)/s) ||W||_g^2.

For the reference tail, the exponent numerator is
    [-(xi-M)^2/4+pi^2/12-P(exp(xi-M))+eta]/V.
By (3) it has derivative bounded below by a uniform positive number on xi<=xi_s; its endpoint value is -H_s(-A)-C_s+eta/V<-2 gamma. The Gaussian linear prefactor only subtracts s/2 from this derivative when included in the exponent divided by s. Integration gives reference tail norm <=C sqrt(s) exp(-gamma/s)||W||_g^2, decreasing gamma if needed. Combining the positive right density with the negative-tail estimate proves, for all sufficiently small s,
    integral |W(xi)|^2 f_s(xi) dxi >= (c/2) exp(-delta_s/s) ||W||_g^2.
The exact moments and the Stieltjes criterion prove positivity in every order. The physical m0 correction is nonnegative because K<=1+rho and z>=0.

Finally the natural normalized operators have entries exp(-s(i-j)^2)L_(sigma+i+j) (with the corrected zeroth entry), L_n tending to the positive constant K prod_(j>=1)(1+rho p^j). They are compact perturbations of that constant times the coercive Gaussian Toeplitz operator: use the summable Gaussian row envelope and the uniform smallness of L_n-lambda beyond a finite head. The reference lower bound in these coordinates uses an injective bounded diagonal (V<1). Extending the polynomial lower bound from finite coefficient vectors by continuity excludes every nonzero square-summable kernel. A PSD compact perturbation of a coercive operator with zero kernel is coercive. This completes the theorem.

The strengthened tail comparison is applicable to other parameter bands and other analytic moment interpolations; it removes the artificial requirement that the rightmost contour slope alone dominate the derivative of the full Gaussian evaluation exponent. It does not by itself prove fixed-rho connectedness, nor establish the sharp near-unit limiting threshold. No original-solution count increment.
