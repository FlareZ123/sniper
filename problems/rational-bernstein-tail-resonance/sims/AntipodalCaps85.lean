import Std

namespace AntipodalCaps85

-- The t, angular-scale indices are recovered from the two rectangle indices.
theorem even_rect_injective (l q v q' v' : Int)
    (ha : 2*q+l-v = 2*q'+l-v') (hb : q+l-v = q'+l-v') :
    q = q' ∧ v = v' := by omega

theorem odd_rect_injective (l q v q' v' : Int)
    (ha : 2*q+1+l-v = 2*q'+1+l-v') (hb : q+l-v = q'+l-v') :
    q = q' ∧ v = v' := by omega

theorem even_rect_inverse (l q v : Int) :
    (2*q+l-v) - (q+l-v) = q ∧
    l + (2*q+l-v) - 2*(q+l-v) = v := by omega

theorem odd_rect_inverse (l q v : Int) :
    (2*q+1+l-v) - (q+l-v) - 1 = q ∧
    l + (2*q+1+l-v) - 2*(q+l-v) - 1 = v := by omega

-- Exact integer arithmetic of the cap scale exponent at the endpoints.
-- d is dimension; a=0,1 is the rationalizing potential indicator.
theorem b0_twice (d a : Int) : 2*a + (d-3) = d-3+2*a := by omega

theorem cap_loss_twice (d : Int) (hd : 2 ≤ d) : 0 ≤ d-1 ∧ d-1 < 2*d := by omega

-- Avoid multiplying inequalities by a variable by writing A=(d-1)/p,
-- B=d/p. The r=infinity conditions in the two p regimes become these
-- exact reciprocal inequalities after clearing positive factors.
theorem high_p_jpos (d A : Rat) :
    (1/2 : Rat) + (d-1)/2 - A < (d-1)/2 ↔ (1/2 : Rat) < A := by grind

theorem low_p_jpos (d B : Rat) :
    (1/2 : Rat) + B - d/2 < (d-1)/2 ↔ B < d-1 := by grind

theorem high_p_jzero (d A : Rat) :
    (1/2 : Rat) + (d-1)/2 - A < (d-3)/2 ↔ (3/2 : Rat) < A := by grind

theorem low_p_jzero (d B : Rat) :
    (1/2 : Rat) + B - d/2 < (d-3)/2 ↔ B < d-2 := by grind

-- Rationalized square-root identity: the only uses of the square root
-- in the rescaling are its square and the positive denominator.
theorem null_cone_rationalization (a q y s : Rat)
    (hs : s*s = y*y + a*q) :
    (s-y)*(s+y) = a*q := by grind

theorem null_cone_division (a q y s : Rat)
    (hs : s*s = y*y+a*q) (hpos : 0 < s+y) :
    (s-y) = (a*q)/(s+y) := by
  have h := null_cone_rationalization a q y s hs
  grind

#print axioms null_cone_rationalization
#print axioms null_cone_division
#print axioms even_rect_injective
#print axioms odd_rect_injective
#print axioms even_rect_inverse
#print axioms odd_rect_inverse
#print axioms b0_twice
#print axioms cap_loss_twice
#print axioms high_p_jpos
#print axioms low_p_jpos
#print axioms high_p_jzero
#print axioms low_p_jzero
end AntipodalCaps85
