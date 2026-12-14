import Std

namespace Agent3DivisibilityReserve

/-- Adjacent divisibility propagates to all ordered pairs of ranks. -/
theorem scale_divides {w : Nat → Nat}
    (hstep : ∀ r, w r ∣ w (r + 1)) :
    ∀ a b, a ≤ b → w a ∣ w b := by
  intro a b hab
  induction b with
  | zero =>
      have ha : a = 0 := by omega
      subst a
      exact Nat.dvd_refl _
  | succ b ih =>
      by_cases h : a ≤ b
      · exact Nat.dvd_trans (ih h) (by simpa using hstep b)
      · have ha : a = b + 1 := by omega
        subst a
        exact Nat.dvd_refl _

/-- Positive units on a divisibility scale are nondecreasing. -/
theorem scale_monotone {w : Nat → Nat}
    (hstep : ∀ r, w r ∣ w (r + 1))
    (hpos : ∀ r, 0 < w r) :
    ∀ r, w r ≤ w (r + 1) := by
  intro r
  rcases hstep r with ⟨k, hk⟩
  have hkpos : 0 < k := by
    by_cases hk0 : k = 0
    · rw [hk0] at hk
      simp at hk
      have hp := hpos (r + 1)
      omega
    · omega
  rw [hk]
  exact Nat.le_mul_of_pos_right (w r) hkpos

/-- If a tail violates a residual cap by at most d, the d largest tokens
    contain enough tail members to repair that violation. -/
theorem top_d_covers_cap_violation (d tailCount cap : Nat)
    (h : tailCount ≤ cap + d) :
    tailCount - cap ≤ min d tailCount := by
  omega

/-- The exact refund remaining after selecting the d largest lower-rank tokens
    is still divisible by their smallest rank unit. -/
theorem top_refund_remainder_multiple (base topMass target : Nat)
    (hbase : base ∣ target) (htop : base ∣ topMass)
    (hle : topMass ≤ target) : base ∣ target - topMass := by
  by_cases hb : base = 0
  · subst base
    simp at hbase htop
    simp [hbase, htop]
  · have hpos : 0 < base := Nat.pos_of_ne_zero hb
    rcases hbase with ⟨k, hk⟩
    rcases htop with ⟨j, hj⟩
    have hmul : base * j ≤ base * k := by
      simpa [hj, hk] using hle
    have hjk : j ≤ k := Nat.le_of_mul_le_mul_left hmul hpos
    refine ⟨k-j, ?_⟩
    rw [hk, hj]
    rw [← Nat.mul_sub_left_distrib base k j]

#print axioms scale_divides
#print axioms scale_monotone
#print axioms top_d_covers_cap_violation
#print axioms top_refund_remainder_multiple

end Agent3DivisibilityReserve
