import Std

/- Integer inequalities in the stable upper-band optimization.
   Graph multidegrees and coefficient counting are analytic premises. -/
theorem comb_threshold_dominance (L r : Int)
    (hL : 2 ≤ L) (hr : 2*L^3+L ≤ r) :
    2*L^2 < r-L+1 ∧ L*(L-1)^2 < r-L+2 := by
  have h0 : 0 ≤ L := by omega
  have hL2 : 0 ≤ L^2 := Int.pow_nonneg h0
  have hL3 : 0 ≤ L^3 := Int.pow_nonneg h0
  have hpow : L^2 ≤ L^3 := by
    rw [show L^3 = L^2 * L by simp [Int.pow_succ]]
    simpa using Int.mul_le_mul_of_nonneg_left (show (1:Int) ≤ L by omega) hL2
  have hsquare : (L-1)^2 ≤ L^2 := by
    simpa only [show (L-1)^2 = (L-1)*(L-1) by simp [Int.pow_succ],
      show L^2 = L*L by simp [Int.pow_succ]] using
      Int.mul_le_mul (show L-1 ≤ L by omega) (show L-1 ≤ L by omega)
        (show 0 ≤ L-1 by omega) h0
  have hother : L*(L-1)^2 ≤ L^3 := by
    rw [show L^3 = L * L^2 by rw [show L^3 = L^2 * L by simp [Int.pow_succ], Int.mul_comm]]
    exact Int.mul_le_mul_of_nonneg_left hsquare h0
  omega

theorem comb_two_positive_parts (a b s : Int) (ha : 1 ≤ a) (hb : 1 ≤ b)
    (hs : a+b=s) : s-1 ≤ a*b := by
  have h := Int.mul_nonneg (show 0 ≤ a-1 by omega) (show 0 ≤ b-1 by omega)
  rw [Int.mul_sub, Int.sub_mul, Int.sub_mul] at h
  simp at h
  omega

theorem comb_two_parts_equality (a b s : Int) (ha : 1 ≤ a) (hb : 1 ≤ b)
    (hs : a+b=s) (he : a*b=s-1) : a=1 ∨ b=1 := by
  by_cases ha1 : a=1
  · exact Or.inl ha1
  by_cases hb1 : b=1
  · exact Or.inr hb1
  have hpos := Int.mul_pos (show 0 < a-1 by omega) (show 0 < b-1 by omega)
  rw [Int.mul_sub, Int.sub_mul, Int.sub_mul] at hpos
  simp at hpos
  omega

theorem comb_overlaps_exception (u lower upper cross k : Int)
    (hk : 3 ≤ k) (hu : lower+1 ≤ u)
    (hu2 : u ≤ upper-cross) (hc : k-2 ≤ cross)
    (hd : upper=lower+k-1) : u=lower+1 ∧ cross=k-2 := by omega

#print axioms comb_threshold_dominance
#print axioms comb_two_positive_parts
#print axioms comb_two_parts_equality
#print axioms comb_overlaps_exception
