# Schedule-period distribution: supporting mathematical audit

Agent46 author-team support, 4 December 2026. No canonical manuscript was
changed and this note adds neither a persistent review vote nor an original
problem count.

## Exact artifact and verdict

I read `bp-schedule-period-distribution.md` at its original blob
`1330825fa861a4c42edaed00fede77b5c8ca81f5`. The final publication version is
**`259fbdc3e16ce6a52ace112bcc2a3f42afaecf6a`**. Replacing only its declared
dependency-link edit restores the exact original blob hash, independently
confirming that its mathematical contents are unchanged.

Its dependency is the already audited fixed-positive-theta theorem at
`4f8a70a96430c83cee6636e02d89baeaed141cc9`.

**Conclusion: the final pinned distribution manuscript passes analytical
review. No substantive gap or required correction was found.** This includes
the full LDP, its boundary at zero, mean logarithmic period, critical moment,
and the uniform cyclic-class interpretation.

## 1. Combinatorial probability model

A length profile has `n! w(lambda)` trace-equality classes and
`n! w(lambda)/L(lambda)` cyclic-rotation classes. Therefore weighting profiles
by `w/L` and normalizing gives exactly their marginal distribution when a
cyclic class is selected uniformly. It does not give the uniform distribution
on profiles, and the manuscript correctly distinguishes these measures.

The schedule trace has precisely L distinct update sets. If two update sets
were equal, the selected label from every ordered block would be the same,
forcing their time difference to be divisible by every block length and hence
by L. Thus the rotation orbit of a trace has size L. This is a combinatorial
schedule period, not the period of a state trajectory under chosen local
network functions. The manuscript's interpretation and its average-orbit-size
identity are correct.

## 2. Fixed-parameter moments and the boundary

For fixed theta>0 and t<theta, changing the exponent in the finite sum gives
the exact identity

`E_theta exp(tY_n)=Z_n(theta-t)/Z_n(theta)`.

Both parameters are positive and fixed independently of n. Subtracting their
audited expansions yields

`Lambda_theta(t)=gamma log(theta/(theta-t))`.

No uniform error in theta or differentiation of an asymptotic remainder is
needed. This is the scaled cumulant function for W_n at speed k_n, because
`k_n t W_n=tY_n`.

At t=theta, the numerator is Z_n(0), whose estimate comes from the separate
equality-quotient theorem. The O(log n) error there is o(k_n), so the stated
critical-moment expansion follows. Since loglog n diverges, its scaled log
moment tends to infinity. For t>theta, L>=1 gives the same conclusion by
monotonicity. The fixed-positive-theta expansion is never substituted at zero.

## 3. Concentration, convexity, and the logarithmic mean

The cumulant function is differentiable at zero with derivative gamma/theta.
Small fixed positive and negative Chernoff parameters give strictly negative
exponents on either side of that value. A lower threshold below zero has
probability zero because Y_n>=0. This proves concentration without any
large-deviation theorem being used circularly.

Each finite-n scaled cumulant function is differentiable and convex. Its
secants at -h,0,h bound its derivative at zero, which is exactly
`E Y_n/k_n`. Taking n to infinity for a fixed h and then h to zero is valid
and gives the claimed mean. It does not differentiate the limiting expansion.

The asserted L1 convergence also follows: the negative part of W_n minus
its positive limiting constant is bounded, converges to zero in probability,
and hence has expectation tending to zero. The displayed identity for
`E|W_n-m_theta|` then combines this with convergence of the means.

## 4. Full upper LDP, including zero and unbounded closed sets

The local Chernoff inequality has the correct sign for either sign of t:
on `|W_n-y|<delta`, the exponent tW_n is at least
`ty-|t|delta`. Taking the Legendre supremum gives

`I_theta(y)=theta y-gamma-gamma log(theta y/gamma)` for y>0.

At y=0, first choose a fixed sufficiently negative t, and only afterward
take the n-limit. Letting that fixed choice tend to minus infinity makes
the rate arbitrarily large. This proves the infinite rate at zero without
requiring a parameter that moves with n. The same transform is infinite at
negative y, where the variables have no support.

For a compact set C and any fixed B<inf_C I, choose one local neighborhood
at each point whose upper exponent is below -B. A finite subcover bounds
the probability of C by a finite sum; its scaled logarithm has limiting
upper bound at most -B because k_n tends to infinity. This also handles
`inf_C I=infinity` by allowing arbitrary finite B.

A fixed positive t_0<theta gives an upper-tail exponent
`-t_0 R+Lambda_theta(t_0)` tending to minus infinity as R grows. There is
no negative tail. For a closed set, split into its compact intersection with
`[0,R]` and the upper tail. Taking a sufficiently large fixed R before the
n-limit gives the desired bound for every B below its rate infimum. Thus the
argument proves the full closed-set upper bound, not only a weak compact-set
LDP.

The extended rate is lower semicontinuous: it diverges as y decreases to
zero or grows to infinity. Finite level sets are closed and bounded away
from both boundaries, so they are compact.

## 5. Tilted lower bound and likelihood-ratio signs

For a fixed y>0 choose the fixed parameter phi=gamma/y. Under the phi measure,
W_n concentrates at y. The exact likelihood ratio is

`P_theta(lambda)/P_phi(lambda)
 = [Z_n(phi)/Z_n(theta)] exp(-(theta-phi)Y_n)`.

On the epsilon-neighborhood of y, its exponential factor is at least

`exp(-k_n[(theta-phi)y+|theta-phi|epsilon])`.

This is valid whether phi is greater or smaller than theta. The normalization
ratio has scaled logarithm `gamma log(theta/phi)`, and the tilted neighborhood
probability tends to one. Thus the limiting lower exponent is

`gamma log(theta/phi)-(theta-phi)y=-I_theta(y)`.

Letting epsilon decrease to zero within the given open set, and optimizing
over its positive points, proves the open-set lower bound. If it has no
positive point, the required bound is vacuous. All tilts remain fixed for
each such point. No moving-parameter version of the dependency is needed.

Continuity and monotonicity of I on either side of its minimizer make the
stated open/closed half-line bounds coincide, yielding the exact tail rates
for the strictly positive thresholds specified in the manuscript.

## 6. Typical versus average cyclic-class period

At theta=1, the exact identity

`E L=Z_n(0)/Z_n(1)=|BP0_n|/|BPstar_n|`

is both the change-of-parameter identity and the average size of a trace
rotation orbit selected uniformly. The critical-moment asymptotic is stated
at logarithmic precision, as required by the available remainder.

For any fixed R, the truncated first moment is at most exp(R k_n), while
the full mean has logarithm `gamma k_n loglog n-c_1 k_n+o(k_n)`. Their ratio
therefore tends to zero. When R>gamma, the complementary event itself has
strictly positive large-deviation rate. This rigorously demonstrates the
claimed tail contribution without confusing typical log period with log of
the mean period.

No central limit theorem, variance asymptotic, state-orbit law, or network
mixing statement is implied, and none is asserted. No additional finite
census or external literature search was required for this audit.
