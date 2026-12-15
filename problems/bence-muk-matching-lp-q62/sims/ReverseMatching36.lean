import Lean

namespace ReverseMatching36

-- The two matching orientations allow pointwise sorting of the lane costs.
theorem sort_lanes (h a b c d : Int)
    (hab : h ≤ a + b) (hcd : h ≤ c + d) :
    h ≤ min a c + max b d := by
  by_cases hac : a ≤ c
  · rw [Int.min_eq_left hac]
    have hb : b ≤ max b d := Int.le_max_left _ _
    omega
  · have hca : c ≤ a := by omega
    rw [Int.min_eq_right hca]
    have hd : d ≤ max b d := Int.le_max_right _ _
    omega

theorem sort_lowers (p q a b : Int) (hpq : p ≤ q)
    (hpa : p ≤ a) (hqb : q ≤ b) :
    p ≤ min a b ∧ q ≤ max a b := by
  constructor
  · exact Int.le_min.mpr ⟨hpa, Int.le_trans hpq hqb⟩
  · exact Int.le_trans hqb (Int.le_max_right _ _)

theorem residual_cover_iff (h p q a b : Int)
    (ha : 0 ≤ a) (hb : 0 ≤ b) :
    h ≤ (p+a)+(q+b) ↔ max 0 (h-p-q) ≤ a+b := by
  constructor
  · intro hh
    exact Int.max_le.mpr ⟨by omega, by omega⟩
  · intro hh
    have H : h-p-q ≤ max 0 (h-p-q) := Int.le_max_right _ _
    omega

theorem truncation (y a b cap : Int)
    (hy : y ≤ cap) (ha : 0 ≤ a) (hb : 0 ≤ b)
    (hc : 0 ≤ cap) (h : y ≤ a+b) :
    y ≤ min a cap + min b cap := by
  by_cases h1 : a ≤ cap <;> by_cases h2 : b ≤ cap
  · rw [Int.min_eq_left h1, Int.min_eq_left h2]; omega
  · rw [Int.min_eq_left h1, Int.min_eq_right (by omega : cap ≤ b)]; omega
  · rw [Int.min_eq_right (by omega : cap ≤ a), Int.min_eq_left h2]; omega
  · rw [Int.min_eq_right (by omega : cap ≤ a), Int.min_eq_right (by omega : cap ≤ b)]; omega

-- A finite minimum envelope preserves any demand which increases in both
-- coordinates. This is the pointwise step after choosing minimizers.
theorem envelope_step (h h' a b : Int) (hm : h ≤ h')
    (hf : h' ≤ a+b) : h ≤ a+b := Int.le_trans hm hf

theorem pair_weight (p q d : Int) (hp : p ≤ d) (hq : q ≤ d) :
    max p q ≤ d := Int.max_le.mpr ⟨hp, hq⟩

-- Sum of nonpositive weighted rows is nonpositive. This is the arithmetic
-- core of the external, arbitrary-precision certificate replay.
def weightedRows : List (Int × Int) → Int
  | [] => 0
  | (a,b) :: xs => a*b + weightedRows xs

theorem weightedRows_nonpos (xs : List (Int × Int))
    (h : ∀ z ∈ xs, 0 ≤ z.1 ∧ z.2 ≤ 0) : weightedRows xs ≤ 0 := by
  induction xs with
  | nil => simp [weightedRows]
  | cons z zs ih =>
    have hz := h z (by simp)
    have hr : ∀ w ∈ zs, 0 ≤ w.1 ∧ w.2 ≤ 0 := by
      intro w hw
      exact h w (by simp [hw])
    have ht := ih hr
    have hz' : z.1*z.2 ≤ 0 := Int.mul_nonpos_of_nonneg_of_nonpos hz.1 hz.2
    simp only [weightedRows]
    omega

theorem certificate (D objective load : Int) (hD : 0 < D)
    (hl : load ≤ 0) (hc : 0 ≤ D*objective + load) : 0 ≤ objective := by
  by_cases hn : 0 ≤ objective
  · exact hn
  · have hneg : objective < 0 := by omega
    have hp : D*objective < 0 := Int.mul_neg_of_pos_of_neg hD hneg
    omega

-- The last-block latest-completion threshold check: before its first
-- selected position the excess decreases; afterwards it is bounded by the
-- final excess because each remaining position is selected.
theorem late_suffix_after (excess final remaining : Int)
    (hr : 0 ≤ remaining) (hf : final = excess + 2*remaining)
    (hn : final ≤ 0) : excess ≤ 0 := by omega

theorem late_suffix_before (initial excess skipped : Int)
    (hs : 0 ≤ skipped) (hi : initial ≤ 0)
    (he : excess = initial-skipped) : excess ≤ 0 := by omega

#print axioms sort_lanes
#print axioms sort_lowers
#print axioms residual_cover_iff
#print axioms truncation
#print axioms envelope_step
#print axioms pair_weight
#print axioms weightedRows_nonpos
#print axioms certificate
#print axioms late_suffix_after
#print axioms late_suffix_before

end ReverseMatching36
