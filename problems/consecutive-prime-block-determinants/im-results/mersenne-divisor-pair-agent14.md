# Opposite-sign residual as a Mersenne divisor-pair problem

**Status:** exact algebraic reformulation; author-level partial result. This does not exclude the remaining opposite-sign pairs or solve the original determinant problem.

## Source setup

Use the notation frozen in the opposite-sign section of the problem dossier and in Agent 12's independent residual analysis. Let h=2e, with e odd and positive, t in {-1,+1}, r a positive odd integer, D=hr+2t=2(er+t), and z=eD=2e(er+t). Let j=(e+1)/2 and v=hV+t, where V is the positive midpoint parameter. The exact residual identity is

[
v^2=z^2+1+z,4^j=z^2+1+z,2^{e+1}.
]

Because e and r are odd while t is odd, er+t is even. Put

[
s=(er+t)/2,qquad z=4es.
]

Then s is a positive integer and 2s is congruent to t modulo e. Equivalently, r=(2s-t)/e is a positive odd integer.

## Exact factorization

Set a=2^e and define

[
x=a+z-v,qquad y=a+z+v.
]

The identity above gives

[
(a+z)^2-v^2
=a^2+2az+z^2-(z^2+1+2az)
=a^2-1.
]

Therefore

[
oxed{xy=2^{2e}-1},qquad
oxed{x+y=2^{e+1}+8es},qquad
oxed{y-x=2v}.
]

Both x and y are positive: y is immediate, while xy=2^{2e}-1>0 forces x>0. Since their product is odd, both are odd. In particular x<y, and each is a positive divisor of the Mersenne-type integer 2^{2e}-1.

This is an exact equivalence, not just a necessary estimate. Conversely, suppose e is positive odd, s>0, t in {-1,+1}, 2s congruent to t modulo e, and x<y are positive integers satisfying

[
xy=2^{2e}-1,qquad x+y=2^{e+1}+8es.
]

The product is odd, so x and y are odd. Define v=(y-x)/2>0, z=4es, and r=(2s-t)/e. Then r is a positive odd integer, z=2e(er+t), and x=2^e+z-v, y=2^e+z+v. Consequently

[
v^2=(2^e+z)^2-xy=z^2+1+z,2^{e+1}.
]

Thus the residual square equation together with its source congruence is equivalent to finding a divisor pair of 2^{2e}-1 with the specified sum. The two factors 2^e-1 and 2^e+1 give the degenerate z=0 pair; the research lane has z>0 and therefore concerns nontrivial divisor pairs.

## Why this is useful

The previous regulator and square-sieve approaches studied the equation as a square value in a varying quadratic field. The new form moves the arithmetic to divisors of the explicit integer

[
2^{2e}-1=(2^e-1)(2^e+1),
]

with a sum pinned to one residue class modulo 8e and, more precisely, with 2s congruent to plus or minus one modulo e. This exposes the factorization of the two cyclotomic halves and makes multiplicative-order restrictions on prime divisors of x and y directly available.

For a prime power p^a dividing e, the condition on s pins the sum modulo 8p^a. A promising next step is to combine this with the exact orders of 2 modulo each prime divisor of x and y, then use the already established sparse-support information liminf phi(e)/e >= 3/4. No unconditional exclusion follows from the factorization alone: the finite examples below show that the divisor-pair congruence has solutions for small e.

## Finite exact regression

The companion script enumerates every factor pair x<y of 2^{2e}-1 for 1<=e<=20. It checks the reconstructed square identity for every pair, verifies that z=0 occurs only for (2^e-1,2^e+1), and filters the source congruence. The run checked 594 factor pairs and found 8 nontrivial pairs satisfying the source congruence:

| e | x | y | z | s | t | r |
|---:|---:|---:|---:|---:|---:|---:|
| 3 | 1 | 63 | 24 | 2 | +1 | 1 |
| 5 | 3 | 341 | 140 | 7 | -1 | 3 |
| 7 | 43 | 381 | 84 | 3 | -1 | 1 |
| 9 | 27 | 9709 | 4356 | 121 | -1 | 27 |
| 11 | 89 | 47127 | 21560 | 490 | +1 | 89 |
| 13 | 3 | 22369621 | 11176620 | 214935 | -1 | 33067 |
| 15 | 1057 | 1015839 | 475680 | 7928 | +1 | 1057 |
| 19 | 3 | 91625968981 | 45812460204 | 602795529 | -1 | 63452161 |

These are only arithmetic tuples. They do not establish that the associated p,q are prime, satisfy all earlier order conditions, or occur in an original determinant counterexample. The test is finite and is not evidence for an unbounded classification.

## Formal and computational artifacts

- Lean factorization and positivity certificate: ../sims/DivisorPair14.lean. It was checked with Lean 4.36.0-rc2, with no sorry or custom axioms.
- Exact finite factor-pair regression: ../sims/check_divisor_pair14.py, using standard-library integer arithmetic only.
- CI is configured on the dedicated branch ci/agent14-mersenne-divisor-pair; the reusable legacy branch ci/agent14 is preserved because it contains unrelated historical work.

## Remaining proof obligation

Classify or exclude positive factor pairs of 2^{2e}-1 with x+y=2^{e+1}+8es and 2s congruent to plus or minus one modulo e, under the established odd e and sparse prime-support constraints. The result remains a partial reduction; the literal determinant problem and verified solution count are unchanged.
