import Std

set_option maxRecDepth 10000
set_option maxHeartbeats 0

namespace ThirteenMinimum56

-- All numbers are the exact incidence bounds, not a geometric formalization.
theorem projection_budget :
    90 + 90 * 89 / 12 = 757 ∧
    2380 - 757 = 1623 ∧
    3 * 1623 > 4095 ∧
    30941 - 757 > 4095 := by decide

theorem weighted_excess_bound (e J : Nat) (hJ : J ≤ 4)
    (h : 6 * e ≤ 42 + J) : e ≤ 7 := by omega

theorem strict_residual_budget (e J : Nat) (hJ : J ≤ 4)
    (h : 7 * e ≤ 30 + J) : e ≤ 4 ∧ 6 + 14 * e + 78 < 183 := by omega

theorem tangent_budget (e : Nat) (h : e ≤ 6) : 7 + 14 * e + 91 < 183 := by omega

theorem defect_upper (e J D : Nat) (hJ : J ≤ 4)
    (h : D + 78 * e = 546 + 13 * J) : D + 78 * e ≤ 598 := by omega

theorem maximal_defect (J D : Nat) (hJ : J ≤ 4)
    (h : D + 78 * 7 = 546 + 13 * J) : D = 13 * J ∧ D ≤ 52 := by omega

theorem intermediate_count (I : Nat) (h : 6 * I ≤ 52) : I ≤ 8 := by omega

theorem intermediate_clean_lines (a n : Nat) (ha : 1 ≤ a ∧ a ≤ 6)
    (hn : n = 2 * (7 - a)) (h : 7 * n ≤ 27) : a = 6 := by omega

theorem intermediate_congruence (I F : Nat) (hi : 1 ≤ I ∧ I ≤ 8)
    (h : 6 * I + 7 * F = 189) : I = 7 := by omega

theorem intermediate_impossible (J K : Nat) : 42 + 13 * K ≠ 13 * J := by omega

theorem weight_two_impossible (e D : Nat) (he : e ≤ 6)
    (hD : D + 78 * e ≤ 598) (h : 36 + 114 * (12 - e) ≤ D) : False := by omega

theorem weight_three_impossible (e D : Nat) (he : e ≤ 6)
    (hD : D + 78 * e ≤ 598) (h : 90 + 64 * (11 - e) ≤ D) : False := by omega

theorem full_normal_count (e F : Nat) (he : e ≤ 6)
    (h : 7 * F = 98 + 13 * e) : e = 0 ∧ F = 14 := by omega

-- Cost of a concentrated/split rich normal, all its positive parts >= 2.
-- These are all integer partitions of weights 2..5 with parts >= 2.
theorem rich_part_cost :
    2 * (7 - 2) + 13 * (2 * 1) = 36 ∧
    3 * (7 - 3) + 13 * (3 * 2) = 90 ∧
    4 * (7 - 4) + 13 * (2 * 1 + 2 * 1) = 64 ∧
    4 * (7 - 4) + 13 * (4 * 3) ≥ 64 ∧
    5 * (7 - 5) + 13 * (2 * 1 + 3 * 2) = 114 ∧
    5 * (7 - 5) + 13 * (5 * 4) ≥ 114 ∧
    36 + 90 ≥ 114 := by decide

-- Range test for the Radon-polynomial argument: every nonconstant
-- quadratic image in F13 contains a residue outside the interval [0,7].
theorem quadratic_range : ∀ a c : Fin 13, a ≠ 0 →
    ∃ x : Fin 13, 7 < (a * x * x + c).val := by decide

-- Shifted quadratic central-fibre identities, using addition only.
theorem quadratic_central : ∀ a b c : Fin 13,
    a + b = c → a*a + b*b = c*c → a = 0 ∨ b = 0 := by decide

theorem split_central : ∀ a b c : Fin 13,
    a + b = c → a*a + b*b = c*c + 1 →
    a*a*a + b*b*b = c*c*c →
    a*a*a*a + b*b*b*b = c*c*c*c + 1 → False := by decide

#print axioms projection_budget
#print axioms weighted_excess_bound
#print axioms strict_residual_budget
#print axioms tangent_budget
#print axioms defect_upper
#print axioms maximal_defect
#print axioms intermediate_count
#print axioms intermediate_clean_lines
#print axioms intermediate_congruence
#print axioms intermediate_impossible
#print axioms weight_two_impossible
#print axioms weight_three_impossible
#print axioms full_normal_count
#print axioms rich_part_cost
#print axioms quadratic_range
#print axioms quadratic_central
#print axioms split_central

end ThirteenMinimum56
