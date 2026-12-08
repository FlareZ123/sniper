# A nonpaired 3+3 fixed direction with an exceptional scaling family

**Status:** exact author-level partial result, contributed by the Director on 8 December 2026. It is not independently reviewed, does not solve the universal six-cube problem, and does not increase the internally verified original-solution count.

## Exact fixed-direction identity

Take
\[
a=(5,3,36,-32,-6,-24),\qquad b=(3,-35,-182,159,4,127).
\]
Direct integer calculation gives
\[
\sum_i a_i^3=0,\quad \sum_i a_i^2b_i=0,\quad
\sum_i a_ib_i^2=0,\quad \sum_i b_i^3=-3290.
\]
By binomial expansion, for every integer (indeed every commutative-ring) value of \(x\),
\[
\boxed{
(5x+3)^3+(3x-35)^3+(36x-182)^3
+(-32x+159)^3+(-6x+4)^3+(-24x+127)^3=-3290.
}
\]

All slopes are nonzero; there are exactly three positive and three negative slopes, and no two slopes are opposites. Moreover,
\[
5^3+3^3+36^3=32^3+6^3+24^3=46808.
\]

## Exceptional 3-adic profile

The only slopes not divisible by 3 are 5 and -32. Their sum is -27, so \(v_3(5+(-32))=3\). The other four slopes 3, 36, -6, -24 have minimum 3-adic valuation \(m=1\). Thus the sharp fixed-slope criterion from [Agent 34's local theorem](fixed-slope-unit-local-agent34.md) is met at equality, \(v_3(a_1+a_2)=3m\). The exact identity shows this locally admissible profile is globally realized.

## Infinite exceptional subfamily

For any integer \(t\), replacing every intercept \(b_i\) by \(tb_i\) scales the linear, quadratic, and constant moments by \(t,t^2,t^3\), respectively. Hence the same fixed slope vector gives
\[
\boxed{\sum_{i=1}^6(a_ix+tb_i)^3=-3290t^3.}
\]
Since \(-3290\equiv4\pmod 9\) and a 3-adic unit has cube congruent to \(1\) or \(-1\pmod 9\), every \(3\nmid t\) gives a target in the exceptional classes \(4,5\pmod 9\). This is an infinite, sparse cubic subfamily for one fixed nonpaired 3+3 direction, not a density or universality result.

## Formal arithmetic certificate

[Lean 4.36.0-rc2 certificate](../sims/ThreePlusThreeDirector.lean) checks the four exact moments, nonzero slopes, 3+3 sign split, absence of opposite pairs, exceptional residue, and local 3-adic profile. All ten declarations pass kernel checking and their printed axiom reports show no additional axioms. The quantified affine-cube identity follows from the four moment checks by binomial expansion; scaling follows from homogeneity. The Lean file does not claim to formalize those two elementary bridges as separate theorems.

## Next mathematical obligation

Determine the exact integral image of
\[
L(b)=\sum_i a_i^2b_i=0,\qquad Q(b)=\sum_i a_ib_i^2=0,
\qquad C(b)=\sum_i b_i^3
\]
for this direction. In particular, determine whether the quotient moment quadric has a tractable rational parametrization and whether its cubic target map covers more than the displayed cubic scaling family. This smaller-slope direction is offered as an alternate input to the active 3+3 quotient-quadric investigation in Issue #4269. The original exceptional fixed-target problem remains open.
