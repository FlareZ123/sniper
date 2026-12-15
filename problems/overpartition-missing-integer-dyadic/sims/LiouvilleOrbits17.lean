import Std

namespace LiouvilleOrbits17

-- Coordinates for the exact rational swap; the modulus is not needed here.
theorem swap_invariant_mod (a d r a' d' m c b : Int)
    (ha : a'=a*r*r+m*c) (hd : d'*r = -d+m*b) :
    a'*d'*d' - a*d*d = m*(c*d'*d' - 2*a*d*b + m*a*b*b) := by grind

theorem reflection_polynomial (a d : Int) : a*(-d)*(-d)=a*d*d := by grind

-- The denominator of the swapped inverse coordinate is -d; multiplication
-- by d verifies the affine transformation x -> -x-h.
theorem inverse_affine (d x h : Int) (hx : d*x=1) :
    d*(-x-h) = -(1+h*d) := by grind

-- The same proof works in an arbitrary integer residue ring via a witness.
theorem inverse_affine_mod (d x h m c : Int) (hx : d*x=1+m*c) :
    d*(-x-h) + (1+h*d) = m*(-c) := by grind

-- Positive/negative pair of inverse-coordinate reflections generates
-- a translation. This is the entire orbit mechanism on the inverse.
theorem translation (x h : Int) : -(-x-h) = x+h := by omega

theorem iterate_translation (x h t : Int) : (x+h*t)+h=x+h*(t+1) := by grind

-- If the complementary divisor is > N/2, a positive odd factor
-- cannot be >= 3 (the norm equation gives a*z < N).
theorem complementary_factor (N a z v : Int)
    (ha : 1 <= a) (hz : 0 < z) (hlarge : N < 2*z)
    (hodd : a % 2 = 1) (hv : 0 <= v*v)
    (hn : v*v+a*z=N) : a=1 := by
  by_cases h : a = 1
  · exact h
  · have ha3 : 3 <= a := by omega
    have hh : 0 <= (a-3)*z := Int.mul_nonneg (by omega) (by omega)
    grind

#print axioms swap_invariant_mod
#print axioms reflection_polynomial
#print axioms inverse_affine
#print axioms inverse_affine_mod
#print axioms translation
#print axioms iterate_translation
#print axioms complementary_factor
end LiouvilleOrbits17
