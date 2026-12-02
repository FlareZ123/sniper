import Lean

namespace SpiderCompressed

/-- The extra mixed-arm penalty is nonnegative, including the terminal
right-label duplicate. -/
theorem penalty_nonnegative (c e X Y : Int)
    (hc0 : 0 ≤ c) (hc1 : c ≤ 1) (he : e = 0 ∨ e = 1)
    (hX : 1 ≤ X) (hY : 1 ≤ Y)
    (hterminal : e = 1 → 1+c ≤ Y) :
    0 ≤ min X Y - c - e * (if Y ≤ X then 1 else 0) := by
  rcases he with he | he
  · subst e
    simp
    omega
  · subst e
    have ht := hterminal rfl
    by_cases h : Y ≤ X
    · simp [h, Int.min_eq_right h]
      omega
    · simp [h, Int.min_eq_left (by omega : X ≤ Y)]
      omega

/-- The two summands in the doubled weighted affine improvement are
nonnegative when replacing a mixed step by the heavier left side. -/
theorem weighted_slack_nonnegative (a b x y X Y R mu : Int)
    (ha : 0 < a) (hab : b ≤ a) (hy : 0 ≤ y) (hY : y < Y)
    (hm : 0 ≤ mu)
    (hR : 2*X+2*(Y-y)+y+mu ≤ R+x) :
    0 ≤ a*(R+x-2*X-2*(Y-y)) + 2*(a-b)*(Y-y) := by
  have h1 := Int.mul_nonneg (show 0 ≤ a by omega)
    (show 0 ≤ R+x-2*X-2*(Y-y) by omega)
  have h2 := Int.mul_nonneg (show 0 ≤ 2*(a-b) by omega)
    (show 0 ≤ Y-y by omega)
  omega

/-- Equality can occur only for equal downstream weights and zero
unmodified input and penalty. -/
theorem weighted_slack_positive (a b x y X Y R mu : Int)
    (ha : 0 < a) (hab : b ≤ a) (hy : 0 ≤ y) (hY : y < Y)
    (hm : 0 ≤ mu)
    (hR : 2*X+2*(Y-y)+y+mu ≤ R+x)
    (hstrict : b < a ∨ 0 < y+mu) :
    0 < a*(R+x-2*X-2*(Y-y)) + 2*(a-b)*(Y-y) := by
  rcases hstrict with h | h
  · have h1 := Int.mul_nonneg (show 0 ≤ a by omega)
      (show 0 ≤ R+x-2*X-2*(Y-y) by omega)
    have h2 := Int.mul_pos (show 0 < 2*(a-b) by omega)
      (show 0 < Y-y by omega)
    omega
  · have h1 := Int.mul_pos ha (show 0 < R+x-2*X-2*(Y-y) by omega)
    have h2 := Int.mul_nonneg (show 0 ≤ 2*(a-b) by omega)
      (show 0 ≤ Y-y by omega)
    omega

/-- Algebraic identity relating the factored slack to the actual
weighted objective difference (all weights doubled). -/
theorem weighted_identity (a b x y X Y R : Int) :
    a*(R+x-2*X-2*(Y-y)) + 2*(a-b)*(Y-y) =
    a*(R+x) + 2*b*y - 2*a*X - 2*b*Y := by
  simp only [Int.mul_add, Int.mul_sub, Int.sub_mul]
  -- Associate the constant products, then use linear arithmetic.
  simp only [Int.mul_comm, Int.mul_left_comm]
  omega

end SpiderCompressed

#print axioms SpiderCompressed.penalty_nonnegative
#print axioms SpiderCompressed.weighted_slack_nonnegative
#print axioms SpiderCompressed.weighted_slack_positive
#print axioms SpiderCompressed.weighted_identity
