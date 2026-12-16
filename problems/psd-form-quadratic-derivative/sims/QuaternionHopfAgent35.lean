import Std
open Int

theorem jacobian_star (a b c d e f : Int) :
  (-a) * (e*d - (-d)*b) - (-b) * (a*d - (-d)*(-f)) + (-c) * (a*b - e*(-f)) =
  -(a*b*c + a*d*e + b*d*f + c*e*f) := by
  grind

theorem hopf_identity (u0 u1 u2 u3 v0 v1 v2 v3 : Int) :
  (u0*u0+u1*u1+u2*u2+u3*u3-v0*v0-v1*v1-v2*v2-v3*v3)^2 +
  (2*(u0*v0+u1*v1+u2*v2+u3*v3))^2 +
  (2*(-u0*v1+u1*v0+u2*v3-u3*v2))^2 +
  (2*(-u0*v2-u1*v3+u2*v0+u3*v1))^2 +
  (2*(-u0*v3+u1*v2-u2*v1+u3*v0))^2 =
  (u0*u0+u1*u1+u2*u2+u3*u3+v0*v0+v1*v1+v2*v2+v3*v3)^2 := by
  grind

theorem cyclic_sum (p q t : Int) :
  1-(t*(1-q))-(p*(1-t))-(q*(1-p)) =
  p*q*t+(1-p)*(1-q)*(1-t) := by grind

theorem cyclic_product (p q t : Int) :
  (t*(1-q))*(p*(1-t))*(q*(1-p)) =
  p*q*t*((1-p)*(1-q)*(1-t)) := by grind

theorem reconstruction_identity (x y z u : Int) :
  (y+u)*(1-z-x-u)-y*(1-x)*(1-z) =
  (1-x-y-z)*u-u*u-x*y*z := by grind

#print axioms jacobian_star
#print axioms hopf_identity
#print axioms cyclic_sum
#print axioms cyclic_product
#print axioms reconstruction_identity
