import Std
namespace FiniteObstructions53
theorem cross_padding (M D s t : Int)
    (hM : D ≤ M) (hs : 0 ≤ s) (ht : 0 ≤ t)
    (h1 : M*t < D*s) (h2 : M*s < D*t) : False := by
  have h3 : D*t ≤ M*t := Int.mul_le_mul_of_nonneg_right hM ht
  have h4 : D*s ≤ M*s := Int.mul_le_mul_of_nonneg_right hM hs
  omega

theorem bounded_multiple (N x q : Int) (hN : 0 < N)
    (hlo : -N < x) (hhi : x < N) (hx : x = N*q) : x = 0 := by
  by_cases hq : q = 0
  · simp [hx, hq]
  · have hcases : q ≤ -1 ∨ 1 ≤ q := by omega
    rcases hcases with hneg | hpos
    · have h : N*q ≤ N*(-1) := Int.mul_le_mul_of_nonneg_left hneg (by omega)
      omega
    · have h : N*1 ≤ N*q := Int.mul_le_mul_of_nonneg_left hpos (by omega)
      omega

theorem incompatible_values (u v : Int) (h : 0 ≤ u+v)
    (hu : u < 0) (hv : v < 0) : False := by omega
theorem witness9 (a b c : Nat) : 5*a+6*b+8*c ≠ 9 := by omega
theorem witness7 (a b c : Nat) : 5*a+6*b+8*c ≠ 7 := by omega
theorem witness3 (a b c : Nat) : 5*a+6*b+8*c ≠ 3 := by omega

theorem weighted_exclusions (a b u v : Int) (ha : 0 < a) (hb : 0 < b)
    (hu : u < 0) (hv : v < 0) (h : 0 ≤ a*u+b*v) : False := by
  have h1 : a*u < 0 := Int.mul_neg_of_pos_of_neg ha hu
  have h2 : b*v < 0 := Int.mul_neg_of_pos_of_neg hb hv
  omega

#print axioms cross_padding
#print axioms bounded_multiple
#print axioms incompatible_values
#print axioms witness9
#print axioms witness7
#print axioms witness3
#print axioms weighted_exclusions
end FiniteObstructions53
