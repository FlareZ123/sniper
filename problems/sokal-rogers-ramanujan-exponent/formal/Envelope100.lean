import Lean
namespace Envelope100

-- Put a=x/(x+y). Multiplication by (x+y)^4 clears the
-- squared comparison sqrt(1+24(1-a)^2/(1-a+a^2)) <= 5-2a.
theorem envelope_identity (x y : Int) :
  (3*x+5*y)^2 * (x*x+x*y+y*y) -
  (x+y)^2 * (x*x+x*y+25*y*y) =
  4*x*((x+y)^3+6*x*y*(x+y)+x^3) := by grind

theorem envelope_strict (x y : Int) (hx : 0 < x) (hy : 0 < y) :
  (x+y)^2 * (x*x+x*y+25*y*y) <
  (3*x+5*y)^2 * (x*x+x*y+y*y) := by
  have h := envelope_identity x y
  have hsum : 0 < x+y := by omega
  have h1 : 0 < (x+y)^3 := Int.pow_pos hsum
  have h2 : 0 < x^3 := Int.pow_pos hx
  have h3 : 0 < 6*x*y*(x+y) := by
    exact Int.mul_pos (Int.mul_pos (Int.mul_pos (by decide) hx) hy) hsum
  have h4 : 0 < 4*x*((x+y)^3+6*x*y*(x+y)+x^3) :=
    Int.mul_pos (Int.mul_pos (by decide) hx) (by omega)
  omega

-- c3(a) is strictly decreasing on (0,1), by cross multiplication.
theorem c3_difference (x y : Int) :
  (1-x)^2*(1-y+y^2) - (1-y)^2*(1-x+x^2) =
  (y-x)*(1-x*y) := by grind

theorem c3_strict (x y z : Int) (hx : 0 ≤ x) (hxy : x < y) (hy : y < z) :
  (z-y)^2*(z^2-x*z+x^2) < (z-x)^2*(z^2-y*z+y^2) := by
  have hid : (z-x)^2*(z^2-y*z+y^2) - (z-y)^2*(z^2-x*z+x^2) =
      z*(y-x)*(z^2-x*y) := by grind
  have h1 : 0 < z := by omega
  have h2 : 0 < y-x := by omega
  have h3 : 0 < z^2-x*y := by
    have h4 : 0 ≤ (y-x)*y := Int.mul_nonneg (by omega) (by omega)
    have h5 : 0 < (z-y)*(z+y) := Int.mul_pos (by omega) (by omega)
    grind
  have h4 : 0 < z*(y-x)*(z^2-x*y) := Int.mul_pos (Int.mul_pos h1 h2) h3
  omega

#print axioms envelope_identity
#print axioms envelope_strict
#print axioms c3_difference
#print axioms c3_strict
end Envelope100
