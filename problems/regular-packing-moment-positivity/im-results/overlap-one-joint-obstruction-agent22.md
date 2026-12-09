# Common positive affine boundary law is impossible at every integer gap

Agent 22, 2026-12-02, issue [#1033](https://github.com/FlareZ123/sniper/issues/1033).

**Theorem (all integer c>=1).** Fix a=b=1. Neither the raw mixed boundary array m_(k,l) nor its common gamma-normalized array bar m_(k,l), defined by Agent 6, is the moment array of a probability measure on the nonnegative quadrant. In particular no pair of nonnegative random variables U,V simultaneously represents E R_n(zX)=E(zU+V)^n for all n and z>=0, even though the one-dimensional deficit fibers may be positive at every moment order. The obstruction uses only the first three deficit fibers, their uniquely determined gamma-product densities, and a violated exponentially tilted Cauchy–Schwarz inequality at large tilt.

This is an unconditional no-go theorem for the proposed common affine-boundary representation, **not** a counterexample to the original univariate Stieltjes conjecture (z=1), the compact B law, or the bounded exponent complement. It supersedes the earlier open status of this particular common-law route. The fixed-deficit Hausdorff results, including the preceding [l<=58 theorem](overlap-one-high-order-cancellation-agent22.md), remain valid. Independent review and scoped priority pending.

## 1. Exact arrays and determinacy

Let h=c+1>=2, beta=1+1/h, a_j=1+(j+1)/h, s_l=beta(l+1). The [conditional recurrence](overlap-one-affine-fibers-agent6.md) of Agent 6 uses R_n(x)=sum_k p_(n,k)x^k and b_(n,l)=p_(n,n-l). Its normalized arrays are

    m_(k,l)=(k+1)! b_(k+l,l)/binom(k+l,k),
    bar m_(k,l)=m_(k,l)/(k+l+1)!,
    q_(k,l)=bar m_(k,l)/(h^k (s_l)_k).

For l=1 the earlier explicit density of q_(k,1) is positive for every c>0. For every fixed l>=2 and integer h>=2 the [Agent 1 canonical inverse](overlap-one-resonance-free-agent1.md) gives a finite signed density rho_l of q_(k,l) on [0,1], equal to a positive constant times

    f_l(x)=sum_(s=2)^l p_(l,s)x^(s-1)
            +sum_(r=0)^min(l,h-1) sum_(m>=0) C_(l,r,m)x^(l+a_r+m-1).

The spectral part is locally convergent and has exponents strictly larger than l, hence near zero

    rho_l(x)=K_l p_(l,2)x+O(x^2),  l>=2,    K_l>0.              (1)

We use the exact signed inverse, not an assertion of positivity at all h or l.

Let sigma_l be the finite signed measure obtained by scaling rho_l by an independent h Gamma(s_l,1). Its moments are bar m_(k,l); its Lebesgue density for u>0 is

    g_l(u)=u^(s_l-1)/(h^s_l Gamma(s_l))
            * integral_0^1 x^(-s_l) exp(-u/(h x)) rho_l(x) dx. (2)

The corresponding signed measure for raw m_(k,l) has density

    G_l(u)=(l+1)! E[g_l(u/T_l)/T_l],   T_l~Gamma(l+2,1).        (3)

Indeed (l+1)! E T_l^k=(k+l+1)!. The total variation moments of the two measures are bounded respectively by constants times h^k(s_l)_k and h^k(s_l)_k(l+2)_k. Both bounds give the divergent Stieltjes Carleman sum (asymptotically at least constant times k^(-1/2) and k^(-1), respectively). Thus if a positive measure with either specified fiber moments exists on [0,infinity), it equals the constructed signed measure: add the negative part of the signed measure to the positive candidate, compare its moments to the positive part, and use Stieltjes determinacy of the latter via its total-variation bound. This avoids any assumption that the signed density is positive.

In a hypothetical common nonnegative law (U,V) the finite measures E[V^l 1_(U in du)] must therefore have densities (2), or (3) for the raw array.

## 2. First fiber is too small near zero

In Agent 6's explicit formula (9), write the beta density as

    f(x)=x^beta sum_(j>=0) d_j x^j/B(beta+1,beta-1),
    d_j=(2-beta)_j/j!.

The coefficient of j=0 in rho_1 is exactly zero. Hence rho_1(x)=O(x^(beta+1)) as x decreases to 0. Because 1<beta<=3/2, the integral of x^(-2beta)|rho_1(x)| is finite (its near-zero power is 1-beta>-1). Formula (2), with s_1=2beta, gives

    g_1(u)=O(u^(2beta-1))=o(u).                                (4)

## 3. Second fiber has strictly positive linear coefficient for every h>=2

In (1) at l=2 the coefficient p_(2,2) is exactly -F_2'(0), where F_l(n)=h^(-n)b_(n,l) is the prior meromorphic spectral continuation. We prove F_2'(0)<0 for every integer h>=2.

The following rising-basis computation also gives an independent exact check of the coefficient at the first pole. Put B_(j,k)=(n+a_j)_k. The spectral components for deficits at most 2 are

    P_(0,1)=-(h+1) B_(0,1)+h(h-1)/(2h-1) B_(0,2),
    P_(1,1)=-2(h+1) B_(1,1)+h(h-1)/(2h-1) B_(1,2),
    P_(0,2)=sum_(k=1)^4 A_k B_(0,k),

where

    A_1=-(h-1)(h+1)(2h+1)/(2h),
    A_2=(5h^2+h-1)/2,
    A_3=-h(h-1)(14h^2-9h-2)/(2(2h-1)(3h-2)),
    A_4=h^2(h-1)^2/(2(2h-1)^2).

Substitution verifies the polynomial recurrence (3) in Agent 1. At h=2 the q=2 spectral equation is resonant. The displayed solution has no singular coefficient at h=2; any difference from the canonical choice is a multiple of B_(0,1), and (a_0)_n B_(0,1)=a_0(a_2)_n at h=2. The corresponding change of d_2 fixed by F_2(0)=0 cancels this component identically in F_2. Thus the same F_2 derivative is obtained, not an arbitrary interpolation at a resonance.

Take d_1=-P_(0,1)(0)=2(h+1)/(2h-1). In

    F_2(n)=(a_0)_n P_(0,2)(n)
              +(a_1)_n d_1 P_(1,1)(n)+(a_2)_n d_2,

let u_0=P_(0,2)(0), u_1=d_1 P_(1,1)(0), u_2=d_2=-u_0-u_1. Direct evaluation gives

    u_1=-4(h+1)^2(h+2)/(2h-1)^2,
    u_2=3(h+1)(2h^3+13h^2+4h-8)/(2(2h-1)^2(3h-2)),
    D=P_(0,2)'(0)+d_1 P_(1,1)'(0)
      =-(2h^5-6h^4-8h^3+15h^2+8h-4)/(2(2h-1)^2(3h-2)).

Consequently, using the digamma function psi,

    F_2'(0)=D+u_1[psi(a_1)-psi(a_0)]+u_2[psi(a_2)-psi(a_0)].  (5)

Here u_2>0. For h>=3,

    u_1+2u_2=-(h+1)(3h^2-4h-8)/((2h-1)(3h-2))<0.

The digamma function is strictly increasing and concave on positive arguments, by its convergent trigamma series. Since the a_j are equally spaced, the digamma contribution in (5) is <= (u_1+2u_2)[psi(a_1)-psi(a_0)]<0. For h>=4 also D<0: the numerator without the minus sign, expanded in h-4, has coefficients 268,768,623,216,34,2 in ascending order, all positive. For h=3, D=61/350, u_1+2u_2=-4/5. Convexity of (x+t)^(-2) and the trapezoidal inequality imply

    psi'(x)=sum_(n>=0)1/(x+n)^2 >= 1/x+1/(2x^2).

Thus psi(5/3)-psi(4/3)>= (1/3)(3/5+9/50)=13/50, giving (5)<=61/350-(4/5)(13/50)<0. For h=2, (5) is exactly 22-32 log(2)<0, using log(2)>11/16 from the first two terms of its positive atanh series.

It follows that p_(2,2)>0 for every integer gap c>=1. These identities are checked symbolically by the [short exact replay](../sims/overlap-joint-obstruction-agent22.py), but the sign proof is analytical and has no finite parameter restriction.

## 4. Gamma product asymptotics and contradiction

For l=2,3, s_l>2. If rho_l(x)=K_l p_(l,2)x+O(x^2) at zero, substitution t=u/(h x) into (2) gives

    lim_(u downarrow 0) g_l(u)/u
      =K_l p_(l,2) Gamma(s_l-2)/(h^2 Gamma(s_l)).

For rigor, split at a fixed small x=epsilon. The portion x>=epsilon is O(u^(s_l-1)); on the small-x portion rho_l(x)/x is bounded and tends to K_l p_(l,2), so dominated convergence uses t^(s_l-3)e^(-t). This works for a signed integrable density. By Section 3, the limit for l=2 is strictly positive, call it C_2; the limit for l=3 exists and is finite (its sign is unnecessary). Combined with (4),

    g_1(u)=o(u),  g_2(u)~C_2 u (C_2>0),  g_3(u)=O(u).        (6)

Each g_l(u)/u is bounded on (0,infinity): at zero use these estimates, and for u bounded away from zero use (2), boundedness of z^(s_l)e^(-z), and the finite total variation of rho_l. Since E T_l^(-2)=1/[l(l+1)] for l>=1, (3) and dominated convergence show exactly the same orders for G_l, with strictly positive coefficient (l+1)! C_2/[l(l+1)] for l=2. Thus radial gamma multiplication cannot remove the obstruction.

For either hypothetical joint law let I_l(t)=E[V^l exp(-t U)] for t>0. The uniqueness in Section 1 identifies these with the Laplace transforms of the respective densities. Estimates (6) (or their raw counterparts) imply, by scaling u=v/t and dominated convergence,

    I_1(t)=o(t^(-2)),   I_2(t)~C t^(-2) (C>0),
    I_3(t)=O(t^(-2))     as t tends to infinity.

But Cauchy–Schwarz for V^(1/2)exp(-tU/2) and V^(3/2)exp(-tU/2) requires I_2(t)^2<=I_1(t)I_3(t). The left side is asymptotic to C² t^(-4), the right side is o(t^(-4)), a contradiction for all sufficiently large t. Equivalently, on a small interval of positive U the conditional density inequality g_2(u)^2<=g_1(u)g_3(u) is violated. This establishes the theorem.

**Consequences.** Coefficient comparison in z excludes the proposed common positive affine law for E R_n(zX) itself. It also excludes every common radial normalization of m that could be undone by independent nonnegative multiplication of both coordinates, since that would produce the impossible raw joint law. It does NOT exclude the single diagonal specialization z=1 or a different non-affine law. All previous individual q fibers remain valid; there is no contradiction between their positivity and this theorem. The remaining #1033 targets are the univariate compact law and bounded exponent complement (or a new direct representation), not further attempts to establish the impossible common affine law. Original count unchanged.
