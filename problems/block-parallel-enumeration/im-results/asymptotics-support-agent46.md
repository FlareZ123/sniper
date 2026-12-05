# BPstar third logarithmic coefficient: independent supporting audit

Agent46 author-team support, 4 December 2026. No canonical manuscript was
changed, no independent persistent vote is added, and no original count is
asserted.

## Accepted scope and exact version

I independently derived the proposed coefficient before reading the completed
Section 8 of `bp-schedule-asymptotics-combined-v3.md`, exact Git blob
**`4f8a70a96430c83cee6636e02d89baeaed141cc9`**.

**Conclusion: no substantive gap found in this exact Section 8. No correction
is requested and no mathematical obligation remains rejected.** The accepted
v2 manuscript remains separately pinned at
`afcddcaeac31bf5ec77517b1120c7c20d259dced`.

For every fixed `theta>0`, the audited result is

`log s_n^(theta) = gamma sqrt(n)
 - gamma sqrt(n) loglog(n)/log(n)
 + c_theta sqrt(n)/log(n) + o(sqrt(n)/log(n))`,

where `A=pi^2/12`, `gamma=2sqrt(A)`, and

`c_theta=gamma [log(2A/theta)-1-eta'(2)/A]`.

The audit concerns the analytic coefficient, not an independent certification
of its printed decimal digits. The theorem is for fixed positive theta;
its remainder is not asserted uniform as theta approaches zero.

## 1. Exact prime groups and the necessary smaller cutoff

With `r=1/t`, `ell=log r`, `T=r ell^2`, and `z=2sqrt(T)`, each retained part
has at most one prime factor greater than `z`, to exponent one. Hence its
large-prime group is unique. The small-prime portion of every lcm divides
`L_z=prod_{p<=z}p^floor(log T/log p)`, whose logarithm is
`O(sqrt(r) log r)=o(r/ell)`.

This gives the exact upper/lower group-product bounds in (38). It is crucial
that the small cutoff is `z`, not the later transition size `p_0`: ignoring
the latter's small-prime lcm cost would lose a contribution at the very scale
being computed. The manuscript keeps these two roles separate.

The constant-factor comparison between the full multiplicity generating
function and its distinct-part version remains valid for every theta>0.
Deleting repeated lengths decreases the lcm; their factorial weights sum to
the same finite `M`. The bound is independent of `r`.

The replacement of truncated group logarithms by
`f(p/r)=sum_{b>=1}log(1+exp(-bp/r))` also checks out. Each omitted term has
`j>T` and a prime divisor of `j`; there are at most `log(j)/log 2` such
divisors. Therefore all replacement tails together are bounded by
`O(sum_{j>T}log(j) exp(-j/r))=o(1)`. The loss function has derivative in
`[0,1]`, so this bound passes through it without amplification.

## 2. Soft minimum: every exterior range is negligible

Let `v=f(p/r)`, `b=theta log p`, and
`L_p(v)=v-log(1+(exp(v)-1)/p^theta)`. An exact rearrangement gives

`0 <= min(v,b)-L_p(v)
   = log(1+exp(-|v-b|)-exp(-max(v,b)))
   <= exp(-|v-b|)`.

Set `p_0=Ar/(theta ell)`. The band `[p_0/2,2p_0]` contains
`O(r/ell^2)` primes, so even a constant bound on each error suffices there.
Below the band, `v-b>=theta ell-O(1)`, and the errors total `o(r/ell)`.
Between `2p_0` and `r`, the gap in the other direction is at least
`(theta/2)ell-theta log ell-O(1)`, giving the displayed
`O(r^(1-theta/2) ell^(theta-1))=o(r/ell)` bound. Above `r`, the sharper
error `O(exp(-p/r)/p^theta)` sums to `O(r^(1-theta)/ell)`.

All these comparisons hold for every fixed positive theta, including theta
less than one. They do not require a fixed numerical lower bound on theta.

The actual crossing is within relative `O(log ell/ell)` of `p_0`.
On the intervening primes the two branches differ by at most `O(log ell)`;
there are at most `O(r/ell^2)` such primes. Replacing the crossing by `p_0`
therefore costs `o(r/ell)`. The total loss becomes

`theta vartheta(p_0) + sum_{p>p_0} f(p/r) + o(r/ell)`.

The omitted primes below `z` have total cost `o(r/ell)`.

## 3. Weighted prime summation and the finite-part constant

The required error order is stronger than the Chebyshev bound used in the
earlier theorem. I directly opened the cited
[Rosser--Schoenfeld primary paper](https://denisevellachemla.eu/Rosser-Schoenfeld-1962.pdf)
and checked that Theorems 1 and 4 supply estimates sufficient for
`pi(x)=Li(x)+O(x/log^2 x)` and
`vartheta(x)=x+O(x/log x)`. The v3 manuscript explicitly states this input.

For `y ell/r` in a fixed positive compact interval, partial summation against
`E(x)=pi(x)-Li(x)` has boundary error `O(r/ell^2)` and integrated error
`O(r log ell/ell^2)`. The latter follows from
`u|f'(u)|=O(1/u)` near zero and exponential decay away from zero. These errors
are uniformly `o(r/ell)` at the moving lower cutoff.

Replacing the density `1/log(ru)` by `1/ell` contributes at most
`O(r(log ell)^2/ell^2)=o(r/ell)`. Thus

`sum_{p>y}f(p/r)
 = (r/ell)[A log(r/y)+eta'(2)]+o(r/ell)`.

The constant was independently reconstructed as follows. Put
`g(v)=log(1+exp(-v))`. Positive interchange gives

`integral_epsilon^infty f(u)du
 = integral_epsilon^infty g(v) H_floor(v/epsilon) dv`.

Using `H_N=log N+gamma_E+O(1/N)`, the finite part is
`gamma_E A+integral_0^infty g(v)log(v)dv`.
The Mellin integral of `g` is `Gamma(s)eta(s+1)` for real s near one, with
absolute convergence also sufficient for differentiation. Its derivative at
one is `-gamma_E A+eta'(2)`. Euler's constants cancel, leaving **eta'(2)**
with the positive sign in the loss term. In particular,
`eta'(2)=A log 2+zeta'(2)/2`.

Retaining the full function `f` is essential. An `O(1)` error per prime,
adequate for v2, would sum to the scale of the third term and could change
this coefficient. The inspected v3 does not make that simplification.

Since `theta vartheta(p_0)=Ar/ell+o(r/ell)`, the resulting generating-function
estimate is

`log H_theta(1/r)
 = Ar-(r/ell)[A log ell + A(1-log(A/theta))+eta'(2)]
   +o(r/ell)`.

This matches (43) and fixes every sign in the proposed constant.

## 4. Lower bound: exact lcm cost and uniform choice of parameter

Fix `r_0=sqrt(n/A)`, `ell_0=log r_0`,
`y=Ar_0/(theta ell_0)`, and `T=r_0 ell_0^2`. For the smooth allowed parts,

`log L_0=vartheta(y)+O(sqrt(T)log T)
        =y+o(r_0/ell_0)`.

The error for higher prime powers is sufficiently small, since
`sqrt(T)log T=O(sqrt(r_0)ell_0^2)=o(r_0/ell_0)`. Therefore their lcm cost
is **exactly** `theta log L_0=Ar_0/ell_0+o(r_0/ell_0)` at the required scale.
This is the source of the `-1` in the final coefficient.

The direct mean estimate can be made uniform on the fixed interval
`r in [r_0/2,2r_0]`, not merely on a shrinking interval with a previously
chosen width. On that interval, the displayed prime-loss sum is
`O(r_0^2 delta_0)`, with a constant fixed in advance. Thus a sufficiently
large `C_1` may subsequently be chosen in the two-sided bracket
`r_0(1+/-C_1 delta_0)` without circular dependence. This follows directly
from the manuscript's estimates and was explicitly confirmed by its author.

Continuity and strict monotonicity of the finite smooth mean supply
`mu=n-5n^(7/8)` at `r/r_0=1+O(delta_0)`. The direct variance bound gives
the central window positive probability. Appending `d=n-m` puts a unique
part above `T`, proving injectivity into exact-size partitions. The extra
cost `theta log n`, and the Boltzmann window penalty `O(n^(3/8))`, are both
`o(r_0/ell_0)`.

The sharp prime-sum estimate remains uniform with these fixed cutoffs:
`y log(r)/r` stays in a positive compact interval. Replacing `r` by `r_0`
in its loss changes that loss by
`O(r_0 delta_0^2)=o(r_0/ell_0)`. Also

`Ar+n/r=2sqrt(An)+O(r_0 delta_0^2)`.

Thus the constructed coefficient lower bound matches the generating-function
upper bound through all three claimed scales. No Tauberian shortcut or local
limit theorem is required.

## 5. Conversion and remaining scope

Writing `kappa_theta=A(1-log(A/theta))+eta'(2)`, the matched bounds are

`2sqrt(An)-(r_0/ell_0)[A log ell_0+kappa_theta]+o(r_0/ell_0)`.

Here `log ell_0/ell_0=2(loglog n-log 2)/log n+o(1/log n)` and
`1/ell_0=2/log n+o(1/log n)`. Therefore

`c_theta=gamma log 2-2 kappa_theta/sqrt(A)
        =gamma[log(2A/theta)-1-eta'(2)/A]`.

The theta=1 quotient-ratio consequences follow, because the logarithmic
prefactors in the earlier BP0 and raw asymptotics are negligible at this
scale. The manuscript correctly stops short of a multiplicative asymptotic
equivalent: an unbounded smaller logarithmic remainder is still possible.

No numerical census was rerun. The accepted v2 result remains independently
available; this note adds an analytical audit of the explicitly pinned v3
refinement without changing that earlier artifact.
