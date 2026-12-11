import Std

namespace MeteredSigned46

-- A nonnegative weighted sum preserves pointwise signed lower bounds.
theorem weighted_le (v w c : Nat → Int) (k : Nat)
    (hc : ∀ i, 0 ≤ c i) (h : ∀ i, v i ≤ w i) :
    (List.range k).foldl (fun s i => s + c i * v i) 0 ≤
    (List.range k).foldl (fun s i => s + c i * w i) 0 := by
  have aux (l : List Nat) (a b : Int) (hab : a ≤ b) :
      l.foldl (fun s i => s + c i * v i) a ≤
      l.foldl (fun s i => s + c i * w i) b := by
    induction l generalizing a b with
    | nil => exact hab
    | cons i l ih =>
      simp only [List.foldl_cons]
      apply ih
      exact Int.add_le_add hab (Int.mul_le_mul_of_nonneg_left (h i) (hc i))
  exact aux _ _ _ (by omega)

-- Signed lower rounding, including negative values.
theorem floor_lower (x d m : Int) (hd : 0 < d) :
    ((x*m)/d)*d ≤ x*m := by
  exact Int.ediv_mul_le _ (by omega)

-- A missing vacancy contributes its weight to the next vacancy.
theorem row_replacement (B g v w : Int) :
    B - g*v + g*w = B + g*(w-v) := by
  rw [Int.mul_sub]; omega

-- The uncertain coarse spillover is linear in r, so an endpoint minimizes it.
theorem spill_lower (c d r v w : Int) (hr : 0 ≤ r) (hrc : r ≤ c) :
    d*v + c * min 0 (w-v) ≤ d*v + r*(w-v) := by
  by_cases h : 0 ≤ w-v
  · rw [Int.min_eq_left h, Int.mul_zero]
    have hp := Int.mul_nonneg hr h
    omega
  · rw [Int.min_eq_right (by omega : w-v ≤ 0)]
    have hp := Int.mul_le_mul_of_nonpos_right hrc (by omega : w-v ≤ 0)
    omega

-- An interval containing each value encloses a nonnegative weighted sum
-- by the respective extrema of the row mass.
theorem mass_lower (lo w n t : Int) (hw₁ : n-t ≤ w) (hw₂ : w ≤ n) :
    (if lo < 0 then n*lo else (n-t)*lo) ≤ w*lo := by
  split
  · exact Int.mul_le_mul_of_nonpos_right hw₂ (by omega)
  · exact Int.mul_le_mul_of_nonneg_right hw₁ (by omega)

theorem mass_upper (hi w n t : Int) (hw₁ : n-t ≤ w) (hw₂ : w ≤ n) :
    w*hi ≤ (if hi > 0 then n*hi else (n-t)*hi) := by
  split
  · exact Int.mul_le_mul_of_nonneg_right hw₂ (by omega)
  · exact Int.mul_le_mul_of_nonpos_right hw₁ (by omega)

#print axioms weighted_le
#print axioms floor_lower
#print axioms row_replacement
#print axioms spill_lower
#print axioms mass_lower
#print axioms mass_upper
end MeteredSigned46
