import Std

namespace LinearCapacityAgent60

/-- Finite rational analogue of slicing a nonnegative convex function along a line. -/
def pos (x : Rat) : Rat := if 0 ≤ x then x else 0

def increment (f : Nat → Rat) (i : Nat) : Rat := f (i+1) - f i

def increasingVariation (f : Nat → Rat) : Nat → Rat
  | 0 => 0
  | n+1 => increasingVariation f n + pos (increment f n)

def decreasingVariation (f : Nat → Rat) : Nat → Rat
  | 0 => 0
  | n+1 => decreasingVariation f n + pos (-increment f n)

def low (f : Nat → Rat) : Nat → Rat
  | 0 => f 0
  | n+1 => if f (n+1) ≤ low f n then f (n+1) else low f n

/-- Convexity implies this sign-monotonicity even on unequal meshes. -/
def VShape (f : Nat → Rat) : Prop :=
  ∀ i j, i ≤ j → 0 ≤ increment f i → 0 ≤ increment f j

theorem low_le_last (f : Nat → Rat) (n : Nat) : low f n ≤ f n := by
  cases n with
  | zero => simp [low]
  | succ n =>
    simp only [low]
    split <;> grind

theorem low_nonneg (f : Nat → Rat) (n : Nat) (h : ∀ i, i ≤ n → 0 ≤ f i) :
    0 ≤ low f n := by
  induction n with
  | zero => simpa [low] using h 0 (Nat.le_refl 0)
  | succ n ih =>
    simp only [low]
    split
    · exact h (n+1) (Nat.le_refl _)
    · exact ih (fun i hi => h i (by omega))

theorem low_of_decreasing (f : Nat → Rat) (n : Nat)
    (h : ∀ i, i < n → increment f i ≤ 0) : low f n = f n := by
  induction n with
  | zero => rfl
  | succ n ih =>
    have he := ih (fun i hi => h i (by omega))
    have hs := h n (by omega)
    simp only [low, he]
    have hle : f (n+1) ≤ f n := by unfold increment at hs; grind
    simp [hle]

theorem positive_variation_exact (f : Nat → Rat) (n : Nat) (h : VShape f) :
    increasingVariation f n = f n - low f n := by
  induction n with
  | zero => simp [increasingVariation, low]; grind
  | succ n ih =>
    have hl := low_le_last f n
    by_cases hs : 0 ≤ increment f n
    · have hlast : f n ≤ f (n+1) := by unfold increment at hs; grind
      have hm : low f n ≤ f (n+1) := Rat.le_trans hl hlast
      by_cases he : f (n+1) ≤ low f n
      · have heq : f (n+1) = low f n := by grind
        simp only [increasingVariation, pos, ite_eq_left hs, ih, low, ite_eq_left he]
        unfold increment at *
        grind
      · simp only [increasingVariation, pos, ite_eq_left hs, ih, low, ite_eq_right he]
        unfold increment
        grind
    · have hd : ∀ i, i < n → increment f i ≤ 0 := by
        intro i hi
        by_cases hp : 0 ≤ increment f i
        · exact False.elim (hs (h i n (by omega) hp))
        · grind
      have he := low_of_decreasing f n hd
      have hlast : f (n+1) ≤ f n := by unfold increment at hs; grind
      simp only [increasingVariation, pos, ite_eq_right hs, ih, low, he, ite_eq_left hlast]
      grind

theorem variation_difference (f : Nat → Rat) (n : Nat) :
    increasingVariation f n - decreasingVariation f n = f n - f 0 := by
  induction n with
  | zero => simp [increasingVariation, decreasingVariation]; grind
  | succ n ih =>
    simp only [increasingVariation, decreasingVariation, pos]
    by_cases hs : 0 ≤ increment f n
    · by_cases ht : 0 ≤ -increment f n
      · simp only [ite_eq_left hs, ite_eq_left ht]
        unfold increment at *
        grind
      · simp only [ite_eq_left hs, ite_eq_right ht]
        unfold increment at *
        grind
    · have ht : 0 ≤ -increment f n := by grind
      simp only [ite_eq_right hs, ite_eq_left ht]
      unfold increment at *
      grind

/-- Exact two-sided total variation equals endpoint sum minus twice the minimum. -/
theorem total_variation_exact (f : Nat → Rat) (n : Nat) (h : VShape f) :
    increasingVariation f n + decreasingVariation f n =
      f 0 + f n - 2 * low f n := by
  have hp := positive_variation_exact f n h
  have hd := variation_difference f n
  grind

/-- The nonnegative convex chord bound with sharp constant one. -/
theorem chord_variation_bound (f : Nat → Rat) (n : Nat)
    (h : VShape f) (hn : ∀ i, i ≤ n → 0 ≤ f i) :
    increasingVariation f n + decreasingVariation f n ≤ f 0 + f n := by
  have he := total_variation_exact f n h
  have hl := low_nonneg f n hn
  grind

/-- The corresponding one-sided directional estimate. -/
theorem positive_chord_bound (f : Nat → Rat) (n : Nat)
    (h : VShape f) (hn : ∀ i, i ≤ n → 0 ≤ f i) :
    increasingVariation f n ≤ f n := by
  have he := positive_variation_exact f n h
  have hl := low_nonneg f n hn
  grind

/-- Integrated scalar step in the sharp dimension-free barycenter-defect bound.
    I=source integral, J=terminal integral, G=integrated gradient, B=boundary integral. -/
theorem linear_cap_bound (I J G B l e : Rat) (he : 0 ≤ e)
    (hI : I ≤ J + e*G) (hJ : J ≤ l*B) (hG : G ≤ B) :
    I ≤ (l+e)*B := by
  have hm := Rat.mul_le_mul_of_nonneg_left hG he
  grind

/-- Cell approximation, once a norm bound on the moment defect has been established. -/
theorem cell_error_bound (a b c d : Rat) (h1 : a ≤ b) (h2 : c ≤ d) :
    a+c ≤ b+d := by grind

/-- Equal-mass densities: excess and deficit have equal integrals. -/
theorem equal_mass_variation (excess deficit total E : Rat)
    (h : excess - deficit = 0) (ht : total = excess + deficit) (he : excess ≤ E) :
    total ≤ 2*E := by grind

#print axioms positive_variation_exact
#print axioms total_variation_exact
#print axioms chord_variation_bound
#print axioms positive_chord_bound
#print axioms linear_cap_bound
#print axioms cell_error_bound
#print axioms equal_mass_variation

end LinearCapacityAgent60
