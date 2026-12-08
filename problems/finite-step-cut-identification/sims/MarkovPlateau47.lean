import Std

namespace MarkovPlateau47

-- A finite convex combination of numbers in [0,1] equals 1 only when
-- every positive-weight entry equals 1.  The unnormalized deficit form
-- avoids any assumptions on indexing or numerical approximations.
def deficit (w x : Rat) : Rat := w * (1-x)

def loss (xs : List (Rat × Rat)) : Rat := (xs.map (fun p => deficit p.1 p.2)).sum

private theorem deficit_nonneg (w x : Rat) (hw : 0 ≤ w) (hx : x ≤ 1) : 0 ≤ deficit w x := by
  unfold deficit
  have h : 0 ≤ 1-x := by grind
  exact Rat.mul_nonneg hw h

theorem loss_nonneg (xs : List (Rat × Rat))
    (h : ∀ p ∈ xs, 0 ≤ p.1 ∧ p.2 ≤ 1) : 0 ≤ loss xs := by
  induction xs with
  | nil => simp [loss]
  | cons p xs ih =>
    have hp := h p (by simp)
    have ht := ih (fun q hq => h q (by simp [hq]))
    have hd := deficit_nonneg p.1 p.2 hp.1 hp.2
    simp only [loss, List.map_cons, List.sum_cons] at *
    grind

theorem saturated_support (xs : List (Rat × Rat))
    (h : ∀ p ∈ xs, 0 ≤ p.1 ∧ p.2 ≤ 1) (hz : loss xs = 0)
    (p : Rat × Rat) (hp : p ∈ xs) (hw : 0 < p.1) : p.2 = 1 := by
  induction xs with
  | nil => simp at hp
  | cons q xs ih =>
    have hq := h q (by simp)
    have hxs : ∀ t ∈ xs, 0 ≤ t.1 ∧ t.2 ≤ 1 := fun t ht => h t (by simp [ht])
    have ht := loss_nonneg xs hxs
    have hd := deficit_nonneg q.1 q.2 hq.1 hq.2
    have hsum : deficit q.1 q.2 + loss xs = 0 := by simpa [loss] using hz
    have he : deficit q.1 q.2 = 0 := by grind
    have hzero : loss xs = 0 := by grind
    rcases List.mem_cons.mp hp with heq | hp'
    · subst q
      unfold deficit at he
      have hw0 : p.1 ≠ 0 := by grind
      have hz0 : 1-p.2 = 0 := (Rat.mul_eq_zero.mp he).resolve_left hw0
      grind
    · exact ih hxs hzero hp'

-- If the weights on a second row have no support outside the saturated
-- row, any cross term whose two weights are positive also equals 1.
theorem cross_support (p q : Nat → Rat) (M : Nat → Nat → Rat)
    (hqp : ∀ j, 0 < q j → 0 < p j)
    (hs : ∀ i j, 0 < p i → 0 < p j → M i j = 1)
    (i j : Nat) (hi : 0 < p i) (hj : 0 < q j) : M i j = 1 := hs i j hi (hqp j hj)

-- Exact scalar range of W = U + a(1-U)σ τ, for a=1/2 and σ,τ=±1.
theorem perturbed_range (u : Rat) (hu : 1/2 ≤ u ∧ u ≤ 1) (s : Rat) (hs : s = 1 ∨ s = -1) :
    0 ≤ u + (1/2)*(1-u)*s ∧ u + (1/2)*(1-u)*s ≤ 1 := by
  rcases hs with rfl | rfl <;> grind

theorem perturbed_center (u : Rat) :
    ((u+(1/2)*(1-u)) + (u-(1/2)*(1-u)))/2 = u := by grind

-- Lower bound supplied by an individual finite cut-distance separator.
theorem clip_plateau (a x y b : Rat) (ha : 0 < a) (hx : a ≤ x) (hy : a ≤ y) (hb : b ≤ 1) :
    max b (min 1 (x/a)) = max b (min 1 (y/a)) := by
  have ha0 : a ≠ 0 := by grind
  have hinv : 0 ≤ a⁻¹ := by
    have h := Rat.inv_pos.mpr ha
    grind
  have hxx : 1 ≤ x/a := by
    have h := Rat.mul_le_mul_of_nonneg_right hx hinv
    rw [Rat.mul_inv_cancel a ha0] at h
    exact h
  have hyy : 1 ≤ y/a := by
    have h := Rat.mul_le_mul_of_nonneg_right hy hinv
    rw [Rat.mul_inv_cancel a ha0] at h
    exact h
  simp [Rat.min_def, Rat.max_def, hxx, hyy, hb]

-- Quantitative diagonal-support contradiction, with ell2 = length^2.
-- high is a common upper bound for deficits on the thresholded support.
theorem separation_constants (g tau ell2 diag high cross : Rat)
    (hg : 0 < g) (ht : 0 < tau ∧ tau ≤ 1)
    (he : ell2 = g*tau*tau/16) (hd : diag ≤ 2*ell2)
    (hh : high*tau*tau ≤ diag) (hc : cross ≤ high+g/8)
    (hl : g-ell2 ≤ cross) : False := by
  have hmul : high*tau*tau ≤ (g/8)*tau*tau := by grind
  have hfirst := Rat.le_of_mul_le_mul_right hmul ht.1
  have hhigh := Rat.le_of_mul_le_mul_right hfirst ht.1
  have hp : 0 ≤ g := by grind
  have ht1 : g*tau ≤ g := by
    have h := Rat.mul_le_mul_of_nonneg_left ht.2 hp
    simpa using h
  have ht0 : 0 ≤ tau := by grind
  have ht2 : g*tau*tau ≤ g*tau := by
    exact Rat.mul_le_mul_of_nonneg_right ht1 ht0
  have hell : ell2 ≤ g/16 := by grind
  grind

#print axioms loss_nonneg
#print axioms saturated_support
#print axioms cross_support
#print axioms perturbed_range
#print axioms perturbed_center
#print axioms clip_plateau
#print axioms separation_constants
end MarkovPlateau47
