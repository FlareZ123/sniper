import Std

set_option warningAsError true

namespace SolePresent65

theorem nonprincipal_energy (n k : Int) (hk : k < n) :
    2*n*k-k*k < n*n := by
  have hp : 0 < n-k := by omega
  have hh := Int.mul_pos hp hp
  have he : n*n-(2*n*k-k*k) = (n-k)*(n-k) := by grind
  omega

theorem strict_gap (n E c gap : Rat) (_hn : 0 < n)
    (hE : 0 ≤ E) (hEn : E < n*n) (_hc : 0 ≤ c) (hc1 : c ≤ 1)
    (hgap : gap*gap ≤ c*E) : gap*gap < n*n := by
  have hce : c*E ≤ 1*E := Rat.mul_le_mul_of_nonneg_right hc1 hE
  grind

theorem sum_lt_present (P q s D : Int) (_hP : 0 < P) (hq : 0 < q)
    (_hs : 0 < s) (hD : 0 < D) (hPD : P*P < D)
    (hgap : 2*(D*D) < (P*P)*(q*q)) (hsq : s*s ≤ 2*D) : s < q := by
  have hqq := Int.mul_pos hq hq
  have h1 := Int.mul_lt_mul_of_pos_right hPD hqq
  have h2 : (2*D)*D < (q*q)*D := by grind
  have h3 : 2*D < q*q := by
    by_cases h : 2*D < q*q
    · exact h
    · have h' : q*q ≤ 2*D := by omega
      have hh := Int.mul_le_mul_of_nonneg_right h' (show 0 ≤ D by omega)
      omega
  by_cases h : s < q
  · exact h
  · have hh := Int.mul_self_le_mul_self (show 0 ≤ q by omega) (show q ≤ s by omega)
    omega

theorem multiplier_too_large (P q s j gap : Int)
    (hq : 0 < q) (hP : 0 < P) (hs : P < s) (hj : 1 ≤ j)
    (hg : gap = (s*q)*j) (hbound : gap < P*q) : False := by
  have hp : 0 < s*q := Int.mul_pos (show 0 < s by omega) hq
  have h1 := Int.mul_le_mul_of_nonneg_left hj (show 0 ≤ s*q by omega)
  have h2 := Int.mul_lt_mul_of_pos_right hs hq
  omega

theorem opposite_signs (d a b j : Int) (hd : 3 ≤ d)
    (ha : a = 1 ∨ a = -1) (hb : b = 1 ∨ b = -1)
    (hm : a+b = d*j) : a+b = 0 := by
  by_cases hj : 0 < j
  · have hh := Int.mul_le_mul_of_nonneg_left (show 1 ≤ j by omega) (show 0 ≤ d by omega)
    omega
  · by_cases hk : j < 0
    · have hh := Int.mul_le_mul_of_nonneg_left (show j ≤ -1 by omega) (show 0 ≤ d by omega)
      omega
    · have h0 : j = 0 := by omega
      simp [h0] at hm
      exact hm

theorem single_slice_impossible (q s other : Rat)
    (hq : 1 < q) (ho : 0 ≤ other)
    (h : s*s = (q-1)+s*s+other) : False := by grind

#print axioms nonprincipal_energy
#print axioms strict_gap
#print axioms sum_lt_present
#print axioms multiplier_too_large
#print axioms opposite_signs
#print axioms single_slice_impossible
end SolePresent65
