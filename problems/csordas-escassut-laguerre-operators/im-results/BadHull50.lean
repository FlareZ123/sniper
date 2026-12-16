import Std

-- Exact algebra used in the sparse-triple and tilted-resonance examples.
-- The analytic normal-family and zero-count arguments are in the manuscript.

theorem sq_nonneg (x : Rat) : 0 <= x*x := by
  by_cases hx : 0 <= x
  . exact Rat.mul_nonneg hx hx
  . have hn : 0 <= -x := by grind
    have hh := Rat.mul_nonneg hn hn
    grind

theorem triple_laguerre (x v : Rat) :
    (3*x*x+v*v)^2 - (x*(x*x+v*v))*(6*x) =
       3*x^4+v^4 := by grind

theorem triple_strict (x v : Rat) (hv : v ≠ 0) :
    0 < (3*x*x+v*v)^2 - (x*(x*x+v*v))*(6*x) := by
  rw [triple_laguerre]
  have hx := sq_nonneg (x*x)
  have hv2 : 0 < v*v := by
    by_cases h : 0 < v
    . exact Rat.mul_pos h h
    . have hneg : 0 < -v := by grind
      have hh := Rat.mul_pos hneg hneg
      grind
  have hv4 := Rat.mul_pos hv2 hv2
  grind

theorem triple_cubic_shift (z a b c v : Rat) :
    (z^3 + 3*a*z^2 + (3*b+v^2)*z + c+a*v^2) =
    (z+a)^3 + (3*b+v^2-3*a^2)*(z+a) + (2*a^3-3*a*b+c) := by grind

theorem resonance_parameter (rho b c mu : Rat) (h : mu*(b+c)=rho) :
    mu*b-rho = -mu*c := by grind

theorem distance_transfer (d Y r : Rat) (_hd : 0 < d) (hY : 0 <= Y)
    (hr : d <= r) : d*(r+Y) <= (d+Y)*r := by
  have hh : 0 <= Y*(r-d) := Rat.mul_nonneg hY (by grind)
  grind

theorem pair_realification (u v z : Rat) (_hu : u ≠ 0) :
    ((u-z)^2+v^2)*u^2 - (u-z)^2*(u^2+v^2) = v^2*(2*u*z-z^2) := by grind

#print axioms triple_laguerre
#print axioms triple_strict
#print axioms triple_cubic_shift
#print axioms resonance_parameter
#print axioms distance_transfer
#print axioms pair_realification
