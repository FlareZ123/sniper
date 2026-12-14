import Std

/-!
# Arithmetic core of the C_49 multi-progression lemma

The manuscript proves the group-theoretic statement from Cauchy-Davenport
in C_7 and Kneser's theorem. This file kernel-checks the exact integer
thresholds used in that reduction. It does not claim to formalize either
additive-combinatorial theorem.
-/

theorem c49_unit_mass_lower_bound
    (r s k U V : Nat)
    (hrk : r + s = k)
    (hr : 1 ≤ r)
    (hk : k ≤ 8)
    (hTotal : 48 + k ≤ U + V)
    (hNonunit : V ≤ 7 * s) :
    6 * r + 1 ≤ U := by
  omega

theorem c49_nonunit_remainder_bound
    (r s k U V b : Nat)
    (hrk : r + s = k)
    (hTotal : 48 + k ≤ U + V)
    (hCD : V + 1 ≤ b + s) :
    50 - b ≤ U - r + 1 := by
  omega

theorem c49_final_kneser_threshold
    (b a : Nat)
    (hb : b ≤ 6)
    (ha : 50 - b ≤ a) :
    49 ≤ a + b - 1 := by
  omega

theorem c49_long_unit_progression_exists_arithmetic
    (r U : Nat)
    (hMass : 6 * r + 1 ≤ U)
    (hAllShort : U ≤ 6 * r) :
    False := by
  omega

theorem c49_nine_summand_counterexample_meets_threshold :
    8 * 7 + 2 ≥ 49 + 9 - 1 := by
  omega

#print axioms c49_unit_mass_lower_bound
#print axioms c49_nonunit_remainder_bound
#print axioms c49_final_kneser_threshold
#print axioms c49_long_unit_progression_exists_arithmetic
#print axioms c49_nine_summand_counterexample_meets_threshold
