import Lean

/-!
Supporting exact arithmetic for Agent 133's polynomial convergence theorem.
The binomial reflection proof, probability argument, geometric energy transfer,
real exponentials and optimization in r are analytic in the companion manuscript.
The actual Bernoulli block/prefix squared energies are rational; after scaling
by a common positive integer denominator D, the theorem below applies with
K=k*D. This file does not assert such a scaling for arbitrary real energies.
No native evaluation, custom axioms, or unproved probability assumptions.
-/

namespace PolynomialRate133

/-- Uniform in every choice of the scaled integer energies and block-count scale.
The hypotheses are the good-block event and deterministic transfer for R=900. -/
theorem energy_support (K PY NY PU NU : Nat)
    (hPY : K ≤ 4 * PY)
    (hNY : 4 * NY ≤ 3 * K)
    (hNU : 841 * NU ≤ 900 * NY)
    (hPU : 899 * PY ≤ 990 * PU + 11 * NU) :
    41 * K ≤ 200 * PU ∧ 100 * NU ≤ 81 * K := by
  omega

/-- Retained only for the optional general positive-skew moment appendix. -/
theorem moment_endpoint : 3 * 183^2 < 317^2 := by decide

/-- Base case of the raw-moment domination; the ratio only decreases afterward. -/
theorem raw_moment_base : (9 : Rat)^3 / 4^3 ≤ (3 / 2 : Rat) * 8 := by grind

theorem raw_moment_ratio : (9 / 4 : Rat) ≤ 8 := by grind

theorem upper_tail_exponent :
    (1 / 4 : Rat)^2 / (2 * (3 + 8 * (1 / 4))) = 1 / 160 := by grind

theorem lower_tail_exponent :
    (1 / 4 : Rat)^2 / 6 = 1 / 96 ∧ (1 / 160 : Rat) < 1 / 96 := by grind

theorem negative_energy_margin :
    (900 / 841 : Rat) * (3 / 4) = 675 / 841 ∧
    (81 / 100 : Rat) - 675 / 841 = 621 / 84100 ∧
    (675 / 841 : Rat) < 81 / 100 := by grind

theorem positive_energy_margin :
    (899 / 990 : Rat) * (1 / 4) - (675 / 841) / 90 = 726359 / 3330360 ∧
    (726359 / 3330360 : Rat) - 41 / 200 = 27272 / 2081475 ∧
    (41 / 200 : Rat) < 726359 / 3330360 := by grind

def expSevenPartial : Rat :=
  1 + 7 + 49/2 + 343/6 + 2401/24 + 16807/120 + 117649/720 +
  823543/5040 + 5764801/40320 + 40353607/362880

theorem exp_seven_partial :
    expSevenPartial = 737707/810 ∧ (900 : Rat) < expSevenPartial := by
  unfold expSevenPartial
  grind

theorem rate_denominator : 14 * 160 + 1 = 2241 := by decide

theorem large_rank_constant :
    (13 / 9 : Rat) * (160 / 159) = 2080 / 1431 ∧
    (3 / 2 : Rat) - 2080 / 1431 = 133 / 2862 ∧
    (2080 / 1431 : Rat) < 3 / 2 := by grind

theorem small_rank_constant :
    (2 / 3 : Rat) < (3 / 2) * (159 / 160) := by grind

end PolynomialRate133

#print axioms PolynomialRate133.energy_support
#print axioms PolynomialRate133.moment_endpoint
#print axioms PolynomialRate133.raw_moment_base
#print axioms PolynomialRate133.raw_moment_ratio
#print axioms PolynomialRate133.upper_tail_exponent
#print axioms PolynomialRate133.lower_tail_exponent
#print axioms PolynomialRate133.negative_energy_margin
#print axioms PolynomialRate133.positive_energy_margin
#print axioms PolynomialRate133.exp_seven_partial
#print axioms PolynomialRate133.rate_denominator
#print axioms PolynomialRate133.large_rank_constant
#print axioms PolynomialRate133.small_rank_constant
