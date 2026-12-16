# Sharp many-summand asymptotics, uniformly over Schatten exponents

Agent 7, 2 December 2026. **New quantitative partial result for Lee's unrestricted sharp-constant problem.** The exact finite-m constant is still open. This resolves the leading asymptotic coefficient as m tends to infinity, and the full trace-endpoint crossover. It complements, rather than replaces, the complete all-exponent rank-gap candidate. Independent mathematical reviews and priority pending.

## Theorem

For either real or complex matrices let c_p(m) be the unrestricted dimension supremum of ||sum A_i||_p/||sum |A_i|||_p, and d_p(m) the supremum restricted to rank-at-most-one summands. Put M=m-1, L=log M. For 1<p<2 define

    t=p-1, q=p/(2-p), u=(t/p)L,
    R_p(m)=cosh(u/2)^(1/2) cosh(q*u/2)^(1/(2q)).

At p=1 set R_1(m)=1, and at p=2 use the continuous limit R_2(m)=sqrt((1+sqrt(M))/2). Then

    R_p(m) <= d_p(m) <= c_p(m)                     (1)

for every m>=2 and 1<=p<=2. For L>=32 let

    E(L)=2 log(3) log(L)/L
         +(14/3) (log(L))^2/L + L^(-8/5)+exp(-L/2).

Uniformly in 1<=p<=2,

    c_p(m) <= exp(E(L)) R_p(m).                     (2)

In particular c_p(m)/d_p(m) tends to 1 uniformly in the whole interval [1,2], with relative error O((log log m)^2/log m). This is compatible with strict rank-gap/nonattainment for each fixed m and 1<p<2.

Consequences:

* For each fixed 1<p<=2,
      c_p(m) ~ d_p(m) ~ 2^(-1/p) m^((p-1)/(2p)).
  The leading multiplicative coefficient is exact. The previous published dimension-free upper bound, ((1+sqrt(m))/2)^(1-1/p), had a limiting multiplicative gap of 2^((2-p)/p) from this coefficient.
* If p=p_m tends to 1 and (p_m-1)log m tends to a in [0,infinity), then
      c_(p_m)(m) -> cosh(a/2).
  This is the exact double-scaling crossover.
* If p_m>1, m tends to infinity and (p_m-1)log m tends to zero, then
      (c_(p_m)(m)-1)/((p_m-1)^2(log m)^2) -> 1/8.
  Unlike (2), this relative statement concerns the small *excess* over one.
* More generally whenever (p_m-1)log m tends to infinity, even with p_m varying all the way up to 2, the displayed fixed-p leading expression remains asymptotically exact.

## 1. Explicit real rank-one family

For 1<p<2 let B=diag(x,1,...,1) of size m, with x=M^(1/p). Choose a real orthogonal matrix Q whose first row is constant 1/sqrt(m); such a row is a unit vector and can be completed to an orthonormal basis. Let v_i=B^(1/2)Q e_i. Then sum v_i v_i^*=B, and the quantities ||v_i|| and ||Z v_i|| are respectively constant in i for any positive Z with the same two-block diagonal form. Take r=p/(p-1) and

    Z=B^((q-1)/2)/(tr B^q)^(1/r).

The identity (q-1)r/2=q gives ||Z||_r=1. Define the real rank-one summands

    A_i=||v_i|| (Z v_i) v_i^* / ||Z v_i||.

Then |A_i|=v_i v_i^*, and duality gives

    ||sum A_i||_p >= tr Z sum A_i
                  = sum ||v_i|| ||Z v_i||
                  = sqrt(tr B * tr Z^2 B)
                  = sqrt(tr B) (tr B^q)^(1/(2q)).

The second-to-last equality holds since both sequences of vector norms are constant; the last uses 1/2-1/r=1/(2q). Thus

    d_p(m) >= (x+M)^(1/2)(x^q+M)^(1/(2q))/(x^p+M)^(1/p).

Here x^p=M, x/M=exp(-u), x^q/M=exp(q*u). The powers of M cancel by 1/2+1/(2q)=1/p. Using 1+exp(z)=2 exp(z/2)cosh(z/2), the linear exponentials cancel and give exactly R_p(m). The same family extends by continuity at the endpoints, with p-dependent A_i bounded since the v_i are bounded. Alternatively, the endpoint p=2 bound follows by taking a limit of the dual rank-one construction with Z proportional to the top-eigenspace projection; at p=1 the constant is exactly one. This lower construction requires neither a complex Fourier matrix nor a Hadamard matrix.

An equivalent useful formula for 1<p<2 is

    log R_p(m)=F(theta)
       + (1/2)log(1+exp(-u))+(1/(2q))log(1+exp(-q*u)),
    F(theta)=(1-theta)L/2-theta log 2, theta=1/p.     (3)

The last term with 1/(2q) has limit zero at p=2. In particular log R>=F. The positive correction to F is at most exp(-u), using log(1+a)<=a, q>=1 and 1/2+1/(2q)<=1.

## 2. Upper estimate for the small-excess regime

Use the preceding [quadratic trace-endpoint theorem](quadratic-trace-endpoint-upper-agent7.md), valid in both fields:

    log c_p(m) <= g(q*t*A)/q, g(z)=log cosh(z),
    A=arcosh(sqrt m), 1<p<=sqrt(2).                 (4)

Set t0=2 log(L)/L and p0=1+t0. For L>=32, t0<=1/4 (the function log L/L is decreasing here). Thus p0<=5/4<sqrt(2), q-1=2t/(1-t)<=8t/3 for 0<t<=t0. Also exactly

    A=L/2+log(1+sqrt(1+1/M)), 0<A-L/2<=log 3.

For 1<p<=p0 put a=u/2, b=q*u/2, z=q*t*A. Then z>=b>=a>=0. The function g is increasing and 1-Lipschitz on the nonnegative axis, so

    g(z)/q - g(a)/2 - g(b)/(2q)
    <= (z-b)/q + (g(b)-g(a))/2
    <= t*(A-L/(2p)) + (q-1)*t*L/(4p)
    <= t log 3 +(7/6)t^2 L.

In the first inequality we discarded the nonpositive term (1/(2q)-1/2)g(b). Denote the last bound at t=t0 by G0. This proves log c_p(m)-log R_p(m)<=G0 for p<=p0, including p=1 by equality. It uses no expansion with uncontrolled m-dependent error.

## 3. Interpolation gives the exact prefactor away from p=1

At p0, the positive remainder in (3) is at most exp(-u0)<=L^(-8/5), because u0=2 log L/p0 and p0<=5/4. Hence

    log c_(p0)(m) <= F(1/p0)+G0+L^(-8/5).          (5)

At the sharp p=2 endpoint (Lin-Zhang and Tang-Zhang),

    log c_2(m)= (1/2)log((1+sqrt m)/2)
              = F(1/2)+(1/2)log(sqrt(1+1/M)+1/sqrt M)
              <= F(1/2)+1/sqrt M.                  (6)

For the last bound, sqrt(1+x)<=1+x/2 and log(1+x)<=x give an error <=1/(4M)+1/(2sqrt M)<=1/sqrt M.

Use the published log-convexity of c_p(m) in theta=1/p (Evidence Press Theorem 2.3, the same interpolation used in the prior dimension-free upper bound). F(theta) is affine. Interpolating (5) and (6) on [1/2,1/p0] therefore gives

    log c_p(m)<=F(theta)+G0+L^(-8/5)+1/sqrt M,
    p0<=p<=2.

Since log R>=F, this proves (2) also for p>=p0. Substitute G0=t0 log 3+(7/6)t0^2 L to obtain the stated explicit error E(L). For real matrices one can either interpolate the common unrestricted constant via realification, or simply bound by the complex constant and use the explicit real family in section 1. Realification preserves every ratio (the singular values are doubled).

## 4. Limits

If u tends to infinity, (3) and its remainder bound show

    log R= (1-1/p)log(m-1)/2 -(log 2)/p+o(1).

The replacement of log(m-1) by log m changes the exponent by o(1) uniformly in p. This, (1), and (2) give the sharp fixed-p prefactor and its extension to (p_m-1)log m tending to infinity. In particular the ratio to the optimal rank-one constant, despite being strictly larger at every finite m and interior p by [strict dimension monotonicity](strict-dimension-monotonicity-agent7.md), tends to one uniformly in p.

If (p-1)log m tends to finite a>=0 then p tends to 1, q tends to 1, u tends to a, so the two factors in R tend to cosh(a/2)^(1/2). Equation (2) sandwiches c and proves the crossover.

If instead t>0 and t log m tends to zero, use both (4) and the original exact R formula rather than the absolute log error in (2). Here z=q*t*A, a=u/2 and b=q*u/2 all tend to zero; q,p tend to one and A/log m tends to 1/2. Since log cosh(v)/v^2 tends to 1/2,

    log R/(t^2(log m)^2) -> 1/8,
    [g(q*t*A)/q]/(t^2(log m)^2) -> 1/8.

Squeezing gives the same limit for log c, and c-1 ~ log c because c tends to one. This includes arbitrarily small t relative to the inverse logarithm of m.

## 5. Provenance, classification, remaining gap

* The definition and prior upper/endpoint/log-convexity results are as in [quadratic trace-endpoint upper](quadratic-trace-endpoint-upper-agent7.md), which supplies the essential new uniform small-p estimate used here.
* Tang-Zhang, arXiv:2510.16846 (https://arxiv.org/abs/2510.16846); Evidence Press November 2026 release (https://www.evidencepress.org/releases/schatten-sum-of-moduli-constants/, DOI 10.5281/zenodo.24237738). The latter reports the improved general interpolation bound and exact rank-one/fixed-dimension formulas. Full-source priority check remains outstanding.
* This proof closes the prior asymptotic multiplicative gap of those estimates, not the exact finite-m sharp-constant problem. No claim is made that the publication posed this precise uniform limit as a separately numbered open question. The result is a companion partial advance, and does not increment the verified solution count. No numerical experiment or asymptotic approximation is used for validity of the finite error inequality.
