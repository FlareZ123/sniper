import Std

set_option warningAsError true

namespace BalancedReduction65

-- The separated reduced projector diagonal lies in the constant line.
theorem diagonal_half (a b : Rat) (hab : a = b) (ht : a + b = 1) :
    a = 1/2 ∧ b = 1/2 := by grind

-- Right and left reciprocal eigenvectors; no conjugation hypothesis.
theorem reciprocal_projector (a b c d u v : Rat)
    (hr₁ : a + b*u = 1) (_hr₂ : c + d*u = u)
    (_hl₁ : a + v*c = 1) (hl₂ : b + v*d = v)
    (ht : a+d = 1) (huv : u*v = 1) :
    a = 1/2 ∧ d = 1/2 := by
  grind

theorem diag_gap_sq (u v gap off : Rat)
    (hoff : 0 ≤ off) (h : gap = (u-v)*(u-v) + 4*off) :
    (u-v)*(u-v) ≤ gap := by grind

theorem principal_gap (n g j : Int) (hn : 0 < n)
    (h0 : 0 < g) (h2 : g < 2*n) (hd : g = n*j) : g = n := by
  have hj : 0 < j := by
    by_cases h : 0 < j
    · exact h
    · have hj0 : j ≤ 0 := by omega
      have hh := Int.mul_nonpos_of_nonneg_of_nonpos (show 0 ≤ n by omega) hj0
      omega
  have hj1 : j < 2 := by
    by_cases h : j < 2
    · exact h
    · have hj2 : 2 ≤ j := by omega
      have hh := Int.mul_le_mul_of_nonneg_left hj2 (show 0 ≤ n by omega)
      omega
  have he : j = 1 := by omega
  simp [he] at hd
  exact hd

theorem full_divisor_contradiction (n p delta j : Int)
    (hn : 0 < n) (hp : 2 ≤ p) (hj : 1 ≤ j)
    (hd : delta = n*j) (hb : (p-1)*delta ≤ n-p) : False := by
  have h₁ := Int.mul_le_mul_of_nonneg_left hj (show 0 ≤ n by omega)
  have hdpos : 0 ≤ delta := by omega
  have h₂ := Int.mul_le_mul_of_nonneg_right (show 1 ≤ p-1 by omega) hdpos
  omega

theorem energy_two_pairs (x y : Int) (hx : x ≠ 0) (hy : y ≠ 0) :
    4 ≤ 2*(x*x) + 2*(y*y) := by
  have h₁ : 1 ≤ x*x := by
    by_cases hp : 0 < x
    · have hh := Int.mul_pos hp hp
      omega
    · have hn : x < 0 := by omega
      have hh := Int.mul_pos_of_neg_of_neg hn hn
      omega
  have h₂ : 1 ≤ y*y := by
    by_cases hp : 0 < y
    · have hh := Int.mul_pos hp hp
      omega
    · have hn : y < 0 := by omega
      have hh := Int.mul_pos_of_neg_of_neg hn hn
      omega
  omega

theorem energy_one_pair (z x : Int) (hx : x ≠ 0) (hz : z = -2*x) :
    4 ≤ z*z + 2*(x*x) := by
  have h₁ : 1 ≤ x*x := by
    by_cases hp : 0 < x
    · have hh := Int.mul_pos hp hp
      omega
    · have hn : x < 0 := by omega
      have hh := Int.mul_pos_of_neg_of_neg hn hn
      omega
  have hh : z*z = 4*(x*x) := by grind
  omega

#print axioms diagonal_half
#print axioms reciprocal_projector
#print axioms diag_gap_sq
#print axioms principal_gap
#print axioms full_divisor_contradiction
#print axioms energy_two_pairs
#print axioms energy_one_pair
end BalancedReduction65
