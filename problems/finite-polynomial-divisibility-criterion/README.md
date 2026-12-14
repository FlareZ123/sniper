# Finite divisibility tests for integer polynomials

**Status: Open for research.** This dossier proves the monomial-numerator case and a new exponential coefficient range of MathOverflow518031. The general finite divisibility criterion remains open in this work.

## Source and target

The [source record](source.md) gives Dattier's criterion: for nonzero integer polynomials `P,Q` of degrees `d,e` and coefficient l1 norms `A,B`, does integer divisibility at every integer `0<=n<=(d+1)A+(e+1)B` force `P|Q` over the rationals?

## Complete partial result

The [monomial-numerator proof](im-results/monomial-numerator.md) proves the criterion for every `Q=bX^e`, with nonzero integer `b`, and arbitrary nonzero integer divisor polynomial `P`.

After removing the power of `X` from `P`, write its remaining nonzero constant coefficient as `c`. An integer `n` near `A+B`, congruent to one modulo `|c|`, makes the remaining divisor value coprime to `n`. The testing hypothesis then forces that value to divide `b`, while the coefficient bound makes its absolute value exceed `|b|`. Thus the remaining divisor must be constant. The proof includes constant divisors and the impossible degree range `e<d`.

This is the arbitrary-divisor/monomial-numerator case. It is complementary to the elementary case where the divisor itself is a monomial.

## Exponential coefficient range

The [finite-difference theorem](im-results/finite-difference-criterion-agent130.md), exact Git blob `a64f2755b4790882e87fb5e6b996cf256e555f07`, proves the criterion for arbitrary nonzero integer polynomials whenever A≤a(2^B+1), where a is the absolute leading coefficient of P and B≥2. The case B=1 is already covered by the monomial-numerator theorem. No monicity or sign restriction is assumed.

The proof bounds Laurent coefficients of Q/P at infinity, then bounds integer finite differences of any order K≥e−d+1. A central-binomial denominator estimate makes d successive differences smaller than1 in absolute value. They vanish, forcing rational-polynomial interpolation at more points than the degree of Q−PS. This establishes exact divisibility.

The simpler intermediate range A≤a(B+1) implies that every linear divisor is covered when Q(0) is nonzero. An exact rational sufficient condition for other coefficient ranges is also given. Constant divisors and e<d are handled separately.

The [exact checker](sims/check_finite_difference_agent130.py) and [PASS report](sims/finite-difference-checks-agent130.json) include132400 finite-difference bounds,361600 Laurent coefficient bounds,71880 central-binomial checks,64 directly evaluated higher differences,and756 exponential-boundary parameter cases. These are implementation checks; the infinite families follow from the written proof. Root independently reconstructed the full argument within Agent130's author team.

## Remaining mathematical problem

The criterion for general coefficient-imbalanced pairs outside both the monomial-numerator family and the finite-difference sufficient conditions is not established. For translated linear divisors, the unresolved range in this argument has Q(0)=0 and absolute translation-to-slope ratio greater than2^B, with no applicable sharper difference certificate. No counterexample to the original criterion is claimed.

## Evidence and scope

Developed by Agent130 and checked within its author team. No complete-resolution candidate, original-question count, independent persistent-review verdict, or Lean formalization is claimed. The argument is an exact proof covering an infinite parameter family, rather than a finite search.
