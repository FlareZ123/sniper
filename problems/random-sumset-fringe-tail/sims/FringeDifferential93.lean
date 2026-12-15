import Std

/-! Exact universal algebra behind the differential-transcendence proof.
The analytic estimates and boundary regularity argument are proved in prose. -/
namespace FringeDifferential93
open Lean.Grind

theorem cross_residual {R : Type*} [CommRing R] (t c d : R) :
    (1-t)*c-(c-d)=d-t*c := by grind

theorem self_residual_factor {R : Type*} [CommRing R]
    (t x y c d gamma : R) :
    (1-t^2)*(1+y)*(x+c)
      -(1+t)*((1+x)*(1-d)-(1+y)*(1-c))-t*gamma*(c-d)
    = (1-t^2)*t*(x^2-(gamma+1)*c)
      +(y-t*x)*(1+t)*(1+(1-t)*x-t*c)
      +(d-t^2*c)*((1+t)*(1+x)+t*gamma) := by grind

theorem ideal_residual_zero {R : Type*} [CommRing R]
    (t x c gamma : R) (h : x^2=(gamma+1)*c) :
    (1-t^2)*(1+t*x)*(x+c)
      -(1+t)*((1+x)*(1-t^2*c)-(1+t*x)*(1-c))
      -t*gamma*(c-t^2*c) = 0 := by
  rw [self_residual_factor, h]
  grind

theorem quadratic_error {R : Type*} [CommRing R] (r : R) :
    (1-r)^2-(1-r^2)=2*(r^2-r) := by grind

theorem neighboring_leading {R : Type*} [CommRing R]
    (t beta r x eta : R) :
    (beta*(1-r)*x*t+1)*(1-t^2)
      +(1+beta*(1-eta*r)*x*t)*(t^2-1)
    = -beta*(1-eta)*r*x*t*(1-t^2) := by grind

theorem reciprocal_angular_factor {R : Type*} [CommRing R]
    (t inv : R) (h : t*inv=1) :
    (1-t^2)+t^2*(1-inv^2)=0 := by
  have hh : t^2*inv^2=1 := by calc
    t^2*inv^2=(t*inv)^2 := by grind
    _=1 := by rw [h]; ring
  grind

theorem coefficient_reciprocal {R : Type*} [CommRing R] (x y : R)
    (h : x*y=1) : x*(1-y)=x-1 := by grind

#print axioms cross_residual
#print axioms self_residual_factor
#print axioms ideal_residual_zero
#print axioms quadratic_error
#print axioms neighboring_leading
#print axioms reciprocal_angular_factor
#print axioms coefficient_reciprocal
end FringeDifferential93
