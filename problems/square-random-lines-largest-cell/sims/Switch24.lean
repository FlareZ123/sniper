import Lean
import Std
namespace Switch24
-- A kernel-checked algebraic step of the independent interval certificate.
theorem sq_nonneg (x : Rat) : 0 ≤ x*x := by
  by_cases h : 0 ≤ x
  · exact Rat.mul_nonneg h h
  · have hn : 0 ≤ -x := by grind
    have hh := Rat.mul_nonneg hn hn
    grind

theorem flow_bound (w d b : Rat) (hw : 0 < w) : -(w*d*d) ≤ -(2*b*d)+b*b/w := by
  have hn : w ≠ 0 := by grind
  have hi := Rat.mul_inv_cancel w hn
  have hs := sq_nonneg (w*d-b)
  have he : (-(2*b*d)+b*b/w)*w - (-(w*d*d))*w = (w*d-b)*(w*d-b) := by grind
  apply Rat.le_of_mul_le_mul_right (c := w) _ hw
  apply (Rat.le_iff_sub_nonneg _ _).mpr
  rw [he]
  exact hs

-- A closed interval split covers both children, including the seam.
theorem split_interval (l m u x : Rat) (hl : l ≤ x) (hu : x ≤ u) :
    (l ≤ x ∧ x ≤ m) ∨ (m ≤ x ∧ x ≤ u) := by grind

-- Integer round-down and round-up bounds for arbitrary signed numerators.
theorem round_down (n d : Int) (hd : 0 < d) : (n / d) * d ≤ n :=
  Int.ediv_mul_le n (by omega)

theorem round_up (n d : Int) (hd : 0 < d) : n ≤ (-((-n) / d))*d := by
  have h := round_down (-n) d hd
  grind

-- Interval tangent certificate, using an upper bound on the slope error.
theorem band_compare (P Q R lam lam0 D δ E : Rat)
    (hd : -δ ≤ D-1/2 ∧ D-1/2 ≤ δ) (_hδ : 0 ≤ δ) (hE : 0 ≤ E)
    (hs : -E ≤ lam-lam0 ∧ lam-lam0 ≤ E)
    (hP : P ≤ lam*D+Q) (hQ : lam/2+Q+δ*E < R) :
    P < R+lam0*(D-1/2) := by
  have hb : (lam-lam0)*(D-1/2) ≤ E*δ := by
    by_cases h : 0 ≤ D-1/2
    · have h1 := Rat.mul_le_mul_of_nonneg_right hs.2 h
      have h2 := Rat.mul_le_mul_of_nonneg_left hd.2 hE
      grind
    · have h1 : 0 ≤ -(D-1/2) := by grind
      have h2 : - (lam-lam0) ≤ E := by grind
      have h3 := Rat.mul_le_mul_of_nonneg_right h2 h1
      have h4 : -(D-1/2) ≤ δ := by grind
      have h5 := Rat.mul_le_mul_of_nonneg_left h4 hE
      grind
  grind

#print axioms sq_nonneg
#print axioms flow_bound
#print axioms split_interval
#print axioms round_down
#print axioms round_up
#print axioms band_compare
end Switch24
