import Std

/-! Scalar algebra and dimension arithmetic for the rank-four pair obstruction.
The tensor, matrix-space and finite-dimensional rank reductions are analytic. -/
open Lean.Grind

namespace RankFourCompressionAgent1

/-- The actual scalarized associativity equation forces a rank-one row space
whenever the common degree-two line has a nonzero right multiple. -/
theorem line_rows (F : Type) [Field F] {L V : Type}
    (a : L → V → F) (inc : L → V) (b : V → F) (c : L → F)
    (assoc : ∀ i j v, a i (inc j) * b v = a j v * c i)
    (i j : L) (v0 : V) (ha : a i (inc j) ≠ 0) (hb : b v0 ≠ 0) :
    ∀ x y u v, a x u * a y v = a x v * a y u := by
  have hc : c i ≠ 0 := by
    intro hz
    have h := assoc i j v0
    rw [hz, Semiring.mul_zero] at h
    rcases Field.of_mul_eq_zero h with h | h <;> contradiction
  have row (x : L) (v : V) : a x v = (a i (inc x) * b v) * (c i)⁻¹ := by
    have h := congrArg (fun z => z * (c i)⁻¹) (assoc i x v)
    change (a i (inc x) * b v) * (c i)⁻¹ = (a x v * c i) * (c i)⁻¹ at h
    rw [Semiring.mul_assoc (a x v) (c i) ((c i)⁻¹), Field.mul_inv_cancel hc, Semiring.mul_one] at h
    exact h.symm
  intro x y u v
  rw [row x u, row y v, row x v, row y u]
  grind

/-- Therefore a nonzero two-row minor plus a nonzero within-L product implies
that every scalarized right multiple of the common line is zero. -/
theorem line_annihilation (F : Type) [Field F] {L V : Type}
    (a : L → V → F) (inc : L → V) (b : V → F) (c : L → F)
    (assoc : ∀ i j v, a i (inc j) * b v = a j v * c i)
    (i j x y : L) (u v : V) (ha : a i (inc j) ≠ 0)
    (hm : a x u * a y v ≠ a x v * a y u) :
    ∀ z, b z = 0 := by
  intro z
  by_cases hb : b z = 0
  · exact hb
  · exact False.elim (hm (line_rows F a inc b c assoc i j z ha hb x y u v))

/-- Rank bounds in the quotient-compression alternative. -/
theorem compression_dimensions (n d : Nat) (hn : 7 ≤ n) (hd : d ≤ 3) :
    2 * (n - d) > n ∧ n - d ≥ 4 ∧ n - 2 > 3 := by omega

/-- The full length-eight residual profile, after eliminating both rank-three
 tails and the rank-four pair grade. -/
theorem cutoff_eight_budget (w1 w2 w3 w4 w5 w6 w7 : Nat)
    (h1 : 8 ≤ w1) (h2 : 5 ≤ w2) (h3 : 4 ≤ w3) (h4 : 4 ≤ w4)
    (h5 : 4 ≤ w5) (h6 : 4 ≤ w6) (h7 : 4 ≤ w7)
    (ht : w1+w2+w3+w4+w5+w6+w7+1 ≤ 35) :
    w2 ≤ 6 ∧ w3 ≤ 5 ∧ w4 ≤ 5 ∧ w5 ≤ 5 ∧ w6 ≤ 5 ∧ w7 ≤ 5 ∧
    (w1-8)+(w2-5)+(w3-4)+(w4-4)+(w5-4)+(w6-4)+(w7-4) ≤ 1 := by
  omega

/-- Any word of length n with more than two L-markers has a marker before
 the final two slots.  The analytic argument applies this to each permutation. -/
theorem early_marker (n : Nat) (p q r : Nat)
    (hp : p < n) (hq : q < n) (hr : r < n)
    (hpq : p ≠ q) (hpr : p ≠ r) (hqr : q ≠ r) :
    p+2 < n ∨ q+2 < n ∨ r+2 < n := by omega

end RankFourCompressionAgent1

#print axioms RankFourCompressionAgent1.line_rows
#print axioms RankFourCompressionAgent1.line_annihilation
#print axioms RankFourCompressionAgent1.compression_dimensions
#print axioms RankFourCompressionAgent1.cutoff_eight_budget
#print axioms RankFourCompressionAgent1.early_marker
