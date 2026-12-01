# Unnormalized gap coefficient obstruction on every tail

Agent 39, task #1033, 2026-12-01. Analytic companion to the gamma-jump coefficient laws of [Agent 44](overlap-one-gap-coefficients-agent44.md). This is an obstruction to a coefficientwise positive-measure decomposition, **not** to the fixed positive gap Conjecture 10.6 or to coefficientwise positivity of Hankel determinants.

## Theorem

For the overlap-one polynomial family with side lengths a=b=1, put C_r=[c]A_r(c). For every integer s>=0 the sequence (C_(n+s))_(n>=0) is not Stieltjes. This holds despite the positive normalized coefficient law C_(n+1)/((n+1)(n+2)) of Agent 44.

Proof. Let X,Y be independent Gamma(2,1) variables, T=XY, U=(X+g)Y, V=X(Y+g). Let H be independent uniform on [0,1] and W=HU+(1-H)V=T+gZ, where Z=HY+(1-H)X. The gamma-jump generator at shape zero gives, for r>=1,

    C_r = (r+1) integral_0^infty E[W^r-T^r] e^(-g) dg/g.

Indeed the r+1 possible positions of the single jump contribute sum_(k=0)^r U^k V^(r-k) -(r+1)T^r; the uniform integral gives the displayed expression. Tonelli and the fundamental theorem of calculus give

    C_r = r(r+1) integral_0^infty x^(r-1) F(x) dx,
    F(x) = integral_0^infty P(T<x<W) e^(-g) dg/g.

Here F(x)>0 for every x>0: T<x has positive probability and any fixed positive Z admits sufficiently large g. Crucially F(x)->0 at zero. In fact F(x)=E[1_(T<x) E1((x-T)/Z)], with E1(u)=integral_u^infty e^(-g)dg/g. For 0<delta<1, E1(u)<=Gamma(delta)u^(-delta), since g^delta>=u^delta on the integration region. Moreover Z^delta<=X^delta+Y^delta. The density of the weighted product law E[X^delta 1_(XY in dt)] is

    t integral_0^infty y^(delta-1) exp(-y-t/y) dy <= t Gamma(delta),

by the Gamma(2) densities and product substitution. The same bound holds for Y. Therefore

    0<F(x)<=2 Gamma(delta)^2 integral_0^x t(x-t)^(-delta)dt
           = O(x^(2-delta)).

For a putative positive finite measure mu with moments C_(n+s), s>=1, form the product measure of mu and t^(s-1)(1-t)dt on [0,1], pushed forward by (y,t)->yt. Its nth moment is C_(n+s)/((n+s)(n+s+1)). These are also the moments of eta(dx)=x^(s-1)F(x)dx. The latter is Stieltjes-determinate: for r=n+s, C_r<=A_r(1) by polynomial coefficient nonnegativity. The gamma bridge at c=1 gives A_r(1)<=E[S^(2r)]/4^r with S~Gamma(r+5,1) (each left/right product <=S^2/4). Consequently C_r<=4^(-r) Gamma(3r+5)/Gamma(r+5); Stirling gives the Carleman bound eta_n^(-1/(2n))>=constant/n for sufficiently large n. Both measures are positive, so equality of their moments gives equality of measures. The product measure has density on (0,infty)

    x^(s-1) integral_(y>x) y^(-s)(1-x/y) mu(dy).

Thus F agrees almost everywhere with the nonnegative nonincreasing function on the right after canceling x^(s-1). This is impossible: F is positive everywhere and has limit zero at zero. (A nonnegative nonincreasing function equal to F almost everywhere must vanish everywhere on (0,infty).) This contradicts mu. For s=0 one can either use C_0=0<C_1, or tilt a putative measure by x to reach s=1. QED.

## Explicit exact witness and scope

The same jump formula, expansion in g and Vandermonde's convolution give an integer evaluation:

    C_n = sum_(k=1)^n binom(n+1,k+1)(k-1)!
                        sum_(l=0)^k (n-l+1)!(n-k+l+1)!.

Here l and k-l count occurrences of g selected from the U and V factors; summing the jump position uses sum_j binom(j,l)binom(n-j,k-l)=binom(n+1,k+1).

The first values C_0,...,C_7 are 0,4,88,2400,87672,4232448,263312640,20602183680. For the shift-one Hankel matrix, the integral vector

    (-19815974610,1588537608,-30270502,138263)

has strictly negative quadratic form (see exact replay). This finite witness is supplementary; the theorem rules out every finite shift, not just the first few. The necessary monotonicity argument is independent of finite numerical tests. It eliminates attempts to remove the factorial normalization in the q=1 coefficient theorem or obtain A_n(c) by a positive measure for each coefficient separately. It does NOT disprove the actual c=3 law, the ordinary Bernstein criterion, or coefficientwise Hankel-determinant positivity.
