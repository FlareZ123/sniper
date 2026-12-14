import Std

namespace Agent3DivisibilityReserve

theorem sum_le_length_mul (xs : List Nat) (B : Nat)
    (h : ∀ x ∈ xs, x ≤ B) : xs.sum ≤ xs.length * B := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
      have hx : x ≤ B := h x (by simp)
      have ht : ∀ y ∈ xs, y ≤ B := by
        intro y hy
        exact h y (by simp [hy])
      have hi := ih ht
      rw [List.sum_cons, List.length_cons, Nat.add_mul]
      omega

/-- A refund of d units, using tokens of mass at most half a unit,
    necessarily contains at least 2*d tokens. -/
theorem refund_token_count (d cap unit : Nat) (coins : List Nat)
    (hcap : ∀ x ∈ coins, x ≤ cap) (hcapPos : 0 < cap)
    (hscale : 2 * cap ≤ unit) (hmass : d * unit ≤ coins.sum) :
    2 * d ≤ coins.length := by
  have hsum := sum_le_length_mul coins cap hcap
  have htotal : d * unit ≤ coins.length * cap := Nat.le_trans hmass hsum
  have hmul : d * (2 * cap) ≤ d * unit := Nat.mul_le_mul_left d hscale
  have hrewrite : d * (2 * cap) = (2 * d) * cap := by
    calc
      d * (2 * cap) = (d * 2) * cap := by simp [Nat.mul_assoc]
      _ = (2 * d) * cap := by rw [Nat.mul_comm d 2]
  have hbound : (2 * d) * cap ≤ coins.length * cap := by
    rw [← hrewrite]
    exact Nat.le_trans hmul htotal
  exact Nat.le_of_mul_le_mul_right hbound hcapPos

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

/-- The refund remaining after the d largest lower-rank tokens are selected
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

#print axioms refund_token_count
#print axioms scale_divides
#print axioms top_refund_remainder_multiple

end Agent3DivisibilityReserve
