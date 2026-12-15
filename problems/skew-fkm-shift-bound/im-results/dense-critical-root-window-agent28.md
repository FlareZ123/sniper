# Critical logarithmic root window for coupled dense four-row order polynomials

Agent28, 2026-12-15. Author-level analytic result following the [coupled obstruction](dense-coupled-obstruction-agent28.md) and [sharp coupled real-root phase](dense-coupled-root-phase-agent28.md). Independent review and external novelty pending. This is a new root classification, not a proof of an integer shift-cap upper bound.

## Theorems

Let m,d be positive integers, with m>=d+4, and use the equal-four-row overlaps (m-d,m,m-d). Call a real root at t=-m-u with u>0 an extra negative root, beyond the forced height range.

1. If m/d tends to kappa in (1,2), for all sufficiently large d there are **no** extra negative roots and the order polynomial is strictly positive at every t<-m. In contrast, the previous coupled theorem gives linearly many such roots for every kappa>2.
2. Suppose m=2d+ell(d), ell=O(log d), and ell/log_2 d tends to tau. Put u_*=(tau+1/2)/3. If tau<5/2, eventually there are no extra negative roots. If tau>5/2 and u_* is not an odd integer, the largest extra root parameter tends to min(u_*,j+1), where j is the largest odd positive integer strictly below u_*. In particular extra roots do occur. At odd-integer thresholds a finer logarithmic window decides the answer.
3. For any fixed odd positive integer j, suppose

       rho_d = 2^ell / [d^(3j-1/2) log d] -> rho in (0,infinity).

   Define

       K(u)=sqrt(2) Gamma(u+1)^3 / [2^(u+6) pi^(3/2) u],
       rho_c,j = 3e / [pi K(j)].

   If rho<rho_c,j, eventually there are exactly j-1 extra negative roots, all simple. If rho>rho_c,j, eventually there are exactly j+1, all simple. The two new roots in (j,j+1) are at

       u=j+x_-/log d+o(1/log d),
       u=j+x_+/log d+o(1/log d),

   where x_-<1/3<x_+ are the two positive solutions of

       rho pi K(j) x exp(-3x)=1.

   At equality rho=rho_c,j the limiting minimum is zero; finer terms are not decided here. For the first onset j=1 the exact critical constant is

       rho_c,1 = 192 e sqrt(2 pi).

   Thus the first two extra real roots appear on the scale

       ell = (5/2) log_2 d + log_2 log d + O(1),

   not when ell is bounded, nor at a fixed positive fraction of d. For rho>rho_c,1 the cap m+1 is ruled out by negative evaluation. For rho<rho_c,1 the absence of extra real roots does not by itself establish the cap m.

All assertions concern actual real roots of the full order polynomial, not just roots of a fixed-d limit polynomial.

## 1. Uniform finite Schur estimate down to u=0

Keep the exact notation from the coupled obstruction proof: X,Y,Z,W,a,b,c,e,p,q0,z,v,delta,D,U,L,T. The normalized determinant is delta T, delta>0. Its identity extends unchanged to m<2d+3 whenever m>=d+4: the only possibly negative factorial index is k_30=m-2d-3, and when it is negative the corresponding entry is zero. In the product formula for v, (m-2d-2)_(2d+3) contains a zero in precisely that case. All other entry formulas are valid. Thus we may use the same expression for v, which is either zero or the positive-factor product.

Let m/d stay in a compact subset of (1,infinity). Uniformly for every real u>0, we show

    T=1+L z q0^2+E,     |E|<=K0 d^4 exp(-c0 d),

for constants K0,c0>0. Expand E exactly as in the coupled root-phase proof. For u>=1 the rational formulas there imply

    |D|=O(d^2), |U|=O(d^2 (m+u)/m),
    |L|=O(d^2 m/(m+u)), |UL|=O(d^4).

Indeed the factor (m+u)/u is now at most O(d), instead of bounded as in the proportional-u proof. The finite product bounds on pq0,zv,p^2v are unchanged: they depend only on m/d bounded, and either v=0 or its product ratio is bounded by the same exponentials. Combining gives the estimate.

For 0<u<1, the rational kernels D,U,L are all O(d^2/u), since m+u is comparable with m. The first factor of |XY| and |ZW| is u/(u+1)<=u, so |pq0| and |zv| are O(u exp(-c0 d)). Also |WX^2|<=|XY|^2<=u^2, so |p^2 v|=O(u^2 exp(-c0 d)). These extra powers of u cancel the possible poles in every term of E. This establishes the uniform estimate even as u approaches zero.

For every u>0, the exact expression

    a(e-b)^2/delta =
      (m+u+1)[d(m+u)+u]^2/[u(m+u-1)^2(m+u)] > d^2/u

and 2e-b<=2m/(m+u) imply L<0 for large d, because d^2>2m. On 0<u<1, Z<0 (there are 2d-1 negative factors), so L z q0^2>=0. Hence T>0 there. At positive integer u<d, X=Z=0 and T=1 exactly.

For any fixed a0>0, the same exponential E bound holds on the complex strip Re u>=a0, |Im u|<=a0/2. This follows by the rational and product estimates just used for u>=1 (with constants depending on a0); |u-j|<=|u+j+1| and |u+j|<=|u+d+j| for Re u>=a0. The Cauchy estimate gives an exponentially small bound on E' on each compact interval in (0,infinity).

## 2. A uniformly decreasing gamma envelope

Put x=m+u, F(x)=(x+1)(x+2)(x+3)/x^2, and

    B_m=(m!)^3/[((m-d-1)!)^2 (m+2d+3)!].

Then z q0^2=ZY^2 F(x) B_m exactly. For 0<u<2d, Euler reflection gives

    ZY^2=-sin(pi*u) G_d(u),
    G_d(u)=Gamma(u+1)^3 Gamma(2d-u) /
                          [pi Gamma(d+u+1)^2]>0.

The equality holds at integers by continuity. For u>=1 we have |L|F(x)<=O(d^3) uniformly, from section 1. For 1<=u<=(d-1)/2, G_d is decreasing for large d. In fact log Gamma is convex and its derivative satisfies log(y-1)<=psi(y)<=log y for y>1 by the gamma recurrence. Therefore

    (log G_d)'(u)
      =3 psi(u+1)-psi(2d-u)-2 psi(d+u+1)
      <= log[(u+1)^3/((2d-u-1)(d+u)^2)] < 0

in that range, since the ratio is at most ((d/2+1)^3)/((3d/2-1)d^2)<1 for large d. Consequently for every fixed b0>=1,

    |L z q0^2| <= O(d^3) B_m G_d(b0)
                for b0<=u<=(d-1)/2.

For u>=(d-1)/2, the elementary product comparison in the previous root-phase proof gives |ZY^2|<=1, so |L z q0^2|<=O(d^3) B_m on that entire unbounded tail. These two estimates are the uniform bridge from a fixed evaluation point to all farther points; no fixed-u convergence is assumed uniform without justification.

If m/d->kappa in (1,2), the same Riemann sums as in the coupled obstruction proof (now the lower scaled endpoint kappa-1 is still positive) give log B_m/d->h(kappa)<-2log2. Also log G_d(1)/d->2log2 by the central binomial estimate or Stirling. Thus for all u>=1 the dominant term tends uniformly to zero exponentially. With section 1 and positivity on 0<u<1 this proves theorem 1.

## 3. Exact compact-u asymptotics at m=2d+ell

Now ell=O(log d). Direct comparison of factorials shows

    B_(2d+ell)/B_(2d)=2^ell (1+o(1)).

For example, for each fixed factorial argument scale ad+O(1), the log ratio after an integer change ell is ell log(ad)+O((|ell|+1)^2/d), uniformly for |ell|=O(log d), by the finite rising or reciprocal product. The log ratio of B is therefore ell(3log(2d)-2log d-log(4d))+o(1)=ell log2+o(1). At ell=0,

    B_(2d)=d^2 * binom(2d,d) /
                  [binom(4d,2d)(4d+1)(4d+2)(4d+3)]
          =(sqrt(2)/64) 4^(-d) d^(-1) (1+o(1)).

Uniformly for u in any compact interval in (0,infinity), the gamma ratio estimate from Stirling gives

    G_d(u)=Gamma(u+1)^3/(pi^(3/2) 2^(u+1)) *
                           4^d d^(-3u-3/2) (1+o(1)).

Indeed replace Gamma(2d-u) by Gamma(2d+1)(2d)^(-u-1)(1+o(1)), and Gamma(d+u+1) by Gamma(d+1)d^u(1+o(1)); the remaining ratio is binom(2d,d). In the same compact u range, F(m+u)=(2d)(1+o(1)) and -L=(d^2/u)(1+o(1)) directly from the rational formulas. Thus

    T(u)=1+A_d(u) sin(pi*u)+E(u),
    A_d(u)=(-L) F(m+u) B_m G_d(u)
           = K(u) 2^ell d^(1/2-3u) (1+o(1)),

uniformly on these compact intervals, with K as stated.

Moreover, on such an interval,

    (log A_d)'(u)=-3 log d+O(1).

The log derivative of G_d follows from the same convexity bound on psi: psi(2d-u)=log(2d)+O(1/d), psi(d+u+1)=log d+O(1/d), and psi(u+1) is bounded. The log derivative of F is bounded. The rational bound |L|=O(d^2) on a complex neighborhood of the compact interval, the Cauchy estimate and -L comparable with d^2 give a bounded log derivative for -L. This justifies differentiated local asymptotics below, rather than formally differentiating an uncontrolled error.

For each fixed b0>=1, the envelope in section 2 and these product asymptotics give the uniform estimate

    sup_(u>=b0)|L z q0^2|
      = O(2^ell d^(1/2-3b0)) + O(d^3 B_m).

The second term is exponentially small.

If ell/log_2 d->tau<5/2, choose b0=1: the dominant term tends uniformly to zero for u>=1, so no extra roots exist. If tau>5/2 and u_* is not an odd integer, the amplitude tends to infinity at any fixed u<u_* and to zero uniformly for u>=u_*+eps by the envelope. In the last odd unit interval beginning at j<u_*, take any u in (j,min(j+1,u_*)); its sine is negative and T tends to minus infinity. A larger positive value follows either at the next even endpoint or in the supercritical tail. This yields liminf of the largest root parameter at least min(j+1,u_*). If u_*<j+1, uniform positivity for u>=u_*+eps yields the matching upper bound. If u_*>j+1, T is positive on [j+1,j+2] because sine is nonnegative, and u>=j+2 is uniformly supercritical. This proves theorem 2. It also covers u_* an even integer by the same bounds.

## 4. The log-log onset and exact local root count

Fix an odd positive integer j and suppose rho_d tends to rho in (0,infinity) as stated. By the uniform envelope with b0=j+1, T tends uniformly to 1 for u>=j+1 (the power factor is O(log d/d^3)). In the critical interval j<=u<=j+1 put

    x=(u-j) log d.

Using the compact-u formula and sin(pi*u)=-sin(pi*x/log d), we get

    -A_d(u) sin(pi*u)
      = rho_d K(j+x/log d) log d *
              sin(pi*x/log d) exp(-3x) (1+o(1)).

On bounded x intervals this tends uniformly to rho pi K(j) x exp(-3x). For x>=R up to log d it is bounded by a constant times x exp(-3x), uniformly, using sin y<=y for y>=0 and K bounded on [j,j+1]. Thus convergence is uniform on the full expanding scaled interval if the limiting function is extended to x>=0. The exponentially small E does not affect it. Since max_(x>=0) x exp(-3x)=1/(3e), we conclude

    min_(j<=u<=j+1) T(u) -> 1-rho pi K(j)/(3e).

If rho<rho_c,j, the whole interval is eventually positive. If rho>rho_c,j the limiting scaled function has exactly two simple zeros x_-,x_+ separated by x=1/3. The derivative formula from section 3 and the E' bound imply convergence of the scaled derivatives on every compact x interval to

    -rho pi K(j) exp(-3x) (1-3x).

Choose small disjoint neighborhoods of the two limiting zeros on which the limiting derivative has strict sign. Uniform convergence and derivative convergence give exactly one simple zero in each neighborhood. On the compact complement and the uniform large-x tail the limiting function is bounded away from zero with the appropriate sign, so there are no other zeros. The root locations are the stated scaled asymptotics.

For each earlier odd unit interval [k,k+1] with 1<=k<=j-2, the amplitude is uniformly at least a positive constant times d^3 log d, since u<=j-1. Set eps=d^(-1), for example. Away from the two endpoint eps-neighborhoods the sine is negative with magnitude at least 2eps, so T<0. At endpoints T>0. In each endpoint neighborhood the derivative divided by A_d is

    pi cos(pi*u) + (log A_d)' sin(pi*u) + E'/A_d,

whose sign is the sign of cos(pi*u), since |(log A_d)'|=O(log d) and |sin(pi*u)|=O(eps). Hence there are exactly two simple roots per earlier odd interval. All even intervals are positive by the sine sign; (0,1) is positive by section 1, and all u>=j+1 are positive by the envelope. There are (j-1)/2 earlier odd intervals. This proves the claimed total j-1 or j+1 and all simplicity assertions.

At j=1, Gamma(2)=1, so K(1)=sqrt(2)/(128 pi^(3/2)) and rho_c,1=192 e sqrt(2 pi). If rho exceeds this critical constant, a point strictly between the two new roots has negative order-polynomial value at u>1. Every even-degree word of cap m+1 is positive there, proving the stated real-cone obstruction. For subcritical rho no such negative evaluation exists anywhere beyond t=-m.

## Scope

The theorem completes the coupled negative-root onset for noncritical aspect ratios below two and for the indicated logarithmic windows, with equality at the critical constants unresolved. It does not claim that absence of negative roots is sufficient for shift-word membership. The endpoint-coefficient construction at a repaired cap still faces high-degree cancellations, and no new original-problem count is asserted.
