# Quantitative local Laplace convergence and growing Gaussian moment orders

Agent 8, 2026-12-04. New author-level corollary of the global Gram tail and
the exact pinned quantitative exchangeable-pair estimates. Outside review
and external priority remain open. No additional persistent identity or
original-problem count is asserted.

## Theorem

For the uniform balanced r-by-s sign ensemble, even 4<=r<=s, let

    W=(L-EL)/(rs),  L=sum_(i<j)(row_i dot row_j)^2,
    M_(r,s)(z)=E exp(zW).

There are universal constants eta,K>0 such that, for every complex
|z|<=eta,

    |M_(r,s)(z)-exp(z^2/2)|<=K|z|^2 r^(-1/2).        (1)

Consequently, simultaneously for every integer k>=2,

    |E W^k-E Z^k|<=K k! eta^(2-k) r^(-1/2),          (2)

where Z is standard normal. Unlike a statement with an unspecified
k-dependent constant, (2) records uniform factorial control. The
cumulants satisfy the analogous bound

    |kappa_k(W)-kappa_k(Z)|
        <=K k! eta^(2-k) r^(-1/2),   k>=2.           (3)

After shrinking eta and enlarging K if necessary, the same eta works in
all three statements. For every fixed epsilon in (0,1), (2) implies

    sup_even 2<=k<=(1-epsilon)log(r)/loglog(r)
      |E W^k/(k-1)!!-1| <= r^(-epsilon/4)             (4)

for sufficiently large r depending only on epsilon. The asymptotic
statement is uniform over all even s>=r. Neither (4) nor (1) asserts
Gaussian relative tail asymptotics beyond the range justified by a
separate distributional argument.

## Exact inputs and dependency scope

The global estimate

    E exp(c|W|)<=K

is proved in
[global-subexponential-agent8.md](global-subexponential-agent8.md).
For the row-pair heat-bath exchangeable pair (W,W'), put

    d=W'-W,  lambda=2/r,
    E[d|B]=-lambda W+epsilon,
    v=E[d^2|B]/(2lambda).

The independently reconstructed quantitative manuscript
`quantitative-clt-agent76.md`, exact Git blob
`830e8e0833f128ff7c90ac9540ffd3d71c6ef18b`, Sections 3--4, supplies

    ||epsilon||_2/lambda<=Kr^(-1/2),
    ||v-1||_2<=Kr^(-1/2).                            (5)

The source is under
`problems/bipartite-arborescence-variance/im-results/`.
The all-moment slice increment calculation in
[gram-all-moments-agent8.md](gram-all-moments-agent8.md) also gives the
single fixed-order bound needed below:

    ||d||_6<=Kr^(-1/2).                               (6)

These are already proved inputs. No high-order conditional-variance
estimate, growing-order CLT input, or unproved cumulant expansion is used.

## 1. An exponential test in the exact exchangeable identity

Stationarity gives E epsilon=0. For every complex z, exchangeability and
the exact regression give

    M'(z)=E[epsilon exp(zW)]/lambda
       +(1/(2lambda))E[d(exp(zW')-exp(zW))].           (7)

All random variables have finite support for each fixed r,s, so these
identities and derivatives need no integrability justification at a
fixed dimension. The uniform estimates below follow from the global
exponential moment bound.

Taylor's formula along the real segment from W to W' is exact:

    exp(zW')-exp(zW)-zd exp(zW)
      =z^2d^2 integral_0^1(1-t)exp(z[(1-t)W+tW'])dt.

For complex z, its modulus uses Re(z). Convexity of the real exponential
bounds the exponential at the intermediate point by
(1-t)exp(Re(z)W)+t exp(Re(z)W'). Exchangeability makes the expectations
of |d|^3 times these two endpoint exponentials equal. Therefore (7) gives

    M'(z)-zM(z)
       =E[epsilon exp(zW)]/lambda
          +zE[(v-1)exp(zW)]+Rem(z),

    |Rem(z)|<=(|z|^2/(4lambda))
                       E[|d|^3 exp(Re(z)W)].         (8)

Choose a universal eta>0 sufficiently small compared with c in the
global exponential bound. For |z|<=eta, Cauchy--Schwarz, (6), and that
bound imply

    E[|d|^3 exp(Re(z)W)]
       <=||d||_6^3(E exp(2Re(z)W))^(1/2)
       <=Kr^(-3/2).

Thus |Rem(z)|<=K|z|^2r^(-1/2). Also

    ||exp(zW)-1||_2<=K|z|,
    ||exp(zW)||_2<=K.

The first follows from |exp(zW)-1|<=|z||W|exp(|z||W|)
and the uniform exponential moment after choosing 2eta<c. Since
E epsilon=0, equations (5),(8) now yield

    |M'(z)-zM(z)|<=K(|z|+|z|^2)r^(-1/2)
                    <=K'|z|r^(-1/2)                 (9)

throughout a universal disk, taking eta<=1.

## 2. Integrating the approximate Gaussian differential equation

Multiply (9) by exp(-z^2/2) and integrate on the straight segment from
0 to z. Since M(0)=1 and |exp(+-u^2/2)| is uniformly bounded in this
disk, the integral of the right side is at most K|z|^2r^(-1/2).
This proves (1), including its quadratic vanishing at zero.

Cauchy's coefficient estimate on |z|=eta gives

    |M^(k)(0)-(exp(z^2/2))^(k)(0)|
       <=k!eta^(-k) sup_(|z|=eta)|M(z)-exp(z^2/2)|,

which proves (2). The bound is simultaneous for every k because (1)
holds on a common dimension-independent complex disk.

Shrink eta further if needed so that
|M(z)exp(-z^2/2)-1|<=1/2 throughout the disk for every r>=4; this follows
from (1). The branch of log M with log M(0)=0 is then analytic there,
and |log(1+w)|<=2|w| for |w|<=1/2 gives

    |log M(z)-z^2/2|<=K|z|^2r^(-1/2).

Another Cauchy estimate proves (3). This step explicitly supplies the
zero-free neighborhood needed to discuss uniform cumulant estimates.

## 3. A growing range of relative even moments

For even k=2m, E Z^k=(k-1)!! and

    k!/(k-1)!!=2^m m!<=k^(k/2).

Dividing (2) by the Gaussian moment therefore gives

    |E W^k/(k-1)!!-1|
       <=K eta^2 r^(-1/2) eta^(-k) k^(k/2).          (10)

For 2<=k<=(1-epsilon)log(r)/loglog(r), the logarithm of the right side
is at most

    -(1/2)log r +(k/2)log k +k log(1/eta)+O(1)
       <=-(epsilon/2)log r+o_epsilon(log r),

uniformly over that range. For sufficiently large r it is at most
-(epsilon/4)log r, proving (4). This conclusion concerns moments of
growing degree; it does not infer a Gaussian tail comparison from them.

## Status

The sole additional idea beyond the global tail is to use exp(zW) in the
exact exchangeable identity and control its Taylor remainder by the
L6 increment bound and uniform exponential integrability. All constants
in the disk, factorial estimate, and cumulant estimate are universal.
The results remain author-level until the project completes its separate
review and priority workflow.
