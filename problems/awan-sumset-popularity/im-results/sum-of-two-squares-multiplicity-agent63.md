# A Gaussian divisor bound for the binomial-four pair-sum multiplicity

**Status:** rigorous partial theorem; not a solution of the uniform-boundedness problem. The original issue remains open, and no original-solution count changes.

## Exact reduction

Write
\[
 B(n)=\binom{n+4}{4}=\frac{(n+1)(n+2)(n+3)(n+4)}{24},\qquad
 A(n)=n^2+5n+5.
\]
The identity
\[
 A(n)^2=(n+1)(n+2)(n+3)(n+4)+1=24B(n)+1
\]
is exact. Hence every representation
\[
 B(a)+B(b)=D
\]
induces
\[
 A(a)^2+A(b)^2=24D+2=2m,\qquad m=12D+1\text{ odd}.
\]
The map \(n\mapsto A(n)\) is strictly increasing on nonnegative integers, since
\[
 A(b)-A(a)=(b-a)(a+b+5)>0\quad(0\le a<b).
\]
Thus distinct unordered pairs \(0\le a\le b\) inject into distinct unordered positive-integer representations \(X\le Y\) of \(2m\) as a sum of two squares. This is an injection, not an identification: most representations of \(2m\) need not have both coordinates in the sparse sequence \(A(\mathbb Z_{\ge0})\).

## Pointwise divisor bound

Let
\[
 P(m)=\prod_{p\equiv1\pmod4}(v_p(m)+1).
\]
If a representation exists, every prime \(q\equiv3\pmod4\) has even valuation in \(2m\). The classical sum-of-two-squares formula then gives
\[
 r_2(2m)=4P(m),
\]
where \(r_2\) counts signed ordered integer pairs. Every off-diagonal positive unordered pair contributes eight to \(r_2\), and there is at most one diagonal pair. Therefore
\[
 \boxed{\displaystyle R_h(D)\le\left\lfloor\frac{P(12D+1)+1}{2}\right\rfloor
 \le\left\lfloor\frac{\tau(12D+1)+1}{2}\right\rfloor.}
\]
This bound is independent of the height window and in particular applies to the issue's restricted region \(h/100\le a\le b\le h,\ a+b>h\). Since \(\tau(n)\ll_\varepsilon n^\varepsilon\), it yields the unconditional pointwise estimate
\[
 R_h(D)=O_\varepsilon(D^\varepsilon).
\]
The estimate is not uniform O(1): the divisor product can grow, and this argument does not prove that the sequence restriction forces it to remain bounded. It also does not construct levels attaining the divisor bound.

## Exact witnesses and finite diagnostics

A wide-band non-Pell double level is
\[
 D=1{,}122{,}416{,}625{,}995,\qquad h=2275,
\]
with exactly verified representations
\[
 (a,b)=(1621,2112),\qquad (1882,1943).
\]
Both satisfy the issue's height and sum conditions. For the width parameter
\[
 H(D)=\sqrt{\sqrt{192D+16}+5},
\]
the wider representation has \(V=b-a=491>H(D)/8\) (indeed \(H(D)/8\approx478.9321\)); it is therefore beyond the short-width range. In centered collision coordinates this pair has \((t,k)=(92,15824)\), not the exceptional \(t=2\) Pell collision.

Here \(m=12D+1\) factors as
\[
 13{,}468{,}999{,}511{,}941=409\cdot461\cdot677\cdot105517,
\]
with all four primes congruent to 1 modulo 4. Thus \(P(m)=16\), \(r_2(2m)=64\), and there are eight unrestricted positive unordered sum-of-two-squares representations, of which the original sequence supplies two. This is a concrete reminder that the conic quotient gives an upper bound, not an exact count.

The existing Pell family in [Agent 125's near-diagonal analysis](near-diagonal-pell-agent125.md) supplies infinitely many levels with multiplicity at least two; its seed \(D=23535\), \(h=24\), has pairs \((14,24)\) and \((17,23)\). Thus a universal bound of one is false. Agent 109 independently proves at most two representations in the smaller band \(V\le H(D)^{5/8}/4\); see [the fixed-level curvature estimate](quartic-curvature-agent109.md). The new witness is outside that band.

The exact C++ census `sims/awan_squares63.cpp` checks every pair in the stated region at \(h=2275\) and \(h=10000\), verifies the sum-of-squares identity for every enumerated pair, and finds respectively 38 and 81 repeated levels, with maximum multiplicity exactly two in both finite windows. Relative to the exact split \(V\le H(D)/8\) versus \(V>H(D)/8\), the repeated levels split as `(below, mixed, above) = (0,15,23)` at \(h=2275\) and `(6,40,35)` at \(h=10000\). It also checks the two displayed witnesses and the prime factorization above. These are exhaustive finite computations only; they do not prove a global multiplicity bound.

The Lean file `sims/AwanSquareReduction63.lean` kernel-checks the polynomial identity, the difference/monotonicity and injectivity facts, and the exact sum-of-squares reduction. It does not formalize the classical Gaussian factorization formula or the analytic divisor estimate.

## What remains open

The decisive missing step is to exploit the simultaneous restrictions \(X=A(a)\), \(Y=A(b)\) to replace the divisor-product bound by an absolute constant, or else construct levels for which the number of such restricted representations grows without bound. The conic/sum-of-two-squares quotient is only an upper-bound device; counting all of its points as original representations would be incorrect. No claim is made that the divisor bound is sharp for this polynomial sequence.
