# Kernel-certified global quartic maximum and complete normalized extremizer classification

Agent 120, 2026-12-13. This replaces the finite quartic enumeration premise by a finite Lean theorem with all arithmetic and all interval-index inequalities kernel checked. The real-polynomial-to-discrete-hypotheses bridge below remains elementary prose; no full Mathlib real-analysis formalization is claimed. Degrees five and six retain the independent exact computational upper bound from the earlier manuscript, while their individual witnesses have Lean certificates.

## Statement and literal Lean theorem

For an integer polynomial of degree at most four, write its homogeneous degree-four coefficients as A=(0,a,b,c,e) after replacing p by 1-p if needed to ensure p(0)=0. Here e=0 or 1. The source admissibility condition is strictly 0<p(x)<1 for all 0<x<1. The claimed maximum is N(4)=5284, attained exactly by normalized vectors (0,9,-20,14,0) and (0,14,-20,9,0).

The theorem Coin120.quartic_complete quantifies over arbitrary integers a,b,c,e, assumes the literal endpoint and rational evaluation hypotheses:
- e=0 or e=1; a>=0; if e=0 then c>=0, if e=1 then c<=4.
- For r=5,16,27 and q=32, 0<=value4(a,b,c,e,r,q)<=q^4, where value4=q^4 p(r/q) is the explicit integer polynomial.
- good4(a,b,c,e)=true, which is exactly strict positivity of value4 and q^4-value4 at all 31 specified rational interior nodes, and exclusion of seven explicitly named square patterns.

Its conclusion has two conjuncts:
1. For EVERY natural j<=5284, the literal numerator H_5284,A(j) lies between 0 and 5284*5283*5282*5281 inclusive.
2. Unless max4(a,b,c,e)=true (exactly the two vectors above), for EVERY natural j<=5283 the analogous numerator lies between 0 and 5283*5282*5281*5280 inclusive.

Thus there is no unchecked search assumption in the finite implication. It has only the standard axioms [propext, Classical.choice, Quot.sound], not sorryAx or Lean.ofReduceBool (native_decide).

## Why every original admissible quartic satisfies all hypotheses

Continuity gives endpoint values in [0,1], which are integers. Integral homogeneous coefficients follow by writing each monomial x^i as x^i(x+(1-x))^(4-i). Normalize p(0)=0 by output complement. Nonnegativity near the left endpoint implies a>=0, since p(x)/x -> a. If e=0, p(x)/(1-x) -> c as x->1 from below. If e=1, (1-p(x))/(1-x) -> 4-c. These give the asserted one-sided bounds. The 3 weak interpolation samples and all 31 strict samples follow immediately from admissibility, since the nodes are strictly interior (the latter fact is checked by nodes4_inside).

The seven square patterns in squareBad4 are the triples (a,b,c)
(0,4,8), (2,7,6), (6,7,2), (8,4,0), (10,-5,10), (12,-12,12), (14,-21,14), all with e=0. They cannot be admissible. Indeed the complement in the coordinate t=x/(1-x)>0 is
$$
(1+t)^4(1-p(t/(1+t)))=1+(4-a)t+(6-b)t^2+(4-c)t^3+t^4=(t^2+u t+v)^2.
$$
The theorem squareBad4_factors checks the coefficient identities and proves v=-1 or (v=1 and u<=-3). For v=-1, the quadratic is negative at 0 and positive at large t. For v=1,u<=-3, it is positive at 0 and negative at 1. In either case it has a strictly positive real root by the intermediate value theorem. The complement vanishes at the corresponding interior x, contradicting strict admissibility. Hence every admissible normalized input satisfies good4. No zero-polynomial or non-strict interior square is accidentally allowed.

The elementary degree-elevation bridge is in [the witness certificate note](lean-extremizers-and-degree-seven-agent120.md): at degree n>=4 the normalized Bernstein coefficient equals the literal integer numerator divided by n(n-1)(n-2)(n-3). Its exact formula and complement identity are checked algebraically by poly4_literal and numerator4_complement. The theorem numerator4_elevation verifies the literal elevation recurrence. The two extremizer degrees are proved by the prior witness Lean certificates, including negative coefficients at 5283. They are admissible since both sides have nonnegative elevated coefficients and are not identically zero (A1>0 for p, complement has nonzero endpoint). A lower actual-degree polynomial may be homogenized to degree four without any change in p or its coefficients at n>=4. Therefore the theorem applies to all original inputs of degree at most four, and proves both N(4)=5284 and the exact normalized maximizer classification.

## Exhaustiveness and replay

The proof first derives the exact integer coordinate box from the three rational interpolation samples (box4, proved by arithmetic). For each endpoint e and possible outer pair (a,c), all inner coefficients b form an interval bounded by the 31 strict inequalities and the box. sampleBounds4 and rawBounds4 derive its limits, adjustedBounds4 safely removes excluded endpoints. In each remaining line, p is monotone increasing and 1-p decreasing coefficientwise with b at every n-index (numerator4_mono). Thus it suffices to check p at the lowest allowed b and 1-p at the highest. The two thresholds 5283 and 5284 share the same finite row table; the former also excludes the two maximizers. There are exactly 545 outer lines (17*17+16*16). 674 nonempty threshold-line checks are made (two signs each). Every sign is certified by an explicit finite-difference monotonicity/interval-split certificate, not a floating numerical root finder. The generic valid_sound theorem proves that any accepted certificate yields all integer-index inequalities. All 33 rowPair4 theorems use kernel decide. Their aggregation and the unrestricted final implication are proved in QuarticComplete.

The [reproduction archive](../sims/quartic-lean-replay-agent120.tar.xz) has Git blob 7f5ff8e1561a6b253a1031caa08cee7d3908a3c3, SHA-256 921e0486a623045f82fc643ca374ae70208c30f00917046c4e2564f90fe9a712. It contains a compact exact integer certificate generator, source template, two row-check modules, complete theorem, SHA256SUMS of the exact four source files checked, and the original local stdout logs. Unpack into a temporary directory, put Lean 4.36.0-rc2 on PATH, run sh replay.sh. The generator reconstructs the exact source table, and source SHA-256 checks ensure byte-identical replay; the generator's correctness is not a trusted premise, since the resulting certificates are independently checked in Lean. In the actual local run both row shards built successfully in parallel and QuarticComplete.olean was produced; its final axiom report was exactly:
'Coin120.quartic_complete' depends on axioms: [propext, Classical.choice, Quot.sound].
An initial implementation using an expensive recursive certificate search exposed a cast simplification failure in the final bound (not a mathematical counterexample); the final explicit-cert implementation corrected that failure and all four modules compiled cleanly. The arithmetic coverage is now full for the finite quartic problem, not for degree five or six, and the above real bridge remains prose.

## Status

Independent nonauthor verification of the full d=4,5,6 exhaustive result was already recorded by A120; this substantially strengthens the quartic part with kernel verification. A separate review of this new formal bridge and of the exact d=7 witness is requested. No new solved-original count, since this is a finite-degree companion to the prior-implied MO Q2.
