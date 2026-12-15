import Std

set_option maxHeartbeats 1000000

-- The rank-two three-term identity, in coordinates.  The 4x4 version
-- is obtained by quotienting by the two common row vectors.
theorem plucker2 (a b c d e f g h : Int) :
    (a*d-b*c)*(e*h-f*g) - (a*f-b*e)*(c*h-d*g) +
      (a*h-b*g)*(c*f-d*e) = 0 := by
  grind

-- The two sign patterns of the convex-ball certificate force zeros.
theorem sameSignZero (a b c : Int) (ha : a <= 0) (hb : b <= 0)
    (hc : c <= 0) (h : a+b+c = 0) : a = 0 ∧ b = 0 ∧ c = 0 := by
  omega

theorem nonnegZero (a b c : Int) (ha : 0 <= a) (hb : 0 <= b)
    (hc : 0 <= c) (h : a+b+c = 0) : a = 0 ∧ b = 0 ∧ c = 0 := by
  omega

-- A generic certificate for the exact four strict multipliers in the
-- two Pluecker identities.  Real geometry uses the same ordered-field argument.
theorem fourZero (x y z w p q r u v : Int)
    (hp : p ≠ 0) (hq : q ≠ 0) (hr : r ≠ 0)
    (h1 : x*p - y*u + z*q = 0)
    (h2 : w*p - y*r + z*v = 0)
    (hxp : x*p <= 0) (hyu : - (y*u) <= 0) (hzq : z*q <= 0)
    (hwp : 0 <= w*p) (hyr : 0 <= -(y*r)) (hzv : 0 <= z*v) :
    x = 0 ∧ y = 0 ∧ z = 0 ∧ w = 0 := by
  have t1 := sameSignZero (x*p) (-(y*u)) (z*q) hxp hyu hzq (by omega)
  have t2 := nonnegZero (w*p) (-(y*r)) (z*v) hwp hyr hzv (by omega)
  have hy : y*r = 0 := by omega
  exact ⟨(Int.mul_eq_zero.mp t1.1).resolve_right hp,
    (Int.mul_eq_zero.mp hy).resolve_right hr,
    (Int.mul_eq_zero.mp t1.2.2).resolve_right hq,
    (Int.mul_eq_zero.mp t2.1).resolve_right hp⟩

#print axioms plucker2
#print axioms sameSignZero
#print axioms nonnegZero
#print axioms fourZero
