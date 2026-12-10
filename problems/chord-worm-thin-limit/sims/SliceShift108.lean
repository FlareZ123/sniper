import Lean
set_option warningAsError true
namespace SliceShift108

/-- The nonempty finite interval intersection criterion, at rational coefficients. -/
theorem shift_iff_pairwise (lo hi : List Rat) (l : Rat)
    (hl : lo.max? = some l) :
    (∃ s : Rat, (∀ a ∈ lo, a ≤ s) ∧ (∀ b ∈ hi, s ≤ b)) ↔
    (∀ a ∈ lo, ∀ b ∈ hi, a ≤ b) := by
  constructor
  · rintro ⟨s, hs, ht⟩ a ha b hb
    exact Rat.le_trans (hs a ha) (ht b hb)
  · intro h
    have H := List.max?_eq_some_iff.mp hl
    exact ⟨l, H.2, fun b hb => h l H.1 b hb⟩

/-- An allowed shift interval can be inserted as an additional pair of bounds. -/
theorem bounded_shift (lo hi : List Rat) (a b l : Rat)
    (hl : (a :: lo).max? = some l) :
    (∃ s : Rat, a ≤ s ∧ s ≤ b ∧ (∀ x ∈ lo, x ≤ s) ∧
      (∀ y ∈ hi, s ≤ y)) ↔
    (∀ x ∈ a :: lo, ∀ y ∈ b :: hi, x ≤ y) := by
  rw [← shift_iff_pairwise (a :: lo) (b :: hi) l hl]
  simp only [List.mem_cons]
  constructor
  · rintro ⟨s, h1, h2, h3, h4⟩
    refine ⟨s, ?_, ?_⟩
    · intro x hx
      rcases hx with rfl | hx
      · exact h1
      · exact h3 x hx
    · intro y hy
      rcases hy with rfl | hy
      · exact h2
      · exact h4 y hy
  · rintro ⟨s, h1, h2⟩
    exact ⟨s, h1 a (.inl rfl), h2 b (.inl rfl),
      fun x hx => h1 x (.inr hx), fun y hy => h2 y (.inr hy)⟩

/-- Safe transfer for an area upper bound, given the geometric width and dilation inequalities. -/
theorem transfer (A W d L : Rat) (hd : 0 ≤ d)
    (hw : W ≤ 4*A) (hL : L ≤ A+2*d*W) : L ≤ (1+8*d)*A := by
  have hd2 : 0 ≤ 2*d := by grind
  have h := Rat.mul_le_mul_of_nonneg_left hw hd2
  calc
    L ≤ A + 2*d*W := hL
    _ ≤ A + (2*d)*(4*A) := by grind
    _ = (1+8*d)*A := by grind

/-- Cross-graph window criterion after individual bounds have been intersected.
    m is the maximum lower endpoint. This is the exact finite range reduction. -/
theorem common_window {n : Nat} (lo hi : Fin n → Rat) (m D : Rat)
    (hD : 0 ≤ D) (hm : ∀ i, lo i ≤ m) (ha : ∃ i, lo i = m)
    (hI : ∀ i, lo i ≤ hi i) (hCross : ∀ i j, lo i - hi j ≤ D) :
    ∃ r : Rat, ∃ s : Fin n → Rat,
      (∀ i, lo i ≤ s i ∧ s i ≤ hi i ∧ r ≤ s i ∧ s i ≤ r+D) := by
  obtain ⟨k,hk⟩ := ha
  let r := m-D
  refine ⟨r, fun i => if lo i ≤ r then r else lo i, ?_⟩
  intro i
  have h := hCross k i
  rw [hk] at h
  have h2 := hm i
  have h3 := hI i
  dsimp [r]
  split <;> grind

/-- A linear-fractional expression on a box is bounded by the corner ratios:
    this is the denominator-cleared convex-combination step. -/
theorem ratio_mix (l u n0 n1 d0 d1 a b : Rat)
    (ha : 0 ≤ a) (hb : 0 ≤ b)
    (h0 : l*d0 ≤ n0 ∧ n0 ≤ u*d0)
    (h1 : l*d1 ≤ n1 ∧ n1 ≤ u*d1) :
    l*(a*d0+b*d1) ≤ a*n0+b*n1 ∧ a*n0+b*n1 ≤ u*(a*d0+b*d1) := by
  have h00 := Rat.mul_le_mul_of_nonneg_left h0.1 ha
  have h01 := Rat.mul_le_mul_of_nonneg_left h0.2 ha
  have h10 := Rat.mul_le_mul_of_nonneg_left h1.1 hb
  have h11 := Rat.mul_le_mul_of_nonneg_left h1.2 hb
  grind

/-- Exact per-coordinate dual residual contribution on a bounded interval. -/
theorem bounded_residual (r x a b : Rat) (ha : a ≤ x) (hb : x ≤ b) :
    (if 0 ≤ r then r*a else r*b) ≤ r*x := by
  split
  · rename_i h
    exact Rat.mul_le_mul_of_nonneg_left ha h
  · rename_i h
    have h' : 0 ≤ -r := by grind
    have h2 := Rat.mul_le_mul_of_nonneg_left hb h'
    grind

#print axioms shift_iff_pairwise
#print axioms bounded_shift
#print axioms transfer
#print axioms common_window
#print axioms ratio_mix
#print axioms bounded_residual
end SliceShift108
