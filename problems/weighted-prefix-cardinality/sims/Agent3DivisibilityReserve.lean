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

/-- Mass of a finite descending-rank list. -/
def rankMass (w : Nat → Nat) : List Nat → Nat
  | [] => 0
  | r :: rs => w r + rankMass w rs

/-- Exact extraction: from a descending list of ranks at most s, a stock
    of mass at least a multiple of w_s has a prefix of exactly that mass. -/
theorem extract_prefix_multiple (w : Nat → Nat)
    (hstep : ∀ r, w r ∣ w (r + 1)) :
    ∀ s rs, List.Pairwise (fun x y => y ≤ x) rs →
      (∀ r ∈ rs, r ≤ s) →
      ∀ target, w s ∣ target → target ≤ rankMass w rs →
      ∃ picked rest, rs = picked ++ rest ∧ rankMass w picked = target := by
  intro s rs
  induction rs generalizing s with
  | nil =>
      intro hp hb target hdvd hmass
      have ht : target = 0 := by simp [rankMass] at hmass; omega
      refine ⟨[], [], by simp, ?_⟩
      simp [rankMass, ht]
  | cons r rs ih =>
      intro hp hb target hdvd hmass
      rcases List.pairwise_cons.mp hp with ⟨hphead, hptail⟩
      have hrs : r ≤ s := hb r (by simp)
      have htail : ∀ x ∈ rs, x ≤ r := hphead
      by_cases hzero : target = 0
      · refine ⟨[], r :: rs, by simp, ?_⟩
        simp [rankMass, hzero]
      · have hdivRS : w r ∣ w s := scale_divides hstep r s hrs
        have hdivTarget : w r ∣ target := Nat.dvd_trans hdivRS hdvd
        have htargetPos : 0 < target := by omega
        have hwrle : w r ≤ target := Nat.le_of_dvd htargetPos hdivTarget
        have hremDvd : w r ∣ target - w r :=
          top_refund_remainder_multiple (base := w r) (topMass := w r)
            (target := target) hdivTarget (Nat.dvd_refl _) (by omega)
        have hmassTail : target - w r ≤ rankMass w rs := by
          simp [rankMass] at hmass
          omega
        obtain ⟨picked, rest, hsplit, hpicked⟩ :=
          ih r hptail htail (target - w r) hremDvd hmassTail
        refine ⟨r :: picked, rest, ?_, ?_⟩
        · simp [hsplit]
        · simp [rankMass, hpicked]
          omega

/-- Count of entries in a descending-rank list at least threshold a. -/
def tailCount (a : Nat) (rs : List Nat) : Nat :=
  (rs.filter (fun r => decide (a ≤ r))).length

/-- The first d entries of a descending-rank list contain exactly the
    smaller of d and the full tail count for any rank threshold. -/
theorem take_tail_count (a d : Nat) (rs : List Nat)
    (hs : List.Pairwise (fun x y => y ≤ x) rs) :
    tailCount a (rs.take d) = min d (tailCount a rs) := by
  induction rs generalizing d with
  | nil => simp [tailCount]
  | cons r rs ih =>
      rcases List.pairwise_cons.mp hs with ⟨hhead, htail⟩
      by_cases h : a ≤ r
      · cases d with
        | zero => simp [tailCount]
        | succ d =>
            have hi := ih d htail
            simp [tailCount, h, hi, Nat.min_def]
            omega
      · have hnone : tailCount a rs = 0 := by
          unfold tailCount
          apply List.length_eq_zero.mpr
          apply List.filter_eq_nil.mpr
          intro x hx
          have hxle : x ≤ r := hhead x hx
          have hxnot : ¬ a ≤ x := by omega
          simp [hxnot]
        cases d with
        | zero => simp [tailCount]
        | succ d =>
            have hi := ih d htail
            have htakeZero : tailCount a (rs.take d) = 0 := by
              simpa [hnone] using hi
            simp [tailCount, h, htakeZero]

/-- If a lower unit does not divide the upper one, ceiling division leaves
    a positive remainder strictly smaller than the lower unit. -/
theorem nondivisible_ceiling_gap (a b : Nat) (ha : 0 < a)
    (hnot : ¬ a ∣ b) :
    0 < (b / a + 1) * a - b ∧ (b / a + 1) * a - b < a := by
  have hmodne : b % a ≠ 0 := by
    intro hzero
    exact hnot (Nat.dvd_iff_mod_eq_zero.mpr hzero)
  have hmodpos : 0 < b % a := by omega
  have hmodlt : b % a < a := Nat.mod_lt b ha
  have hdecomp : b = a * (b / a) + b % a := by omega
  constructor <;> omega

#print axioms scale_divides
#print axioms scale_monotone
#print axioms top_d_covers_cap_violation
#print axioms top_refund_remainder_multiple
#print axioms extract_prefix_multiple
#print axioms take_tail_count
#print axioms nondivisible_ceiling_gap

end Agent3DivisibilityReserve
