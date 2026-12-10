import Std
namespace Maxmaxflow12

/-- Product upper bound used for the marked-polymer family estimate. -/
theorem geometric_growth (n : Nat) (x : Rat) (hx : 0 ≤ x) :
    (1 + x)^n * (1 - (n : Rat)*x) ≤ 1 := by
  induction n with
  | zero => simp; grind
  | succ n ih =>
    rw [Rat.natCast_add, Rat.pow_succ]
    have hp : 0 ≤ (1+x)^n := Rat.pow_nonneg (by grind)
    have hx2 := Rat.mul_nonneg hx hx
    have hnx2 := Rat.mul_nonneg (Rat.natCast_nonneg (a := n)) hx2
    have he : (1+x)*(1-((n : Rat)+1)*x) ≤ 1-(n : Rat)*x := by grind
    have hh := Rat.mul_le_mul_of_nonneg_left he hp
    grind

/-- Bernoulli lower bound for inverse deletion ratios. -/
theorem bernoulli_lower (n : Nat) (x : Rat) (hx : 0 ≤ x) (hx1 : x ≤ 1) :
    1 - (n : Rat)*x ≤ (1-x)^n := by
  induction n with
  | zero => simp; grind
  | succ n ih =>
    rw [Rat.natCast_add, Rat.pow_succ]
    have hp : 0 ≤ 1-x := by grind
    have hh := Rat.mul_le_mul_of_nonneg_right ih hp
    have hx2 := Rat.mul_nonneg hx hx
    have hnx2 := Rat.mul_nonneg (Rat.natCast_nonneg (a := n)) hx2
    grind

/-- For 0 <= t <= 1/2, (1+t*2)*(1-t) >= 1. -/
theorem linear_reciprocal (t : Rat) (h0 : 0 ≤ t) (h1 : 2*t ≤ 1) :
    1 ≤ (1+2*t)*(1-t) := by
  have h := Rat.mul_nonneg h0 (show 0 ≤ 1-2*t by grind)
  grind

/-- Bound the squared reciprocal for the empty-family injection factors. -/
theorem square_reciprocal (t : Rat) (h0 : 0 ≤ t) (h1 : 2*t ≤ 1) :
    1 ≤ (1+8*t)*(1-t)^2 := by
  have h := Rat.mul_nonneg h0 (show 0 ≤ 1-2*t by grind)
  have h' := Rat.mul_nonneg (show 0 ≤ 1-t by grind) h
  have h'' := Rat.mul_nonneg h0 h0
  have h''' := Rat.mul_nonneg h0 h
  grind [Rat.pow_succ]

/-- Majorant on all nonempty marked families. -/
theorem marked_families (n : Nat) (x : Rat) (hx : 0 ≤ x) (hsmall : 4*(n : Rat)*x ≤ 1) :
    (1+2*x)^n - 1 ≤ 4*(n : Rat)*x := by
  let t := 2*(n : Rat)*x
  have ht : 0 ≤ t := Rat.mul_nonneg (Rat.mul_nonneg (by grind) Rat.natCast_nonneg) hx
  have hs : 2*t ≤ 1 := by grind
  have hpos : 0 < 1-t := by grind
  have hprod := geometric_growth n (2*x) (Rat.mul_nonneg (by grind) hx)
  have hprod' : (1+2*x)^n*(1-t) ≤ 1 := by grind
  have hlin := linear_reciprocal t ht hs
  have hcmp : (1+2*x)^n*(1-t) ≤ (1+2*t)*(1-t) := by grind
  have h := Rat.le_of_mul_le_mul_right hcmp hpos
  grind

/-- The arithmetic of the strict marked-norm margin; P is the product of child norms. -/
theorem strict_margin (P x y z h : Rat) (hP : 1 ≤ P)
    (hx : 0 ≤ x) (_hy : 0 ≤ y) (hy1 : y ≤ 1) (hz : 0 ≤ z)
    (hbudget : 2*x + y + z ≤ h) :
    (1+x)*(1+y)*P+z ≤ (1+h)*P := by
  have hxy := Rat.mul_nonneg hx (show 0 ≤ 1-y by grind)
  have hp0 : 0 ≤ P := by grind
  have hzP := Rat.mul_nonneg hz (show 0 ≤ P-1 by grind)
  have hh := Rat.mul_le_mul_of_nonneg_right hbudget hp0
  have hxyP := Rat.mul_nonneg hp0 hxy
  grind

/-- All numerical conditions are independent of the number of graph vertices. -/
theorem uniform_budget (M E G C R : Rat)
    (hM : 0 < M) (hE : 0 ≤ E) (hG : 0 ≤ G) (hC : 0 ≤ C)
    (hR : 0 < R) (hsmall : 4*M*G ≤ R)
    (hlarge : 10*M*(2*E + 2*M*G + 4*M*G*C) ≤ R) :
    let x := E / R
    let y := 2*M*G / R
    let z := 4*M*G*C / R
    0 ≤ x ∧ 0 ≤ y ∧ y ≤ 1 ∧ 0 ≤ z ∧
      2*x + y + z ≤ 1/(10*M) := by
  dsimp only
  have hRne : R ≠ 0 := by grind
  have h10pos : 0 < 10*M := by grind
  have h10ne : 10*M ≠ 0 := by grind
  have hRinv : 0 < R⁻¹ := Rat.inv_pos.mpr hR
  have h10inv : 0 < (10*M)⁻¹ := Rat.inv_pos.mpr h10pos
  have hRc := Rat.mul_inv_cancel R hRne
  have h10c := Rat.mul_inv_cancel (10*M) h10ne
  have hMG := Rat.mul_nonneg (show 0 ≤ M by grind) hG
  have hMGC := Rat.mul_nonneg hMG hC
  have hle := Rat.mul_le_mul_of_nonneg_right hsmall (show 0 ≤ R⁻¹ by grind)
  have hlarge' := Rat.mul_le_mul_of_nonneg_right hlarge (show 0 ≤ R⁻¹ by grind)
  have hlarge'' := Rat.mul_le_mul_of_nonneg_right hlarge' (show 0 ≤ (10*M)⁻¹ by grind)
  rw [Rat.div_def, Rat.div_def, Rat.div_def, Rat.div_def]
  have hx := Rat.mul_nonneg hE (show 0 ≤ R⁻¹ by grind)
  have hy := Rat.mul_nonneg hMG (show 0 ≤ R⁻¹ by grind)
  have hz := Rat.mul_nonneg hMGC (show 0 ≤ R⁻¹ by grind)
  grind

/-- The deletion-ratio estimate, in denominator-cleared form. -/
theorem deletion_ratio (n : Nat) (x : Rat) (hx : 0 ≤ x) (hx1 : x ≤ 1)
    (hsmall : 2*(n : Rat)*x ≤ 1) :
    1 ≤ (1+2*(n : Rat)*x)*(1-x)^n := by
  let t := (n : Rat)*x
  have ht := Rat.mul_nonneg (Rat.natCast_nonneg (a := n)) hx
  have hlin := linear_reciprocal t (by grind) (by grind)
  have hb := bernoulli_lower n x hx hx1
  have hp : 0 ≤ 1+2*t := by grind
  have hh := Rat.mul_le_mul_of_nonneg_left hb hp
  grind

#print axioms uniform_budget
#print axioms deletion_ratio
#print axioms geometric_growth
#print axioms bernoulli_lower
#print axioms linear_reciprocal
#print axioms square_reciprocal
#print axioms marked_families
#print axioms strict_margin
end Maxmaxflow12
