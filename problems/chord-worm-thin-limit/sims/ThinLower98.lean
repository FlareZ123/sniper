import Std

namespace ThinLower98

-- Rational arithmetic for the three-graph translation restriction and the
-- necessary nonflat symmetric thickness bound. Geometry remains analytic.
theorem parabola_energy : (12/7:Rat)^2 / 3 = 48/49 := by grind
theorem zigzag_energy : (1/4:Rat)+(1/2)+(1/4)=1 := by grind
theorem parabola_slice : (12/7:Rat)*(2/3)*(1-2/3)=8/21 := by grind
theorem parabola_partial_area : (12/7:Rat)*((2/3)^2/2-(2/3)^3/3)=40/189 := by grind
theorem translation_excludes (b : Rat) (hb : 11/24<=b) :
    57/160 < 40/189+4/21*(b+1/3) := by grind

theorem nonflat_bound (a b h d z lam : Rat)
    (_hl : 0<=lam) (hu : lam<=1)
    (ha : h<=a) (hb : h<=b)
    (hs : z<=a ∨ z<=b)
    (h1 : d<=a+lam*(b-h)) (h2 : d<=b+lam*(a-h)) :
    z<=a+b-h ∧ d+(1-lam)*(z-h)<=a+b-h := by
  rcases hs with H|H
  · constructor
    · grind
    · have hp := Rat.mul_nonneg (show 0<=1-lam by grind) (show 0<=a-z by grind)
      grind
  · constructor
    · grind
    · have hp := Rat.mul_nonneg (show 0<=1-lam by grind) (show 0<=b-z by grind)
      grind

#print axioms parabola_energy
#print axioms zigzag_energy
#print axioms parabola_slice
#print axioms parabola_partial_area
#print axioms translation_excludes
#print axioms nonflat_bound
end ThinLower98
