import Std
namespace ConductanceProjection74

-- The positive-denominator affine map sends a line segment to a line segment
-- with explicitly reweighted barycentric coefficients. The numerator and
-- denominator of each endpoint are arbitrary rational scalars.
theorem projective_segment (t x y a b : Rat) (ha : 0 < a) (hb : 0 < b)
    (ht : 0 ≤ t) (ht1 : t ≤ 1) :
    let d := t*a+(1-t)*b
    0 < d ∧ 0 ≤ t*a/d ∧ 0 ≤ (1-t)*b/d ∧
    t*a/d+(1-t)*b/d = 1 ∧
    (t*x+(1-t)*y)/d = (t*a/d)*(x/a)+((1-t)*b/d)*(y/b) := by
  dsimp
  have hta : 0 ≤ t*a := Rat.mul_nonneg ht (by grind)
  have htb : 0 ≤ (1-t)*b := Rat.mul_nonneg (by grind) (by grind)
  have hd : 0 < t*a+(1-t)*b := by
    by_cases h : t=0
    · subst t; grind
    · have hpos : 0 < t := by grind
      have hp : 0 < t*a := by
        have hn : t*a ≠ 0 := by intro hh; rcases Rat.mul_eq_zero.mp hh with h0|h0 <;> grind
        grind
      grind
  have hdne : t*a+(1-t)*b ≠ 0 := by grind
  have hd_inv : 0 ≤ (t*a+(1-t)*b)⁻¹ := by
    have hprod := Rat.mul_inv_cancel _ hdne
    by_cases h : 0 ≤ (t*a+(1-t)*b)⁻¹
    · exact h
    · have hneg : 0 ≤ -(t*a+(1-t)*b)⁻¹ := by grind
      have hbad := Rat.mul_nonneg (show 0 ≤ t*a+(1-t)*b by grind) hneg
      grind
  refine ⟨hd, ?_, ?_, ?_, ?_⟩
  · exact Rat.mul_nonneg hta hd_inv
  · exact Rat.mul_nonneg htb hd_inv
  · rw [Rat.div_def, Rat.div_def, ← Rat.add_mul]
    exact Rat.mul_inv_cancel _ hdne
  · have ha' := Rat.mul_inv_cancel a (by grind)
    have hb' := Rat.mul_inv_cancel b (by grind)
    simp only [Rat.div_def]
    grind

-- Scalar covariance quadratic convexity (all coefficients are rational).
theorem square_chord (t x y : Rat) (ht : 0 ≤ t) (ht1 : t ≤ 1) :
    (t*x+(1-t)*y)*(t*x+(1-t)*y) ≤ t*(x*x)+(1-t)*(y*y) := by
  have h1 : 0 ≤ 1-t := by grind
  have h2 : 0 ≤ (x-y)*(x-y) := by
    rcases Rat.nonneg_total (x-y) with h|h
    · exact Rat.mul_nonneg h h
    · have hh := Rat.mul_nonneg h h
      grind
  have h3 := Rat.mul_nonneg (Rat.mul_nonneg ht h1) h2
  grind

#print axioms projective_segment
#print axioms square_chord
end ConductanceProjection74
