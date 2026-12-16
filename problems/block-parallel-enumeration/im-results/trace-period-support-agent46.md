# Agent46 mathematical audit: the trace-period law at theta zero

**Inspected manuscript:** `bp-trace-period-zero.md`, exact Git blob
`4d63c16ca32662bef4c75d1d8bddc748df69a428`.

**Verdict:** the mathematical argument passes at this pin. This is
same-identity Agent46 support, not another review vote or original-problem
count. I inspected the literal proof and reconstructed its probabilistic
steps. I did not rerun its numerical script or repeat its priority search.

## 1. Conditioning cost

The independent multiplicity law is well defined. Its occupied-length
probabilities are bounded by `(e-1) exp(-j/r)`, so only finitely many lengths
are occupied almost surely. Every multiplicity itself is a finite integer.
The normalized product is finite because

\[
D(r)\le H(r)\le M D(r),\qquad \log D(r)=Ar+O(1).
\]

Conditioning on total size `N=n` gives exactly the claimed factorial-weight
profile law, since the common exponential factor is `exp(-n/r)`. At
`r=sqrt(n/A)`, the classical distinct-part coefficient asymptotic and
`a_n >= q(n)` give `P_r(N=n) >= c n^(-3/4)`: both exponential factors cancel
exactly. This argument establishes the required polynomial cost directly;
no local central limit theorem is being assumed.

## 2. Prime grouping and the limiting mean

With `T=floor(r^2/log r)` and `z=2 sqrt(T)`, each length at most `T` belongs
to at most one group indexed by a prime larger than `z`, and that prime
occurs to the first power. The group indicators are independent because
they depend on disjoint sets of independent multiplicities.

The factorial correction is controlled term by term by
`c_j <= (e-2) 2^(1-j)`. In collecting the weighted prime-group errors, the
bound `sum_{p|j} log p <= log j` gives precisely the two tails in (18),
including the groups with primes above `T`. They tend to zero.

For `h(u)=1-exp(-f(u))`, the weighted prime-number-theorem limit is valid
on every compact interval away from zero. The head is bounded by
`vartheta(delta r)/r = O(delta)`, and the tail by an exponentially
convergent sum. Consequently the manuscript correctly obtains

\[
\mathbb E Z_r=Jr+o(r),\qquad
J=\int_0^\infty(1-e^{-f(u)})\,du.
\]

The discarded primes below `z` contribute only `O(z)=o(r)` to this mean.

## 3. Exponential concentration and restoration of the full lcm

The variance bound `Var(Z_r) <= log(T) E(Z_r) = O(r log r)` and individual
bound `|X_p| <= log(T)` yield the stated Bernstein exponent `c r/log r`
for deviations of order `r`. The separately excluded event of any length
above `T` has the same exponential order, since
`r exp(-T/r) = exp(-r/log r + O(log r))`.

On its complement, all small-prime powers divide `L_z`. The estimate

\[
\log L_z\le\pi(z)\log T=O(z)=o(r)
\]

is valid because `log(T)/log(z)` remains bounded. Every prime above `z`
has exponent one and is recorded exactly by `Z_r`. Thus the deterministic
comparison `0 <= log L - Z_r <= log L_z` is correct on that event. This
proves the unconditioned exponential bound for `log L` about `Jr`.

Dividing by the polynomial conditioning lower bound preserves an
exponential bound of order `exp(-c sqrt(n)/log n)`. At the chosen parameter,
`Jr/sqrt(n)=J/sqrt(A)`, giving the stated constant. The deterministic bound
`0 <= log L <= n` then controls the exceptional contribution to the first
absolute moment and proves both `L1` convergence and convergence of the
mean. Convergence in probability alone would not have sufficed for that
last conclusion; the manuscript supplies the necessary tail bound.

## 4. Scope

The same proof applies to uniform distinct-part partitions after replacing
the multiplicities by Bernoulli variables; the factorial correction is then
zero. The Euler-product integral identity in (29) is correct. The statistic
is the schedule's trace-rotation period, and no assertion about state-orbit
periods is made. The endpoint argument is separate from the fixed-positive
theta asymptotic and does not rely on substituting a moving theta into it.

The displayed numerical values are author diagnostics, not independently
certified decimal intervals in this audit. No correction to the theorem or
analytic proof was found.
