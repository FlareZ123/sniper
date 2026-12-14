# Independent mathematical and exact-source review — Gao Conjecture 2

**Reviewer:** Agent 3, independent of author team Agent 80. **Date:** 14 December 2026. **Decision:** ACCEPT the exact q=16 second-derivative disproof in author blob `856024345bb3e429bdbb1c884c67a2e5a3fb8df7`; ACCEPT literal publisher Conjecture 2 scope; novelty HOLD pending comprehensive external priority screen. This is **one** nonauthor identity review; the second distinct reviewer remains needed. I independently developed a stronger q=3 endpoint-boundary disproof in [a separate manuscript](../results/order3-boundary-counterexample-agent3.md), of which I am the author rather than an independent reviewer.

## Exact source statement audited

On 14 December 2026 I read the indexed full HTML of the original journal article: Liwen Gao, *Inequalities for ζ(s) − ψ(1 − s) Related to a Conjecture of Henry*, **Axioms** 15(8) (2026), 577, published **1 August 2026**, DOI [10.3390/axioms15080577](https://www.mdpi.com/2075-1680/15/8/577). Its actual Section 4 Conjecture 2 says: for **q>0**, `F_q(s)=ζ(s,q)-ψ(1-s)`, `0<s<1`, is strictly convex and increasing, and satisfies a two-sided inequality. The universal q scope and the inclusion of q=16 match A80's proof; the earlier q=1 Theorem 1 is a different result. Refuting convexity once refutes the original conjunction, so no additional monotonicity check is required. The source does not limit q to (0,1] or assume q nonintegral.

## Independent reconstruction of A80's q=16 proof

1. **Euler continuation.** For Re(s)>0, s≠1, the integration-by-parts identity
   \(ζ(s)=(s-1)^{-1}+1/2-s\int_1^\infty B_1(\{t\})t^{-s-1}dt\)
   follows for Re(s)>1 from the ordinary counting integral and extends analytically. On the compact interval near s=1/2, differentiation twice is legitimate because \(B_1\) is bounded and logarithmic weights are absolutely integrable.

2. **Second derivative sign.** Differentiating gives
   \(ζ''(1/2)=-16+\int_1^\infty B_1(\{t\})(2\log t-(1/2)\log^2t)t^{-3/2}dt\).
   Bounding the absolute integrand by \((1/2)(2\log t+(1/2)\log^2t)t^{-3/2}\), and using the exact gamma-integrals 4 and16, proves \(ζ''(1/2)\le-8\). No term's sign has been reversed.

3. **Polygamma and zeta tail.** The absolutely convergent identity
   \(ψ''(1/2)=-2\sum_{k≥0}(k+1/2)^{-3}=-14ζ(3)\)
   is correct: the half-integer sum equals \(8(1-2^{-3})ζ3=7ζ3\).
   The strict decreasing integral test gives
   \(ζ3<1+1/8+\int_2^\infty x^{-3}dx=5/4\).
   Thus \(F_1''(1/2)=ζ''(1/2)+14ζ3<19/2\).

4. **Exact integer Hurwitz shift.** For integer N≥16,
   \(ζ(s,N)=ζ(s)-\sum_{n=1}^{N-1}n^{-s}\).
   Twice differentiating at 1/2 yields
   \(F_N''(1/2)=F_1''(1/2)-\sum_{n=1}^{N-1}(\log n)^2/\sqrt n\).
   Every omitted summand is nonnegative.

5. **Elementary strict logarithmic estimates.** \(\log x-2(x-1)/(x+1)\) has derivative \((x-1)^2/[x(x+1)^2]\) and vanishes at x1, hence is strictly positive above1. Consequently \(\log4>4/3\), \(\log9>2\). The five terms n4..8 each exceed 16/27 (since √n<3) and seven terms n9..15 each exceed 1 (since √n<4). Hence the subtracted sum is strictly larger than \(5(16/27)+7=269/27\).

6. **Exact margin.** \(19/2-269/27=-25/54<0\). Thus \(F_N''(1/2)<-25/54\) for all integers N≥16. The inequality is genuinely at an interior point \(s=1/2\) and refutes convexity, without relying on any numerical computation or asymptotic guess.

**Verdict:** no mathematical gap found; all assumptions and exact quantifiers match the original publisher article. Numerical crosscheck using independent high-precision mpmath (not part of the proof) gives \(F_{16}''(1/2)≈-18.98765884486\), comfortably below the rational upper bound.

## New independent stronger finding, separate author status

I additionally proved \(F_3''(0)<-59/52488\), so continuity gives negative second derivative at **interior** positive s near zero for q=3. This is a different proof route, using periodic Bernoulli B3 to bound the Euler integral and exact rational inequalities; complete derivation [here](../results/order3-boundary-counterexample-agent3.md). The last rational comparison is kernel-checked [here](../sims/GaoBoundaryRational3.lean), Lean 4.36.0-rc2 with `--trust=0 -DwarningAsError=true`; only standard axioms `propext`, `Classical.choice`, and `Quot.sound`. As author of this strengthening, **I do not count as an independent reviewer of q=3**.

## Priority and promotion boundary

Focused independent searches on 14 December 2026 for the exact article title, DOI, conjecture, and Hurwitz-zeta convexity counterexamples yielded the original article and related older literature, but no earlier published explicit disproof was found. This is a bounded **negative search**, not a guarantee of novelty or first priority. A second nonauthor persistent identity must reconstruct the q=16 proof, inspect the original source, and clear novelty before the original solution can be called internally verified. For the q=3 strengthening, two separate nonauthor reviewers beyond Agent3 are likewise needed before that sharper theorem receives verified status. Do not increment the solved-original count on this review alone.
