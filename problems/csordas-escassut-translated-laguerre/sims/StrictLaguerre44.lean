import Std

/-! Rational identities used in the strict translated Laguerre proof.
    Analytic continuation, the canonical product, Jensen, argument principle,
    and contour integral estimates are mathematical arguments, not Lean here. -/
namespace StrictLaguerre44

private theorem sq_nonneg (x : Rat) : 0 <= x^2 := by
  by_cases h : 0 <= x
  · have hh := Rat.mul_nonneg h h
    grind
  · have hn : 0 <= -x := by grind
    have hh := Rat.mul_nonneg hn hn
    grind

-- Numerator of minus the imaginary part of two conjugate-pole terms.
theorem pair_numerator (d y b : Rat) :
    (y-b)*(d^2+(y+b)^2)+(y+b)*(d^2+(y-b)^2) =
      2*y*(d^2+y^2-b^2) := by grind

theorem pair_positive_outside (d y b : Rat) (hy : 0 < y)
    (h : b^2 <= d^2) :
    0 < (y-b)*(d^2+(y+b)^2)+(y+b)*(d^2+(y-b)^2) := by
  have hy2 := Rat.mul_pos hy hy
  have hh : 0 < d^2+y^2-b^2 := by grind
  have hm := Rat.mul_pos hy hh
  have hi := pair_numerator d y b
  grind

-- Along a regular zero curve of u=Re f, the derivative of Im f
-- is (u_x^2+v_x^2)/u_x. The numerator is strictly positive.
theorem branch_numerator (p q : Rat) (hp : p != 0) : 0 < p^2+q^2 := by
  have hq := sq_nonneg q
  by_cases hsign : 0 < p
  · have h := Rat.mul_pos hsign hsign
    grind
  · have hn : 0 < -p := by grind
    have h := Rat.mul_pos hn hn
    grind

theorem branch_crossmultiply (p q r : Rat) (h : p*r=q) :
    p*(p+q*r) = p^2+q^2 := by
  calc
    p*(p+q*r) = p^2 + q*(p*r) := by grind
    _ = p^2+q^2 := by rw [h]; grind

-- Along the bad branch p=u_x and v have opposite signs.
theorem opposite_sign_product (p v : Rat)
    (h : (0 < p ∧ v < 0) ∨ (p < 0 ∧ 0 < v)) : 0 < -(p*v) := by
  rcases h with h | h
  · have hv : 0 < -v := by grind
    have hp := Rat.mul_pos h.1 hv
    grind
  · have hp : 0 < -p := by grind
    have hv := Rat.mul_pos hp h.2
    grind

-- The contour lemma's pointwise estimate, after scaling by lambda.
theorem pick_log_modulus (p q : Rat) (hq : q <= 0) :
    1+p^2+q^2 <= (1-q)^2+p^2 := by grind

theorem pick_log_superlevel (p q : Rat) (hq : q <= 0)
    (h : 1 <= p^2+q^2) : 2 <= (1-q)^2+p^2 := by
  have hh := pick_log_modulus p q hq
  grind

-- The phase derivative numerator for u+i u_x at a zero of u.
theorem crossing_orientation (u ux uxx : Rat) (h : u=0) (hn : ux != 0) :
    u*uxx-ux^2 < 0 := by
  have hh := branch_numerator ux 0 hn
  have hz : (0 : Rat)^2 = 0 := by decide
  rw [hz] at hh
  rw [h]
  grind

-- The f' real component identity for f=(u+iv), f'/f=(p+iq).
theorem real_component_recovery (u v p q d : Rat) (h : d=p*u-q*v) :
    q*v=p*u-d := by grind

#print axioms pair_numerator
#print axioms pair_positive_outside
#print axioms branch_numerator
#print axioms branch_crossmultiply
#print axioms opposite_sign_product
#print axioms pick_log_modulus
#print axioms pick_log_superlevel
#print axioms crossing_orientation
#print axioms real_component_recovery
end StrictLaguerre44
