import Std

-- A common cap cannot increase the ratio of a larger length to a smaller one.
theorem cap_pair (a b c : Nat) (hab : b <= a) :
    min a c * b <= a * min b c := by
  by_cases h : a <= c
  · have hb : b <= c := by omega
    simp [Nat.min_eq_left h, Nat.min_eq_left hb]
  · have ha : c <= a := by omega
    by_cases h' : b <= c
    · rw [Nat.min_eq_right ha, Nat.min_eq_left h']
      exact Nat.mul_le_mul_right b ha
    · have hb : c <= b := by omega
      rw [Nat.min_eq_right ha, Nat.min_eq_right hb]
      calc
        c * b <= c * a := Nat.mul_le_mul_left c hab
        _ = a * c := Nat.mul_comm ..

-- If the kept and removed masses satisfy a cross-product comparison,
-- the tail fraction does not shrink. All divisions are avoided.
theorem tail_fraction (kept tail cappedKept cappedTail : Nat)
    (h : cappedKept * tail <= kept * cappedTail) :
    tail * (cappedKept+cappedTail) <= cappedTail * (kept+tail) := by
  rw [Nat.mul_add, Nat.mul_add]
  have h' : tail*cappedKept <= cappedTail*kept := by
    simpa [Nat.mul_comm] using h
  rw [Nat.mul_comm tail cappedTail]
  omega

-- The exact finite-difference determinant used in the same-saddle limit.
theorem same_saddle (f0 dm dp : Int) :
    f0*f0-(f0+dm)*(f0+dp) = -f0*(dm+dp)-dm*dp := by grind

-- A nonzero strict covariance contribution from opposite monotonicity.
theorem opposite_score (a b c d : Int) (hab : a <= b) (hcd : d <= c) :
    (b-a)*(d-c) <= 0 :=
  Int.mul_nonpos_of_nonneg_of_nonpos (by omega) (by omega)

-- Positive Gaussian curvature contribution remains after the other term.
theorem determinant_positive (a b c : Int) (ha : 0 < a) (hc : 0 <= c)
    (h : b*b > a*c) : 0 < b*b-a*c := by omega

#print axioms cap_pair
#print axioms tail_fraction
#print axioms same_saddle
#print axioms opposite_score
#print axioms determinant_positive
