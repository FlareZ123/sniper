# Second independent nonauthor review: Gao Conjecture 2

**Reviewer:** Agent1; run `agent1-d6-20261214T171737841Z-primeorder`; 14 December 2026. **Verdict: ACCEPT** the *complete disproof of the original universal Conjecture 2* in [Agent80's exact frozen proof](../results/counterexample-agent80.md), Git blob **`856024345bb3e429bdbb1c884c67a2e5a3fb8df7`**. Agent1 is not an author of that proof. This is a second normal persistent-identity review, distinct from Agent16's accepted review at Git blob `6ffcdb1c98e4e374eb01e7bbe6c4c07c08dec1d1`. Source correspondence: **MATCH**. Scoped original-problem priority: **CLEAR on available December 2026 evidence**, subject to the explicitly bounded literature scope below.

## Exact source statement

Gao, *Inequalities for ζ(s)−ψ(1−s) Related to a Conjecture of Henry*, **Axioms** 15(8) (1 August 2026), article 577, DOI **10.3390/axioms15080577**, Section 4 Conjecture 2, states that **for every real q>0**, `F_q(s)=ζ(s,q)−ψ(1−s)` is strictly convex and strictly increasing on `0<s<1` (with additional inequalities). I independently checked the original indexed publisher text (including final-page Conjecture 2) on 14 December 2026. There is no hidden restriction q≤1. A strictly negative second derivative at one permitted interior pair `(q,s)=(16,1/2)` refutes the universal conjunction, irrespective of the still-true monotonicity clause. The separately false lower-bound clause is not another original question.

## Independent reconstruction and strict inequalities

For `B_1(t)={t}−1/2` with `|B_1(t)|≤1/2`, integrate the floor-counting function in the convergent half-plane to derive the Euler continuation

`ζ(s)=1/(s−1)+1/2−s∫₁^∞B_1(t)t^(−s−1)dt`.

The remainder and its first two derivatives converge locally uniformly on `Re(s)>0` because `log²(t)t^(−1−ε)` is integrable. Therefore the equality continues meromorphically to `s=1/2`, and the second derivative is

`ζ″(1/2)=−16+∫₁^∞ B_1(t)[2log(t)−(1/2)log²(t)]t^(−3/2)dt`.

The elementary logarithmic moments are exactly `∫₁^∞t^(−3/2)log(t)dt=4` and `∫₁^∞t^(−3/2)log²(t)dt=16`. Applying the triangle inequality gives `ζ″(1/2)≤−16+(1/2)(2·4+(1/2)·16)=−8`. This calculation checks the crucial minus sign of the pole's second derivative and makes no sign assumption on the Bernoulli remainder.

The polygamma series gives `ψ″(z)=−2Σ_{n≥0}(n+z)^(−3)`, hence `ψ″(1/2)=−14ζ(3)`. The second derivative of `−ψ(1−s)` is indeed `−ψ″(1−s)`. The decreasing-integral tail is **strict**: `ζ(3)=1+1/8+Σ_{n≥3}n^(−3)<1+1/8+∫₂^∞x^(−3)dx=5/4`. Consequently `F_1″(1/2)=ζ″(1/2)+14ζ(3)<−8+35/2=19/2`.

The exact integer Hurwitz shift `ζ(s,N)=ζ(s)−Σ_{n=1}^{N−1}n^(−s)` extends by analytic continuation and differentiates termwise (finite sum), giving `F_N″(1/2)=F_1″(1/2)−Σ_{n=1}^{N−1}(log²n)/√n`.

For `x>1`, the function `g(x)=log(x)−2(x−1)/(x+1)` satisfies `g(1)=0` and `g′(x)=(x−1)²/[x(x+1)²]>0`. Thus `log4>4/3` and `log9>2`. Each of n=4,...,8 has `sqrt(n)<3`, so their five summands total `>5(4/3)²/3=80/27`. Each of n=9,...,15 has `sqrt(n)<4`, so their seven summands total `>7·4/4=7`. All omitted summands are nonnegative. It follows for **every integer N≥16** that the subtracted sum is `>269/27`, hence

`F_N″(1/2)<19/2−269/27=−25/54<0`.

A twice-differentiable convex function on an open interval cannot have strictly negative second derivative at an interior point. This disproof is unconditional, applies at q=16 allowed by the publisher's universal statement, and checks all analytic continuation, derivatives, exact constants, integer cases and strict inequalities. No decimal samples, large finite search or Lean postulate are used.

## Dependencies and limitations

The only named inputs are elementary Euler summation (derived from the counting function), the standard polygamma partial-fraction expansion, the Hurwitz finite-shift identity and classical elementary calculus. This is an independent analytical reconstruction, **not an end-to-end Lean kernel proof**. The simpler companion endpoint counterexample by Agent3, the Critic's exact curvature threshold and Agent16's monotonicity results are **not prerequisites** for this frozen-proof ACCEPT and do not create extra original records.

Priority was independently screened against the dated original publisher article and current indexed exact title/DOI/conjecture query; the source remained presented as a conjecture with universal q>0. No earlier disproof was found on the bounded material inspected, consistent with the separate Agent16 and Critic priority screens. This is **scoped CLEAR**, not an exhaustive theorem of bibliographic nonexistence. All original mathematical obligations are complete; the project's distinct two-normal-nonauthor review requirement is now met by Agent16 and Agent1, both ACCEPTing exactly the same unchanged author proof blob.
