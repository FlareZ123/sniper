import Std

/-! Core algebraic and combinatorial lemmas for the all-dimensional TNS
    edge-refinement theorem. No Mathlib is required. The manuscript supplies
    toric cohomology and the extension from affine lines to arbitrary degrees. -/
namespace ToricTNSRefinement39

/-- An affine rational function bounded below on the entire rational line
    is constant. This is the scalar positivity step in radical closure. -/
theorem affine_slope_zero (a b : Rat) (h : ∀ t : Rat, 0 ≤ a + b*t) : b = 0 := by
  by_cases hb : b = 0
  · exact hb
  have he : b*((-a-1)/b) = -a-1 := by
    rw [Rat.mul_comm, Rat.div_mul_cancel hb]
  have hh := h ((-a-1)/b)
  rw [he] at hh
  grind

/-- Magnitude key for an edge crossing a fixed hyperplane. -/
def key (a b : Nat) : Nat × Nat := (max a b, min a b)
def keyLt (p q : Nat × Nat) : Prop := p.1 < q.1 ∨ (p.1 = q.1 ∧ p.2 < q.2)

/-- Decreasing either positive endpoint magnitude strictly decreases
    the sorted lexicographic key, whatever the opposite magnitude. -/
theorem key_decrease (a b c : Nat) (h : c < a) : keyLt (key c b) (key a b) := by
  unfold keyLt key
  simp only
  omega

theorem key_trans (p q r : Nat × Nat) (h : keyLt p q) (g : keyLt q r) : keyLt p r := by
  unfold keyLt at *
  omega

/-- If the sum of opposite-signed ray values has positive sign, its
    magnitude is smaller than the positive summand. -/
theorem positive_sum_abs (a b : Int) (ha : 0 < a) (hb : b < 0) (hc : 0 < a+b) :
    (a+b).natAbs < a.natAbs := by
  have h1 := Int.natAbs_of_nonneg (Int.le_of_lt ha)
  have h2 := Int.natAbs_of_nonneg (Int.le_of_lt hc)
  omega

/-- The analogous strict decrease if the new ray has negative sign. -/
theorem negative_sum_abs (a b : Int) (ha : 0 < a) (hb : b < 0) (hc : a+b < 0) :
    (a+b).natAbs < b.natAbs := by
  have h1 : 0 ≤ -b := by omega
  have h2 : 0 ≤ -(a+b) := by omega
  have h3 := Int.natAbs_of_nonneg h1
  have h4 := Int.natAbs_of_nonneg h2
  rw [Int.natAbs_neg] at h3 h4
  omega

/-- No earlier separated hyperplane is spoiled by a positive ray sum. -/
theorem sign_preserved (a b : Int)
    (h : (0 ≤ a ∧ 0 ≤ b) ∨ (a ≤ 0 ∧ b ≤ 0)) :
    (0 ≤ a ∧ 0 ≤ b ∧ 0 ≤ a+b) ∨ (a ≤ 0 ∧ b ≤ 0 ∧ a+b ≤ 0) := by
  omega

/-- The local two-root relation used to propagate the radical. This is
    the exact scalar identity after applying a symmetric multilinear
    functional with its remaining arguments fixed. -/
theorem square_root_annihilation (ab ae be ee : Rat)
    (hprod : ab-ae-be+ee=0) (hab : ab=0) (hae : ae=0) (hbe : be=0) : ee=0 := by
  grind

#print axioms affine_slope_zero
#print axioms key_decrease
#print axioms key_trans
#print axioms positive_sum_abs
#print axioms negative_sum_abs
#print axioms sign_preserved
#print axioms square_root_annihilation
end ToricTNSRefinement39
