import Std

namespace DimerFourCycleAgent42

def lo : Bool → Rat
  | true => 12 / 5
  | false => 9 / 20

def hi : Bool → Rat
  | true => 13 / 5
  | false => 11 / 20

def four (a b c d : Rat) : Rat := ((a * b) * c) * d

theorem lo_nonneg (t : Bool) : 0 ≤ lo t := by
  cases t <;> simp only [lo] <;> decide +kernel

theorem hi_nonneg (t : Bool) : 0 ≤ hi t := by
  cases t <;> simp only [hi] <;> decide +kernel

/-- The sixteen directed four-cycle type patterns all have their entire
    product interval strictly on one side of 1. -/
theorem finite_gap (a b c d : Bool) :
    four (hi a) (hi b) (hi c) (hi d) < 1 ∨
    1 < four (lo a) (lo b) (lo c) (lo d) := by
  cases a <;> cases b <;> cases c <;> cases d <;> simp only [four, lo, hi] <;> decide +kernel

private theorem mul_mono {a b c d : Rat} (h1 : a ≤ b) (h2 : c ≤ d)
    (ha : 0 ≤ a) (hd : 0 ≤ d) : a*c ≤ b*d :=
  Rat.le_trans (Rat.mul_le_mul_of_nonneg_left h2 ha)
    (Rat.mul_le_mul_of_nonneg_right h1 hd)

theorem four_mono {a b c d A B C D : Rat}
    (ha : a ≤ A) (hb : b ≤ B) (hc : c ≤ C) (hd : d ≤ D)
    (pa : 0 ≤ a) (pb : 0 ≤ b) (pc : 0 ≤ c)
    (pB : 0 ≤ B) (pC : 0 ≤ C) (pD : 0 ≤ D) :
    four a b c d ≤ four A B C D := by
  unfold four
  exact mul_mono
    (mul_mono (mul_mono ha hb pa pB) hc (Rat.mul_nonneg pa pb) pC)
    hd (Rat.mul_nonneg (Rat.mul_nonneg pa pb) pc) pD

/-- An abstract interval certificate on rational multipliers. The same
    order argument applies over the reals in the analytic manuscript. -/
theorem no_product_one (a b c d : Bool) (x y z w : Rat)
    (hx : lo a ≤ x ∧ x ≤ hi a) (hy : lo b ≤ y ∧ y ≤ hi b)
    (hz : lo c ≤ z ∧ z ≤ hi c) (hw : lo d ≤ w ∧ w ≤ hi d) :
    four x y z w ≠ 1 := by
  have px := Rat.le_trans (lo_nonneg a) hx.1
  have py := Rat.le_trans (lo_nonneg b) hy.1
  have pz := Rat.le_trans (lo_nonneg c) hz.1
  have pw := Rat.le_trans (lo_nonneg d) hw.1
  have lower := four_mono hx.1 hy.1 hz.1 hw.1
    (lo_nonneg a) (lo_nonneg b) (lo_nonneg c) py pz pw
  have upper := four_mono hx.2 hy.2 hz.2 hw.2
    px py pz (hi_nonneg b) (hi_nonneg c) (hi_nonneg d)
  intro eq
  rw [eq] at lower upper
  rcases finite_gap a b c d with h | h
  · exact (Rat.not_le.mpr h) upper
  · exact (Rat.not_le.mpr h) lower

#print axioms finite_gap
#print axioms no_product_one
end DimerFourCycleAgent42
