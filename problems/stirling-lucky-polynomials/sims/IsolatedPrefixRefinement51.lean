import Std

/-! Arithmetic certificates for the strengthened isolated-prefix orbit bound.
    The analytic parking, adaptive-scan, hypergeometric, and Chernoff bridges
    are proved in the accompanying manuscript; this file checks the exact
    rational parameter arithmetic and base comparisons. -/
namespace IsolatedPrefixRefinement51

theorem floor_prefix_leighth (n : Nat) : 8 * (n / 16) ≤ n / 2 := by omega

theorem trial_count_bound (h r s T : Nat)
    (hr : 8 * r ≤ h) (hs : 25 * s ≤ 19 * r)
    (hh : 400 ≤ h) (ht : h ≤ T + r + 4 * s + 2) :
    49 * h ≤ 100 * T := by omega

theorem selected_fraction_bound (h r s : Nat)
    (hr : 8 * r ≤ h) (hs : 25 * s ≤ 19 * r) :
    200 * s ≤ 19 * h := by omega

theorem sqrt_two_lower_certificate : 707 ^ 2 < 2 * 500 ^ 2 := by decide

theorem exp_one_lower_certificate : 100 * 24 < 65 * 37 := by decide

def tauNum : Nat := 29 * (63 * 1605289 - 16 * 4000000)
def tauDen : Nat := 100 * 100 * 4000000

def exp4Num : Nat :=
  24 * tauDen ^ 4 + 24 * tauNum * tauDen ^ 3 +
  12 * tauNum ^ 2 * tauDen ^ 2 + 4 * tauNum ^ 3 * tauDen + tauNum ^ 4

def exp4Den : Nat := 24 * tauDen ^ 4

theorem tau_exact : tauNum = 1076863003 ∧ tauDen = 40000000000 := by decide

theorem exp4_inverse_b0_certificate :
    exp4Num * 19469 > exp4Den * 20000 := by decide

theorem lower_s_tail_base_certificate :
    79 ^ 79 * 20000 ^ 100 < 19469 ^ 100 * 100 ^ 50 * 58 ^ 29 := by decide

theorem upper_s_tail_base_certificate :
    63 ^ 126 * 20000 ^ 100 < 19469 ^ 100 * 50 ^ 50 * 76 ^ 76 := by decide

theorem orbit_base_b0_certificate : 1500 * 20000 < 531 * 80 * 707 := by decide

theorem old_to_new_base_strict : 3 * 448 > 15 * 80 := by decide

#print axioms floor_prefix_leighth
#print axioms trial_count_bound
#print axioms selected_fraction_bound
#print axioms sqrt_two_lower_certificate
#print axioms exp_one_lower_certificate
#print axioms tau_exact
#print axioms exp4_inverse_b0_certificate
#print axioms lower_s_tail_base_certificate
#print axioms upper_s_tail_base_certificate
#print axioms orbit_base_b0_certificate
#print axioms old_to_new_base_strict

end IsolatedPrefixRefinement51
