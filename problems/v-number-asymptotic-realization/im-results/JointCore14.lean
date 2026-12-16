import Std

theorem joint_core_bound (d t A B s w b : Int)
    (hd : 0 <= d) (ht0 : 0 <= t) (ht : t <= d)
    (hw : 0 <= w) (hA : 2*A <= 11*d+2)
    (hAS : A+2*s <= 11*d+3) (hs : s <= 3*(t+1))
    (hB : 2*B+15*w <= 27*d+6)
    (hb : 2*b+1 <= A*t+B+t+2*s*(d-t)+6*d+2*w) :
    4*b <= 11*d*d+43*d+4 := by
  have hf : 2*(A*t+2*s*(d-t)+t) <= 11*d*d+4*d := by
    by_cases hhalf : d <= 2*t
    · have h1 := Int.mul_le_mul_of_nonneg_right hA (show 0 <= 2*t-d by omega)
      have h2 := Int.mul_le_mul_of_nonneg_right (show 2*(A+2*s) <= 2*(11*d+3) by omega) (show 0 <= d-t by omega)
      simp only [Int.add_mul, Int.mul_add, Int.mul_sub] at h1 h2 ⊢
      grind
    · have h1 := Int.mul_le_mul_of_nonneg_right hA ht0
      have h2 := Int.mul_le_mul_of_nonneg_right (show 4*s <= 12*(t+1) by omega) (show 0 <= d-t by omega)
      by_cases hsmall : d <= 1
      · have htzero : t = 0 := by omega
        subst t
        have hd01 : d=0 ∨ d=1 := by omega
        rcases hd01 with h | h <;> subst d <;> simp at * <;> omega
      · have hd2 : 2 <= d := by omega
        have h3 := Int.mul_nonneg (show 0 <= d-2*t by omega) (show 0 <= 17*d-12*t-8 by omega)
        have h4 := Int.mul_nonneg (show 0 <= d by omega) (show 0 <= 5*d-8 by omega)
        simp only [Int.add_mul, Int.sub_mul, Int.mul_add, Int.mul_sub] at h1 h2 h3 h4 ⊢
        grind
  omega

theorem cycle_joint_budgets (h r u : Int)
    (hh : 1 <= h) (hr : 0 <= r ∧ r <= 2)
    (ho : (3*h+r)%2 = 1)
    (hu : u = h + (if r=2 then 1 else 0)) :
    2*(3*h+r-h) <= 5*u ∧
    2*(2*(3*h+r)-3*h+1) <= 9*u ∧
    r+2 <= 2*u := by
  have hr' : r=0 ∨ r=1 ∨ r=2 := by omega
  rcases hr' with h0 | h1 | h2 <;> simp_all <;> omega

#print axioms joint_core_bound
#print axioms cycle_joint_budgets
