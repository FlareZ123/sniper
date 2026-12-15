import Lean
open Lean
open Lean.Grind

namespace OddOverlapRecognition110

private theorem sq_nonneg (x : Rat) : 0 <= x*x := by
  rcases (show 0 ≤ x ∨ 0 ≤ -x by grind) with h | h
  . exact Rat.mul_nonneg h h
  . have hh := Rat.mul_nonneg h h
    grind

-- Multiply the harmonic superadditivity inequality by its three
-- positive denominators: the difference is a single square.
theorem harmonic_superadditivity_identity (p q u v : Rat) :
    (p+u)*(q+v)*(p+q)*(u+v)
      - (p*q*(u+v)+u*v*(p+q))*(p+q+u+v)
      = (p*v-q*u)*(p*v-q*u) := by grind

-- Tangent representation of H(p,q)=pq/(p+q).
theorem harmonic_tangent_identity (p q theta : Rat) :
    (p+q)*(theta*theta*p+(1-theta)*(1-theta)*q)-p*q
      = ((p+q)*theta-q)*((p+q)*theta-q) := by grind

-- Uniform-grid approximation: h is half the grid spacing.
-- At an interior nearest-grid point, the squared tangent error is
-- bounded by h/(1-h) times the harmonic value.
theorem grid_interior (theta z h : Rat)
    (hh : 0 <= h) (hh' : h <= 1/2)
    (hl : h <= theta) (hr : theta <= 1-h)
    (hd : (theta-z)*(theta-z) <= h*h) :
    (1-h)*(theta-z)*(theta-z) <= h*theta*(1-theta) := by
  have h1 := Rat.mul_nonneg (show 0 <= theta-h by grind)
    (show 0 <= 1-h-theta by grind)
  have h2 := Rat.mul_nonneg hh (show 0 <= theta*(1-theta)-h*(1-h) by grind)
  have h3 := Rat.mul_nonneg (show 0 <= 1-h by grind)
    (show 0 <= h*h-(theta-z)*(theta-z) by grind)
  grind

theorem grid_left_endpoint (theta h : Rat)
    (ht : 0 <= theta) (hh : theta <= h) :
    (1-h)*theta*theta <= h*theta*(1-theta) := by
  have h1 := Rat.mul_nonneg ht (show 0 <= h-theta by grind)
  grind

theorem grid_right_endpoint (theta h : Rat)
    (ht : theta <= 1) (hh : 1-h <= theta) :
    (1-h)*(1-theta)*(1-theta) <= h*theta*(1-theta) := by
  have h1 := Rat.mul_nonneg (show 0 <= 1-theta by grind)
    (show 0 <= theta+h-1 by grind)
  grind

-- For a row with shared magnitudes A,B and loss h=min(A*t,B*s).
theorem shared_row_harmonic (t s A B h : Rat)
    (ht : 0 <= t) (hs : 0 <= s)
    (ha : h <= A*t) (hb : h <= B*s) :
    (t+s)*h <= (A+B)*t*s := by
  have h1 := Rat.mul_nonneg hs (show 0 <= A*t-h by grind)
  have h2 := Rat.mul_nonneg ht (show 0 <= B*s-h by grind)
  grind

-- Piecewise affine knapsack output F(q)=a*q+b, b>=0. The reciprocal
-- term is convex: for x,y>0, z=lambda*x+(1-lambda)*y, this is
-- the cross-multiplied Jensen difference for 1/z.
theorem reciprocal_convexity_identity (x y lam : Rat) :
    (lam*y+(1-lam)*x)*(lam*x+(1-lam)*y)-x*y
      = lam*(1-lam)*(x-y)*(x-y) := by grind

theorem reciprocal_convexity (x y lam : Rat)
    (hl : 0 <= lam) (hr : lam <= 1) :
    x*y <= (lam*y+(1-lam)*x)*(lam*x+(1-lam)*y) := by
  have h1 := Rat.mul_nonneg hl (show 0 <= 1-lam by grind)
  have h2 := Rat.mul_nonneg h1 (sq_nonneg (x-y))
  grind

-- Rational quadratic grid: theta(z)=z^2/[z^2+(1-z)^2].
theorem quadratic_grid_cross (z w : Rat) :
    z*z*(w*w+(1-w)*(1-w))-w*w*(z*z+(1-z)*(1-z)) =
      (z-w)*(z+w-2*z*w) := by grind

theorem quadratic_grid_denominator (w : Rat) :
    1/2 <= w*w+(1-w)*(1-w) := by
  have h := sq_nonneg (2*w-1)
  grind

theorem quadratic_grid_numerator_left (z w h : Rat)
    (_hz : 0 <= z) (hz' : z <= 1/2) (hh : h <= z)
    (hw : w-z <= h) : z+w-2*z*w <= 3*z*(1-z) := by
  have h1 := Rat.mul_nonneg (show 0 <= 1-2*z by grind)
    (show 0 <= z-(w-z) by grind)
  have h2 := sq_nonneg z
  grind

theorem quadratic_grid_numerator_right (z w h : Rat)
    (hz : 1/2 <= z) (_hz' : z <= 1) (hh : h <= 1-z)
    (hw : z-w <= h) : z+w-2*z*w <= 3*z*(1-z) := by
  have h1 := Rat.mul_nonneg (show 0 <= 2*z-1 by grind)
    (show 0 <= 1-z-(z-w) by grind)
  have h2 := sq_nonneg (1-z)
  grind

#print axioms harmonic_superadditivity_identity
#print axioms harmonic_tangent_identity
#print axioms grid_interior
#print axioms grid_left_endpoint
#print axioms grid_right_endpoint
#print axioms shared_row_harmonic
#print axioms reciprocal_convexity_identity
#print axioms reciprocal_convexity
#print axioms quadratic_grid_cross
#print axioms quadratic_grid_denominator
#print axioms quadratic_grid_numerator_left
#print axioms quadratic_grid_numerator_right

end OddOverlapRecognition110
