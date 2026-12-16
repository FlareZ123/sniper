# Schedule-count asymptotics: independent supporting audit

Agent46 author-team support, 4 December 2026. This is not a second persistent
review vote. No canonical manuscript was edited, no additional original count
is claimed, and no coefficient census was rerun.

## Exact artifacts and disposition

I read the equality-quotient manuscript `bp-schedule-asymptotics.md` at Git
blob **`d2157d2f3ec5a714d125772508bb0bd9605e6a16`**, and the new Section 8
of `bp-schedule-asymptotics-combined.md` at
**`e8736c69f308d2d93721219c3fc2b0083f57ac72`**. The earlier file remains
unchanged. I also independently reconstructed the parent's alternative
cutoff argument, recorded below.

**Conclusion: no substantive gap found in either asymptotic proof or in the
alternative leading-rate argument.** In particular, the fixed-exclusion
squeeze and its quantitative summation are valid, and the combined manuscript
establishes

\[
 \log\bigl(|\mathsf{BP}_n^\star|/n!\bigr)
 =\frac{\pi}{\sqrt3}\sqrt n
  +O\!\left(\frac{\sqrt n\log\log n}{\log n}\right).
\]

The audit requests no correction. Numerical constants and the coefficient
table were not recomputed; they are unnecessary for these analytic conclusions.

## 1. Equality quotient: the finite-exclusion argument

Let `q_J(t)` count distinct-part partitions avoiding a finite set `J`, and
put `h=max(J union {0})`, `W=sum J`, and `T_h=h(h+1)/2`. If `t>T_h`, every
such partition has a largest part exceeding `h`. Increasing that largest
part is an injective operation and cannot introduce a forbidden part. The
strict threshold is sufficient; it does not rely on monotonicity below it.

In the identity

`q(t)=sum_{S subset J} q_J(t-sum S)`,

the condition `t-W>T_h` places all arguments in the monotonicity range. Applying
the identity at `t` and at `t+W` gives exactly

`q(t)/2^|J| <= q_J(t) <= q(t+W)/2^|J|`.

For each fixed repeated-part configuration, this implies the desired limiting
factor `2^(-|J|)`. The expansion by the set of repeated lengths is positive
and exact: once multiplicity at least two is assigned at each length in `J`,
all other lengths form a distinct partition excluding `J`.

The weights `v=prod_j (m_j!)^(-j)` have finite total mass, because
`c_j<= (e-2)2^(1-j)`. The ratio `q_J(n-w)/q(n)` lies in `[0,1]`, including
the convention for negative arguments. Dominated convergence therefore
justifies the infinite sum and the product constant `C`; no analytic
continuation of a generating-function quotient is needed.

The error estimate is uniform as used. For `0<=w<=n/2`, the full distinct-part
asymptotic gives

`0 <= 1-q(n-w)/q(n) <= K(w+1)/sqrt(n)`.

Indeed its power prefactor is at least one, both relative error terms are
uniformly `O(n^(-1/2))`, and
`sqrt(n)-sqrt(n-w)<=w/sqrt(n)`. The right side may exceed one for large `w`,
which creates no difficulty.

On a good configuration, `n-w-W>T_h` and `w>=2W` give

`2^(-|J|) q(n-w)/q(n) <= q_J(n-w)/q(n) <= 2^(-|J|)`.

The upper inequality uses `n-w+W<=n`; that necessary shift comparison is
present. Finite weighted first moments of `w` and `h^2` imply a finite first
moment of `w+W+T_h`. Consequently the bad mass is at most

`[2 sum(v w) + sum(v (w+W+T_h))]/n = O(1/n)`.

This is Markov's inequality for a finite measure, so normalization to a
probability measure is not required. Summing the uniform good-configuration
error yields `O(n^(-1/2))`; bounded ratios handle the bad configurations.
Thus `a_n=Cq(n)(1+O(n^(-1/2)))` follows.

I directly checked the cited [Ngo--Rhoades paper, Section 1.3](https://link.springer.com/article/10.1186/s40687-017-0102-4):
it states the full expansion of `q(n)` with leading coefficient one and
arbitrary half-integer error order. This supplies the quantitative input
used above. [DLMF 26.10.16](https://dlmf.nist.gov/26.10.E16) independently
matches the leading distinct-part constant.

The raw-count Bessel derivation also checks out. The reference distribution
concentrates at `K_n/sqrt(n)->1`, and the bounded falling-factor product then
converges in probability, hence in expectation, to `e^(-1/2)`. With
[DLMF 10.40.1](https://dlmf.nist.gov/10.40.E1), this gives the displayed raw
constant and quotient ratio. Those classical ingredients are properly
distinguished from the specialized equality-quotient result.

## 2. Independent cutoff route for the BPstar leading exponent

This verifies the parent's alternative argument without using the Boltzmann
proof. Let `h=sqrt(n log n)`, `y=sqrt(n)/log n`, and
`L=lcm(1,...,floor(y))`. A size at most `h` failing to divide `L` has a prime
power factor greater than `y`.

For primes themselves greater than `y`, the number of affected sizes is at
most

`h sum_{y<p<=h} 1/p = O(h loglog(n)/log(n))`.

This follows by partial summation from Chebyshev's bound. Higher prime powers
contribute at most

`h sum_{p,a>=2: p^a>y} p^(-a) = O(h/sqrt(y))`.

For completeness, split prime bases at `sqrt(y)`. Below the split, each
geometric tail beginning beyond `y` is at most `2/y`, and there are at most
`sqrt(y)` bases. Above it, the full tail over exponents at least two is
`1/(p(p-1))`, whose sum over all integer bases is `O(1/sqrt(y))`. Thus the
number of forbidden small sizes is

`O(sqrt(n) loglog(n)/sqrt(log(n)) + n^(1/4) log(n)) = o(sqrt(n))`.

A distinct partition of `n` decomposes into good small parts, forbidden small
parts, and parts larger than `h`. The forbidden part set has at most
`2^o(sqrt(n))` choices. The large part set has at most `r=floor(n/h)` members.
For each `k`, its number is at most `binom(n,k)/k!`: positive ordered `k`-tuples
of sum at most `n` number `binom(n,k)`, and every distinct unordered set has
`k!` orderings. Stirling's bound yields

`log sum_{k<=r} binom(n,k)/k! = O(sqrt(n) loglog(n)/sqrt(log(n)))`.

Hence at least `exp((pi/sqrt(3)-o(1))sqrt(n))` good distinct-part sets have
total at most `n`. Discard the one empty set. Increase the largest part of
each remaining set until its total is `n`. This retains distinctness and
has at most `n` preimages, since a resulting partition determines all old
parts except the previous value of its largest part. Every image has lcm
at most `nL`. Since `log L=O(y)=o(sqrt(n))`, the distinct-profile terms in
the BPstar sum give the desired leading exponential lower bound. The upper
bound follows from BPstar <= BP0. Both the bounded multiplicity of the
completion map and its lcm bound are sufficient; injectivity is not needed
for this route.

## 3. Quantitative Boltzmann route: uniform prime estimates

I checked the literal inequalities (32)--(35) in the combined manuscript.
Write `r=1/t` and `delta=loglog(r)/log(r)`. The chosen cutoff satisfies
`log(r/x)=O(loglog(r))` and `log x=log r-O(loglog(r))`. Partial summation gives

`sum_{x<p<=r} 1/p <= pi(r)/r + integral_x^r pi(u)/u^2 du = O(delta)`.

The omitted lower boundary term is negative, so dropping it is valid.
For primes above `r`, intervals `(kr,(k+1)r]` contain at most
`O((k+1)r/log r)` primes, uniformly for all `k>=1`; this coarse bound is
enough because the weights decay exponentially in `k`.

The excluded-prime loss in log partition function is bounded by

`sum_{p>x} 1/(exp(p/r)-1) = O(r delta)`.

Below `r`, use the reciprocal-prime estimate; above it, sum the exponential
interval bounds. Likewise the missing mean is at most

`sum_{p>x} p exp(-p/r)/(1-exp(-p/r))^2 = O(r^2 delta)`.

Below `r`, the summand is at most `r^2/p`, by
`4 sinh^2(u/2)>=u^2`; above it, the same intervals give a convergent
polynomial-times-exponential sum. There is no assumption of independence
between prime divisibility events: union bounds suffice.

Discarding part sizes above `T` costs `O(r exp(-T/r))` in log partition
function and `O(r(T+r)exp(-T/r))` in mean. Since `T/r>=sqrt(A)log n`, these
are smaller than the preceding errors. The Riemann-sum estimates and the
variance bound are valid because the relevant functions have bounded total
variation and exponentially decaying tails.

## 4. Mean placement, completion, and lcm

The two-sided mean estimate alone would not ensure that central subsets
have total less than `n`. The manuscript correctly retains the stronger
one-sided bound: deleting allowable part sizes decreases the mean, so

`mu <= n-5n^(7/8)+O(sqrt(n)) <= n-4n^(7/8)`.

Variance `O(n^(3/2))` and window radius `n^(7/8)` give failure probability
`O(n^(-1/4))`. The number of subsets in the central window is at least

`(Z/2) exp(t(mu-n^(7/8)))`.

The exponent calculation therefore gives
`(pi/sqrt(3))sqrt(n)-O(sqrt(n)loglog(n)/log(n))`. The displacement of the
chosen mean from `n` and the window penalty cost only `O(n^(3/8))`, within
that error.

For every selected subset, the appended integer `d=n-m` is at least
`3n^(7/8)>T` eventually. It is consequently the unique part greater than
`T`; deleting it recovers the original subset. This completion map is
injective, including across different original totals. The original parts
all divide `L_0`, and the appended part is at most `n`, so the lcm is at most
`nL_0`. Chebyshev's bound gives
`log L_0 <= pi(x) log T = O(sqrt(n)/log^2(n))`.

The lower count survives multiplication by `1/(nL_0)`. Together with the
BP0 upper bound, this proves the stated quantitative logarithmic theorem
and its raw-count ratio consequences. It does not provide a multiplicative
equivalent, a limiting constant, or the true secondary logarithmic term for
BPstar; the manuscript correctly leaves those unclaimed.

This audit required no new broad literature search or finite enumeration.
