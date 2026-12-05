# BPstar second logarithmic term: independent supporting audit

Agent46 author-team support, 4 December 2026. No canonical manuscript was
changed and this note supplies no separate persistent review vote or original
count. The previously audited weaker combined manuscript remains at
`e8736c69f308d2d93721219c3fc2b0083f57ac72`. After independently reconstructing
the proposed argument, I read the complete literal Section 8 of
`bp-schedule-asymptotics-combined-v2.md`, exact Git blob
**`afcddcaeac31bf5ec77517b1120c7c20d259dced`**.

## Scope and conclusion

This note independently reconstructs the parent's proposed sharper theorem,
with `s_n=|BPstar_n|/n!`, `A=pi^2/12`, and `a=2sqrt(A)=pi/sqrt(3)`:

`log s_n = a sqrt(n) - a sqrt(n) loglog(n)/log(n)
            + O(sqrt(n)/log(n))`.

**Conclusion: no substantive gap found in the pinned sharpened manuscript.**
The audit identified two steps requiring explicit treatment: obtaining the
mean estimate directly and bracketing the chosen mean parameter. Both are
now present in the inspected literal Section 8. The estimates below also
establish them independently. No correction is requested and no finite
enumeration is needed.

## 1. Large-prime factorization is exact at the chosen cutoff

Write `r=1/t`, fix `K>4A`, and put

`y=K r/log(r)`, `T=r log^2(r)`.

For all sufficiently large `r`, `T<y^2`. Hence an integer part `j<=T` has
at most one prime divisor greater than `y`, and that divisor has exponent
one. The groups

`G_p={bp: 1<=b<=T/p}`, for primes `p>y`,

are therefore pairwise disjoint and consist exactly of the nonsmooth allowed
sizes. Indeed `b<=T/p<T/y<y`, so no second large prime can appear in `b`.
This is the condition that permits a product over groups; it would fail at
a larger cutoff permitting two large primes in one part.

Let `Z_sm` be the distinct-part product over the remaining sizes, and put

`Q_p=prod_{b<=T/p}(1+exp(-bp/r))`.

For any chosen subset of parts, its lcm contains precisely the product of
the active large primes, times a small-prime factor. The latter divides

`L_0=prod_{p<=y} p^floor(log(T)/log(p))`.

Thus the truncated reciprocal-lcm generating function lies between

`Z_sm prod_{y<p<=T}(1+(Q_p-1)/p)/L_0`

and the same product without `/L_0`. The factorization neither double counts
a part nor imposes independent divisibility assumptions. Also

`log L_0 <= pi(y) log T = O(r/log r)`.

## 2. Reciprocal-prime precision and group estimates

The required classical estimate can be obtained from elementary Chebyshev
bounds. Writing `Lambda` for the von Mangoldt function, `psi(N)=O(N)` and

`log(N!)=sum_{d<=N} Lambda(d) floor(N/d)`

give `sum_{d<=N} Lambda(d)/d=log N+O(1)`. Terms from prime powers of exponent
at least two have a bounded total, since
`sum_p log(p)/(p(p-1))` converges. Consequently

`B(x)=sum_{p<=x} log(p)/p=log x+O(1)`.

Partial summation shows

`sum_{p<=x}1/p=loglog x+B_0+O(1/log x)`.

The error integral defining `B_0` converges absolutely because its integrand
is `O(1/(u log^2 u))`. In particular, with the specified `y`,

`sum_{y<p<=r}1/p=loglog(r)/log(r)+O(1/log r)`.

Let `delta(r)=loglog(r)/log(r)`. A bounded-variation Riemann-sum estimate gives,
uniformly for `y<p<=r`,

`log Q_p=A r/p+O(1)`.

Truncating at `bp<=T` changes this by at most
`O((r/p) exp(-T/r))`, negligible after summing. The total `O(1)` error over
primes is `O(r/log r)`. For `p>r`, the sum of `log Q_p` is `O(r/log r)`, by
Chebyshev's bound on the intervals `(kr,(k+1)r]` and exponential decay.
Therefore

`log Z_sm=A r-A r delta(r)+O(r/log r)`.

The residual large-prime factors do not alter this second term. Since
`Q_p<=C exp(A r/p)` for `p<=r`,

`sum_{y<p<=r} log(1+(Q_p-1)/p)
 <= C r^(A/K) sum_{y<p<=r}1/p
 = O(r^(A/K) delta(r)) = o(r/log r)`.

For `p>r`, `Q_p-1=O(exp(-p/r))`; summing after division by `p` gives `O(1)`
even with the integer bound instead of the prime bound. Hence the truncated
weighted generating function has logarithm

`A r-A r delta(r)+O(r/log r)`.

Part sizes above `T` multiply its upper bound by at most
`prod_{j>T}(1+exp(-j/r))`, whose logarithm is
`O(r exp(-log^2 r))`. This tail is negligible.

## 3. Repeated multiplicities contribute only a constant factor

Let `D(t)` denote the full distinct-part reciprocal-lcm generating function
and `F(t)=sum_n s_n exp(-tn)` the generating function with all multiplicities.
Specify the repeated lengths `J`, their multiplicities `m_j>=2`, and their
weight `v=prod_j(m_j!)^(-j)`. The remaining singly occurring lengths form a
set `R` disjoint from `J`. Since

`lcm(J union R)>=lcm(R)` and `exp(-t sum_j jm_j)<=1`,

the contribution for a fixed repeated configuration is at most `v D(t)`.
Dropping the disjointness restriction only enlarges that bound. The previously
proved finite constant `M=prod_j(1+sum_{m>=2}(m!)^(-j))` therefore gives

`D(t)<=F(t)<=M D(t)`.

This comparison is valid also for the empty support, using lcm(empty)=1.
Thus `log F(t)` has the same two terms as `log D(t)`; no hidden dependence
on `n` or `r` arises from repeated lengths.

## 4. Coefficient upper bound and the factor of two

Choose `r_0=sqrt(n/A)`. Positivity alone gives

`log s_n <= n/r_0+log F(1/r_0)
          =2A r_0-A r_0 delta(r_0)+O(r_0/log r_0)`.

Since

`delta(r_0)=2 loglog(n)/log(n)+O(1/log n)`,

the correction is exactly
`-a sqrt(n) loglog(n)/log(n)`, not half that amount. No Tauberian inference
from a generating-function equivalent is being used for this upper bound.

## 5. Lower bound: direct moments with fixed cutoffs

For the coefficient lower bound, fix `y_0=K r_0/log(r_0)` and
`T_0=r_0 log^2(r_0)` before varying `r`. Use the same smooth subset of part
sizes throughout. All estimates below are uniform for `r/r_0` in a fixed
compact interval around one. In particular,

`sum_{y_0<p<=r}1/p=delta_0+O(1/log r_0)`,

where `delta_0=loglog(r_0)/log(r_0)`.

The mean must be estimated directly, rather than by differentiating an
unspecified error term in log partition function. For a prime group,

`sum_{b<=T_0/p} bp/(exp(bp/r)+1)=A r^2/p+O(r)`

uniformly for `y_0<p<=r`. This follows by applying the Riemann-sum estimate
to `f(u)=u/(exp(u)+1)` and multiplying by `r`. Summing the errors over primes
costs `O(r_0^2/log r_0)`. The groups above `r` have that same total upper
order; the truncation tail is exponentially smaller. Thus the smooth model
satisfies

`log Z=A r(1-delta_0)+O(r_0/log r_0)`,
`mu=A r^2(1-delta_0)+O(r_0^2/log r_0)`,
`Var(M)=O(r_0^3)`.

The error estimates are uniform with the fixed cutoffs. The variance bound
comes from the unrestricted Bernoulli sum, so it requires no differentiated
asymptotic either.

## 6. Selecting the mean and completing partitions

Put `alpha=7/8`. For a sufficiently large fixed constant `C_1`, the two
parameters

`r_-=r_0(1+delta_0/2-C_1/log r_0)` and
`r_+=r_0(1+delta_0/2+C_1/log r_0)`

give mean values below and above `n-5n^alpha`. This follows from the uniform
mean estimate, `delta_0^2=o(1/log r_0)`, and
`n^alpha=o(n/log r_0)`. The mean is continuous and strictly increasing in `r`
for the fixed finite allowed set. Therefore an exact parameter exists with

`mu=n-5n^alpha`, `r=r_0(1+delta_0/2+O(1/log r_0))`.

The literal manuscript first uses the coarser bracket
`[r_0,r_0(1+delta_0)]` and then derives this sharper location. That is valid
as well: the endpoint mean deviations are of order `n delta_0`, which
dominates both `n/log n` and `n^alpha`. Its subsequent square-root expansion
uses exactly the error comparisons stated above.

The window `|M-mu|<=n^alpha` has probability at least one half eventually,
since the variance divided by its squared radius is `O(n^(-1/4))`. The number
of subsets in it is at least `(Z/2) exp((mu-n^alpha)/r)`. Expanding at the
chosen `r`, its logarithm is at least

`2A r_0-A r_0 delta_0-O(r_0/log r_0)`.

Terms of size `r_0 delta_0^2` and `n^alpha/r_0` are within the stated error.
Append `d=n-m` to each such subset. Then `4n^alpha<=d<=6n^alpha`, so `d>T_0`
eventually. It is the unique part greater than `T_0`, proving injectivity.
Every other part divides the fixed `L_0`, and the completed profile has lcm
at most `nL_0`. Its contribution to `s_n` is at least `1/(nL_0)`.

The logarithmic cost `log n+log L_0=O(r_0/log r_0)` fits inside the residual
term. This supplies the matching coefficient lower bound and establishes
the proposed sharp second term. In particular, the lower bound is not being
inferred merely from the generating-function estimate.

## Validation boundaries

No finite census can establish this asymptotic, and none was repeated. The
argument uses the classical prime and partition estimates with their needed
uniform errors made explicit. The previously audited weaker theorem remains
valid independently of this refinement. This note does not determine the
coefficient of the subsequent `sqrt(n)/log(n)` term or a multiplicative
asymptotic equivalent.
