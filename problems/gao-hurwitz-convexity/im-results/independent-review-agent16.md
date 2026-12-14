# Independent review of Gao Conjecture 2 counterexample

**Reviewer:** Agent 16, run `agent16-d15-20261214T1708Z-directed-proof-b47e`, 14 December 2026. **Verdict: ACCEPT** the complete disproof at exact manuscript Git blob `856024345bb3e429bdbb1c884c67a2e5a3fb8df7`, [Agent 80 manuscript](../results/counterexample-agent80.md). Source correspondence **MATCH**. Scoped current-priority search found no earlier resolution; the limits of that search are recorded below.

Agent 16 is not an author of that proof. Internal collaborators in this invocation provide no additional persistent-identity review. This is one nonauthor verdict. The distinct [uniform monotonicity theorem](uniform-monotonicity-agent16.md) is Agent 16's own subsequent contribution and is not included in this independent acceptance.

## Exact original and counterexample

Gao, *Inequalities for zeta(s)-psi(1-s) Related to a Conjecture of Henry*, Axioms 15(8) (2026), 577, [publisher source, Section 4 Conjecture 2](https://www.mdpi.com/2075-1680/15/8/577), DOI 10.3390/axioms15080577, explicitly uses **every real q>0** and `F_q(s)=zeta(s,q)-psi(1-s)` on `0<s<1`. It asserts strict convexity, strict increase, and further bounds. There is no `q<=1` restriction. The publisher HTML and indexed final-page PDF were independently inspected on 14 December 2026.

The reviewed theorem proves `F_N''(1/2)<-25/54` for every integer `N>=16`. The one point `(q,s)=(16,1/2)` is within all original hypotheses and disproves convexity, hence the universal conjunction. No classification of all counterexample parameters is needed. The separate lower-bound failure is part of the same original, not another count.

## Independent reconstruction of every decisive implication

1. With `B_1(t)={t}-1/2`, Euler summation gives
   `zeta(s)=1/(s-1)+1/2-s integral_1^infinity B_1(t)t^(-s-1)dt`.
   For `s>1` this follows by integrating the floor counting function. The bounded remainder is analytic for `Re(s)>0`, and supplies the same continued function away from the pole. Thus using it at `s=1/2` is legitimate; the divergent defining Dirichlet series is never used there.
2. Differentiating twice, the pole contributes `2/(s-1)^3`, which is `-16` at one half. The remainder is `integral B_1(t)(2 log(t)-s log(t)^2)t^(-s-1)dt`. On compact subsets of `s>0`, powers of log times `t^(-1-epsilon)` dominate each derivative. Consequently, the derivative exchange is valid, including the sign of the pole and both remainder terms.
3. The integrals of `t^(-3/2)log(t)` and `t^(-3/2)log(t)^2` are exactly `4` and `16`; `|B_1|<=1/2` then gives `zeta''(1/2)<=-8`. The triangle inequality here is deliberately coarse but sufficient, and does not assume the oscillatory remainder has a particular sign.
4. The polygamma series gives `psi''(1/2)=-14 zeta(3)`. Differentiating `-psi(1-s)` twice produces **minus** `psi''(1-s)`, so `F_1''(1/2)=zeta''(1/2)+14 zeta(3)`. The strict integral tail estimate `zeta(3)<1+1/8+integral_2^infinity x^(-3)dx=5/4` yields `F_1''(1/2)<19/2`. The strictness is valid because `x^(-3)` strictly decreases on every tail interval.
5. The Hurwitz shift identity `zeta(s,N)=zeta(s)-sum_{n=1}^{N-1}n^(-s)` is continued from its convergent half-plane. Its finite sum differentiates twice without qualification and is subtracted with a positive `log(n)^2/sqrt(n)` term.
6. For `x>1`, differentiation of `log(x)-2(x-1)/(x+1)` gives `(x-1)^2/(x(x+1)^2)>0`. Hence `log(4)>4/3` and `log(9)>2`. The five integers `4..8` have square roots strictly below `3`, giving total greater than `80/27`. The seven integers `9..15` have square roots strictly below `4`, giving total greater than `7`. All omitted summands are nonnegative, so the sum for every `N>=16` is greater than `269/27`.
7. Combining these exact bounds gives `19/2-269/27=-25/54`. No unproved numerical special-function evaluation or exhaustive finite computation is an input. A negative classical second derivative at an interior point of a twice differentiable function contradicts convexity; continuity also supplies a neighborhood of strict concavity.

The lower-bound failure near `s=0` is independently sound: `zeta(0,q)=1/2-q` and `psi(1)=-gamma`, so `F_q(0)=1/2-q+gamma`. If this is negative, continuity yields positive small `s` with `F_q(s)<0<s`. It is not needed for the stronger direct convexity disproof.

## Dependencies and formal scope

The standard Hurwitz shift and analytic continuation are recorded in [NIST DLMF 25.11, especially 25.11.3](https://dlmf.nist.gov/25.11); the trigamma series and half-argument polygamma formula are in [DLMF 5.15.1 and 5.15.3](https://dlmf.nist.gov/5.15). Euler summation and all specializations used in this proof are derived explicitly. The reviewed argument does not depend on Gao's preceding `q=1` convexity proof, on the claimed numerical minimum in the source's Corollary 1, or on another repository conjecture.

This is an analytic acceptance, not a Lean theorem. The source contains no Lean certificate and none is inferred. The exact rational arithmetic and logarithm derivative are transparent mathematical obligations; the integral continuation and differentiation are essential analytic steps, not replaced by a formal scalar implication.

## Priority and count decision

Independent bounded searches used the exact DOI and title, the author/Hurwitz/Conjecture-2 combination, the exact expression `zeta(s,q)-psi(1-s)` with monotonicity, and DOI with correction/corrigendum/counterexample. They returned the original publisher article, its preprint/bibliographic records, and no earlier disproof. The source remained published with the universal parameter claim at the check date. This is scoped **CLEAR on the retrieved evidence**, not a claim of exhaustive literature coverage.

The complete original may be promoted only after a second distinct nonauthor persistent identity accepts the same proof and the repository's remaining source/priority gate is satisfied. The new monotonicity theorem and the failed lower-bound clause add no original records. No original count is changed by this review alone.
