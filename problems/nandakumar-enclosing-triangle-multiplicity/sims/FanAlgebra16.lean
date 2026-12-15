import Lean

namespace FanAlgebra16

-- Algebraic portion of the perimeter fan argument. The real-variable
-- implicit-function and compactness arguments are not encoded here.
def a (x : Rat) : Rat := 1 / x - x

def p (C x y : Rat) : Rat := C * y * x^2 / (1 + x^2)

def q (C x y : Rat) : Rat := C * x * y^2 / (1 + y^2)

def apex (x y : Rat) : Rat := (1 - x*y)/(x+y)

def chord (C x y : Rat) : Rat := (C*(1-x*y) - p C x y * a x - q C x y * a y)/2

theorem normal_denominator (x y : Rat) (hx : 0 < x) (hy : 0 < y) :
    (a x + a y) * (x*y) = (x+y)*(1-x*y) := by
  unfold a
  grind

theorem stationarity_left (C x y : Rat) (hx : 0 < x) :
    p C x y * (1 + x^2) = C*y*x^2 := by
  have hx2 : 0 < x^2 := Rat.pow_pos hx
  unfold p
  grind

theorem stationarity_right (C x y : Rat) (hy : 0 < y) :
    q C x y * (1 + y^2) = C*x*y^2 := by
  have hy2 : 0 < y^2 := Rat.pow_pos hy
  unfold q
  grind

theorem stationary_metric_left (C x y : Rat) (hx : 0 < x) :
    p C x y * (4 + a x ^ 2) = C*y*(1+x^2) := by
  have hx2 : 0 < x^2 := Rat.pow_pos hx
  unfold p a
  grind

theorem stationary_metric_right (C x y : Rat) (hy : 0 < y) :
    q C x y * (4 + a y ^ 2) = C*x*(1+y^2) := by
  have hy2 : 0 < y^2 := Rat.pow_pos hy
  unfold q a
  grind

theorem chord_balance (C x y : Rat) (hx : 0 < x) (hy : 0 < y) :
    p C x y * (4 + a x ^ 2) - q C x y * (4 + a y ^ 2) = C*(y-x)*(1-x*y) := by
  rw [stationary_metric_left C x y hx, stationary_metric_right C x y hy]
  grind

theorem apex_balance (x y : Rat) (hx : 0 < x) (hy : 0 < y) :
    x * apex x y * (a x + a y) - a y * (1-x*y) = (y-x)*(1-x*y) := by
  unfold apex a
  grind

theorem excircle_identity (C x y : Rat) (hx : 0 < x) (hy : 0 < y) :
    2*(2*(p C x y - q C x y) + a y * chord C x y) +
      p C x y * a x * (a x+a y) = C*x*apex x y*(a x+a y) := by
  have h1 := chord_balance C x y hx hy
  have h2 := apex_balance x y hx hy
  unfold chord
  grind

theorem hessian_numerator (C x y : Rat) (hx : 0 < x) (hy : 0 < y) :
    4 * p C x y * q C x y * (1+x^2)*(1+y^2) - C^2*x^3*y^3*(1+x^2)*(1+y^2) =
      C^2*x^3*y^3*(4-(1+x^2)*(1+y^2)) := by
  have h1 := stationarity_left C x y hx
  have h2 := stationarity_right C x y hy
  grind

-- The exact algebra behind the support-function coefficient Cxy/(x+y).
theorem radius_identity (C x y : Rat) (hx : 0 < x) (hy : 0 < y) :
    C*x*y/(x+y) * (a x + a y) = C*(1-x*y) := by
  unfold a
  grind

end FanAlgebra16

#print axioms FanAlgebra16.normal_denominator
#print axioms FanAlgebra16.stationarity_left
#print axioms FanAlgebra16.stationarity_right
#print axioms FanAlgebra16.stationary_metric_left
#print axioms FanAlgebra16.stationary_metric_right
#print axioms FanAlgebra16.chord_balance
#print axioms FanAlgebra16.apex_balance
#print axioms FanAlgebra16.excircle_identity
#print axioms FanAlgebra16.hessian_numerator
#print axioms FanAlgebra16.radius_identity
