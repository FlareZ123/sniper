import Std

namespace ParabolicStar40
-- The two nonroot star formulas and their root-end continuations.
theorem star_plus (sx qx qy : Rat) :
    (sx+qx)-qy=sx+(qx-qy) := by grind

theorem star_minus (sx px py : Rat) :
    (sx+px)+py=sx+(px+py) := by grind

theorem root_plus (sx sy qx qy : Rat) :
    qx+(sy-qy)=sx+((qx-sx)-(qy-sy)) := by grind

theorem root_minus (sx sy px py : Rat) :
    px+(py-sy)=sx+((px-sx)+(py-sy)) := by grind

theorem star_span (sx sside qside t : Rat) :
    sx+(qside+t*sside)=(sx+qside)+t*sside := by grind

-- A rank-one Hessian with L(w) nonzero and H(w,w)=0 has zero scalar.
theorem hessian_scalar_zero (r l : Rat) (hl : l ≠ 0)
    (h : r*l*l=0) : r=0 := by
  rcases Rat.mul_eq_zero.mp h with h | h
  · rcases Rat.mul_eq_zero.mp h with h | h
    · exact h
    · exact False.elim (hl h)
  · exact False.elim (hl h)

theorem hessian_cross_zero (r l z : Rat) (hl : l ≠ 0)
    (h : r*l*l=0) : r*l*z=0 := by
  rw [hessian_scalar_zero r l hl h]
  simp

-- Scalar implications used after differentiating the signed power list.
theorem nonzero_coeff_forces_zero (c t : Rat) (hc : c ≠ 0)
    (h : c*t=0) : t=0 := by
  rcases Rat.mul_eq_zero.mp h with h | h
  · exact False.elim (hc h)
  · exact h

theorem positive_weighted_two (a b p q : Rat)
    (ha : 0 ≤ a) (hb : 0 ≤ b) (hp : 0 < p) (hq : 0 < q)
    (h : 0 < a ∨ 0 < b) : 0 < a*p+b*q := by
  rcases h with h | h
  · have h1 := Rat.mul_pos h hp
    have h2 := Rat.mul_nonneg hb (Rat.le_of_lt hq)
    grind
  · have h1 := Rat.mul_nonneg ha (Rat.le_of_lt hp)
    have h2 := Rat.mul_pos h hq
    grind

#print axioms star_plus
#print axioms star_minus
#print axioms root_plus
#print axioms root_minus
#print axioms star_span
#print axioms hessian_scalar_zero
#print axioms hessian_cross_zero
#print axioms nonzero_coeff_forces_zero
#print axioms positive_weighted_two
end ParabolicStar40
