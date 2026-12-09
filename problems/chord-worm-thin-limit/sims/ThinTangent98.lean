import Std

namespace ThinTangent98

-- Algebraic identities for the general endpoint reduction and rational tangent certificate.
-- The Hilbert-space reduction, Helly argument, and exhaustive simplex subdivision
-- are independent analytic and exact-integer arguments, not formalized here.

theorem tangent_square (h k x : Rat) (hk : 4*h*k=1) :
    (h*(1-x)+k*x)^2-x*(1-x)=(h*(1-x)-k*x)^2 := by grind

theorem tangent_intersection (h k u v : Rat) (hk : 4*h*k=1) (uv : 4*u*v=1)
    (x : Rat) (hx : (1+4*h*u)*x=4*h*u) :
    h*(1-x)+k*x=u*(1-x)+v*x := by
  grind

theorem natural_bilinear (p q r z t : Rat) (h : p+q+r=1) :
    q*(1-q)-p*p*z-r*r*t+2*(p*(1-r)*z+r*(1-p)*t-p*r*z*t)
      =q*(1-q)+p*(p+2*q)*z+r*(r+2*q)*t-2*p*r*z*t := by grind

theorem reverse_bilinear (p q r z t : Rat) (h : p+q+r=1) :
    q*(1-q)-(1-p)^2*z-(1-r)^2*t+2*((1-p)*r*z+(1-r)*p*t-(1-p)*(1-r)*z*t)
      =q*(1-q)+(1-p)*(r-q)*z+(1-r)*(p-q)*t-2*(1-p)*(1-r)*z*t := by grind

theorem bilinear_rectangle (A B C D z t : Rat) :
    A+B*z+C*t+D*z*t = (1-z)*(1-t)*A + z*(1-t)*(A+B) +
      (1-z)*t*(A+C)+z*t*(A+B+C+D) := by grind

theorem clear_pair_denominators (h p r q u v g k A B L V : Rat)
    (ha : A=1-u) (hb : B=1-v)
    (hl : L*A*B=2*h*A*B+p*g*B+r*k*A)
    (hv : V*A*B=q*(1-q)*A*B+p*(p+2*q)*u*B+r*(r+2*q)*v*A-2*p*r*u*v) :
    (2*h*A*B+p*g*B+r*k*A)^2-
       (q*(1-q)*A*B+p*(p+2*q)*u*B+r*(r+2*q)*v*A-2*p*r*u*v)*A*B
      = (L*L-V)*A*A*B*B := by grind

theorem symmetric_cross (x q w v : Rat) (hq : q=1-2*x) (hw : w=x*x)
    (hv : v*(q+w)=q*(q*(1-q)+4*w)) :
    v*(1-x)^2=2*x*(1-2*x) := by grind

theorem affine_support (a b c d h h0 B : Rat)
    (hb : b<=0) (hd : 0<=d)
    (h1 : a+b*h0=B) (h2 : c+d*h0=B) :
    B<=a+b*h ∨ B<=c+d*h := by
  rcases (Rat.le_total : h<=h0 ∨ h0<=h) with hh|hh
  · left
    have H := Rat.mul_nonneg (show 0<= -b by grind) (show 0<=h0-h by grind)
    grind
  · right
    have H := Rat.mul_nonneg hd (show 0<=h-h0 by grind)
    grind

#print axioms tangent_square
#print axioms tangent_intersection
#print axioms natural_bilinear
#print axioms reverse_bilinear
#print axioms bilinear_rectangle
#print axioms clear_pair_denominators
#print axioms symmetric_cross
#print axioms affine_support
end ThinTangent98
