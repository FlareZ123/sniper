import Lean
open Lean.Grind

set_option maxHeartbeats 3000000

namespace TwoPlaneScalars44
variable {K : Type} [Field K]

/-- The two homogeneous Walsh-slice systems have the same determinant. -/
theorem det_identity (a b c d e f g h : K) :
    e * h * b * c - f * g * a * d = -(a*d*f*g-b*c*e*h) := by grind

/-- A nonzero determinant forces a homogeneous slice to vanish. -/
theorem slice_zero (a b c d e f g h p q r s : K)
    (hn : Not (a*d*f*g-b*c*e*h=0))
    (h0 : e*p+f*q=0) (h1 : g*r+h*s=0)
    (h2 : a*p+b*r=0) (h3 : c*q+d*s=0) :
    p=0 /\ q=0 /\ r=0 /\ s=0 := by
  have hp : (a*d*f*g-b*c*e*h)*p=0 := by grind
  have hq : (a*d*f*g-b*c*e*h)*q=0 := by grind
  have hr : (a*d*f*g-b*c*e*h)*r=0 := by grind
  have hs : (a*d*f*g-b*c*e*h)*s=0 := by grind
  grind

/-- Three compact consequences of the slice/orbit equations once A2=0. -/
theorem sparse_scalar (c d x y z t p q r s : K)
    (h0 : z+c*p=0) (h1 : p+c*z=0)
    (h2 : x+c*q=0) (h3 : q+c*x=0)
    (h4 : y+d*r=0) (h5 : c+d*y+r=0)
    (h6 : t+d*s=1) (h7 : d*t+s=0) :
    (1-c*c)*z=0 /\ (1-c*c)*x=0 /\
    d*c+(d*d-1)*y=0 /\ (1-d*d)*t=1 := by grind

/-- The aligned-active residual gives equal squared amplitudes. -/
theorem aligned_square (d h t s : K) (hn : Not (t=0))
    (h0 : d*t+h*s=0) (h1 : d*s+h*t=0) : d*d=h*h := by
  have hh : (d*d-h*h)*t=0 := by grind
  grind

/-- The opposed-mean residual gives the reciprocal condition. -/
theorem opposed_product (c e x y : K)
    (h0 : e*x= -c) (h1 : c*y= -e) (h2 : c*e+x+y=0) :
    (c*c-1)*(e*e-1)=1 := by grind

/-- The alternating covector equations in the type-II proof. -/
theorem proportional (r y z : K) (h0 : r*y+z=0) (h1 : y+r*z=0)
    (hn : Not (y=0) \/ Not (z=0)) : r*r=1 := by
  have hy : Not (y=0) := by grind
  have hp : (r*r-1)*y=0 := by grind
  grind

#print axioms slice_zero
#print axioms sparse_scalar
#print axioms aligned_square
#print axioms opposed_product
#print axioms proportional
end TwoPlaneScalars44
