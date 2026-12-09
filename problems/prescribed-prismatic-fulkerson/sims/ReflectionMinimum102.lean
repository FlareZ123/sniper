import Std

namespace ReflectionMinimum102

theorem displacement_bounds (h s R B : Int)
    (hs : 2 ≤ s) (hh : 1 ≤ h)
    (hr0 : 0 ≤ R) (hr1 : R ≤ 2*h)
    (hb0 : 2*s*h ≤ B) (hb1 : B ≤ (2*s+2)*h) :
    0 < B-R ∧ B-R ≤ (2*s+2)*h := by
  have hm := Int.mul_le_mul_of_nonneg_right (show 4 ≤ 2*s by omega) (show 0 ≤ h by omega)
  omega

theorem shift_two_ceiling (n : Nat) (hn : n % 2 = 1) :
    (n+5)/6 = (n+6)/6 := by omega

theorem shift_two_remainder (n : Nat) (hn : n % 2 = 1) :
    ∃ r : Nat, r ≤ 2 ∧ n+1+2*r=6*((n+6)/6) := by
  refine ⟨(6*((n+6)/6)-1-n)/2, ?_, ?_⟩ <;> omega

theorem shift_two_endpoint (n h r j : Int)
    (hr : 0 ≤ r ∧ r ≤ 2 ∧ r ≤ h) (hj : 1 ≤ j ∧ j < h)
    (he : n=6*h-1-2*r) :
    1 < 6*j-2*min j r-1 ∧ 6*j-2*min j r-1 < n := by omega

theorem gap_sum (t a b : Nat) (ht : 1 ≤ t) (ha : 1 ≤ a) (hb : 1 ≤ b)
    (hab : 2*t ≤ a+b) : t+1 ≤ min t a + min t b := by omega

theorem early_fixed_point_avoided (n s j : Int)
    (hs : 2 ≤ s) (hj : 0 ≤ j) (hjs : j ≤ s-1)
    (hn : 2*s*s+4*s+3 ≤ n) :
    s < n-(2*s*j-1) := by
  have hm := Int.mul_le_mul_of_nonneg_left hjs (show 0 ≤ 2*s by omega)
  rw [Int.mul_sub, Int.mul_one] at hm
  omega

theorem late_fixed_point_avoided (s h j : Int)
    (hs : 2 ≤ s) (hj : j < h) :
    s+1 < 2*(s+1)*(h-j) := by
  have hm := Int.mul_le_mul_of_nonneg_left (show 1 ≤ h-j by omega) (show 0 ≤ 2*(s+1) by omega)
  rw [Int.mul_one] at hm
  omega

#print axioms displacement_bounds
#print axioms shift_two_ceiling
#print axioms shift_two_remainder
#print axioms shift_two_endpoint
#print axioms gap_sum
#print axioms early_fixed_point_avoided
#print axioms late_fixed_point_avoided
end ReflectionMinimum102
