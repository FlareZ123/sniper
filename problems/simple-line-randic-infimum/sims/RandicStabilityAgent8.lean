import Std
import Lean

/-- The uniform surplus 1/10 in the high-degree corner bound is justified
by this exact polynomial identity. -/
theorem high_surplus_identity (d : Int) :
  10*(24*d^3-41*d^2-10*d-9)-72*(d-1)*(d+1)^2 =
  96+1616*(d-3)+1030*(d-3)^2+168*(d-3)^3 := by
  grind

theorem high_surplus_positive (d : Int) (hd : 3 <= d) :
  0 < 10*(24*d^3-41*d^2-10*d-9)-72*(d-1)*(d+1)^2 := by
  rw [high_surplus_identity]
  have h : 0 <= d-3 := by omega
  have h2 : 0 <= (d-3)^2 := by
    have h2p := Int.mul_nonneg h h
    simpa [Int.pow_succ] using h2p
  have h3 : 0 <= (d-3)^3 := by
    have h3p := Int.mul_nonneg h2 h
    simpa [Int.pow_succ] using h3p
  have h4 : 0 <= 1616*(d-3) := Int.mul_nonneg (by decide) h
  have h5 : 0 <= 1030*(d-3)^2 := Int.mul_nonneg (by decide) h2
  have h6 : 0 <= 168*(d-3)^3 := Int.mul_nonneg (by decide) h3
  omega

/-- Rational lower bounds to the two square roots in the smaller witness. -/
theorem witness_sqrt_bounds :
  (35566838487557 : Int)^2 <= 1265*(10^12)^2 ∧
  (619546608416186 : Int)^2 <= 383838*(10^12)^2 := by decide

/-- Common-denominator rational upper bound to the exact Randić ratio.
All arithmetic is kernel-checked; the graph counting proof remains analytic. -/
theorem witness_rational_bound :
  let h : Int := 945
  let r : Int := 320
  let d : Int := 1265
  let Q : Int := 383838
  let B : Int := 10^12
  let l : Int := 35566838487557
  let u : Int := 619546608416186
  let den : Int := 2*d*Q*l*u
  let num : Int := h*B*(2*d*Q*u)+h*(h-1)*(Q*l*u)+r*(d*Q*l*u)-r*h*(d*l*u)+h*r*B^2*(2*d*Q)
  4*num < (2*h+r)*den := by decide

#print axioms high_surplus_identity
#print axioms high_surplus_positive
#print axioms witness_sqrt_bounds
#print axioms witness_rational_bound
