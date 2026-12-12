import Std
namespace GrowingCluster4

-- Algebra behind the real exponential and positive affine invariance.
theorem laguerre_tilt (u v w b : Rat) :
    (v + b*u)*(v + b*u) - u*(w + 2*b*v + b*b*u) = v*v - u*w := by
  grind

theorem laguerre_affine (u v w c s : Rat) :
    (c*s*v)*(c*s*v) - (c*u)*(c*s*s*w) = c*c*s*s*(v*v-u*w) := by
  grind

theorem symmetric_limit_negative (a b : Rat) (ha : 0 < a) (hb : 0 < b) :
    0 > -(a*b) := by
  have h := Rat.mul_pos ha hb
  grind

theorem quadratic_limit_negative : (0 : Rat)^2 - 1*1 < 0 := by grind

-- Algebra of the shifted symbol roots and the residual exponential.
theorem shifted_reciprocal (s t b : Rat) (h : (1-b*t)*s = t) :
    s-t = b*t*s := by grind

-- The Laurent-coefficient calculation for the symmetric geometric example.
theorem symmetric_geometric_jets (u v : Rat) (hu : 0 < 1-u) (hv : 0 < 1-v) :
    (0 : Rat)^2 - (1-u)*(1-v) < 0 := by
  have h := Rat.mul_pos hu hv
  grind

#print axioms laguerre_tilt
#print axioms laguerre_affine
#print axioms symmetric_limit_negative
#print axioms quadratic_limit_negative
#print axioms shifted_reciprocal
#print axioms symmetric_geometric_jets
end GrowingCluster4
