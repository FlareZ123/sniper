import Std

/-! Algebraic checks for the strict rational spherical circle-incidence lift.
Geometry, pole avoidance and rational-height bounds are proved in the manuscript. -/
namespace StrictRationalCircle110

/-- The transformed power numerator after inversion. -/
theorem inversion_power_numerator (x y a b ox oy r2 : Rat) :
    ((x-ox)^2+(y-oy)^2)+((a-ox)^2+(b-oy)^2-r2)
      -2*((x-ox)*(a-ox)+(y-oy)*(b-oy))
      = (x-a)^2+(y-b)^2-r2 := by grind

/-- The planar circle's image plane in the stereographic model. -/
theorem plane_numerator (s x y a b r2 : Rat) :
    let w := a^2+b^2-r2
    let z := s^2*(x^2+y^2)
    (-2*s*a)*(2*s*x)+(-2*s*b)*(2*s*y)
      +(1-s^2*w)*(z-1)+(1+s^2*w)*(1+z)
      = 2*s^2*((x-a)^2+(y-b)^2-r2) := by grind

/-- Norm of the stereographic point numerator. -/
theorem sphere_norm (s x y : Rat) :
    (2*s*x)^2+(2*s*y)^2+(s^2*(x^2+y^2)-1)^2
      = (1+s^2*(x^2+y^2))^2 := by grind

/-- Circle image plane is non-tangent to the unit sphere. -/
theorem plane_gap (s a b r2 : Rat) :
    let w := a^2+b^2-r2
    (-2*s*a)^2+(-2*s*b)^2+(1-s^2*w)^2-(1+s^2*w)^2
      = 4*s^2*r2 := by grind

/-- Squared distance to the associated unit-sphere center, cleared. -/
theorem cross_distance_numerator (px py pz nx ny nz d : Rat)
    (hp : px^2+py^2+pz^2=1) :
    let N := nx^2+ny^2+nz^2
    (N*px+2*d*nx)^2+(N*py+2*d*ny)^2+(N*pz+2*d*nz)^2-N^2
      = 4*d*N*(d+nx*px+ny*py+nz*pz) := by grind

/-- Chord formula for stereographic coordinates, cleared denominators. -/
theorem chord_numerator (s x y u v : Rat) :
    let P := 1+s^2*(x^2+y^2)
    let Q := 1+s^2*(u^2+v^2)
    (2*s*x*Q-2*s*u*P)^2+(2*s*y*Q-2*s*v*P)^2
      +((s^2*(x^2+y^2)-1)*Q-(s^2*(u^2+v^2)-1)*P)^2
      = 4*s^2*((x-u)^2+(y-v)^2)*P*Q := by grind

/-- Equivalent polynomial form of the squared-circumdiameter-one test. -/
theorem circumdiameter_test (a b c : Rat) :
    (4*a*b*(1-c)=(a+b-c)^2) <->
    ((a-b)^2+c*(4*a*b-2*(a+b)+c)=0) := by grind

/-- Exact factorization isolates the leading coefficient without cancellation
of any uncontrolled analytic remainder. -/
theorem mixed_expansion (t A B C aa bb cc : Rat) :
    let a := 1+t*A+t^2*aa
    let b := 1+t*B+t^2*bb
    let c := t*C+t^2*cc
    (a-b)^2+c*(4*a*b-2*(a+b)+c)
      = t^2*((A-B+t*(aa-bb))^2+
          (C+t*cc)*(2*(A+B)+C+t*(2*(aa+bb)+4*A*B+cc)
          +4*t^2*(A*bb+B*aa)+4*t^3*aa*bb)) := by grind

/-- AAB leading coefficient. -/
theorem aab_coefficient (v w d : Rat) :
    (8*v-8*w)^2+4*d*(2*(8*v+8*w)+4*d)
      = 16*(4*(v-w)^2+4*d*(v+w)+d^2) := by grind

/-- ABB leading coefficient. -/
theorem abb_coefficient (v w d : Rat) :
    (8*v-8*w)^2+16*d*(2*(8*v+8*w)+16*d)
      = 64*((v-w)^2+4*d*(v+w+d)) := by grind

/-- Values at the normalized point-pole limits for the AAB test. -/
theorem aab_limit_nonzero :
    And (4*((1:Rat)-0)^2+4*(1+0)+1=9)
    (4*((0:Rat)-0)^2+4*(0+0)+1=1) := by grind

/-- The normalized circle-pole limit for the ABB test. -/
theorem abb_limit_nonzero : ((0:Rat)-0)^2+4*(0+0+1)=4 := by grind

end StrictRationalCircle110

#print axioms StrictRationalCircle110.inversion_power_numerator
#print axioms StrictRationalCircle110.plane_numerator
#print axioms StrictRationalCircle110.sphere_norm
#print axioms StrictRationalCircle110.plane_gap
#print axioms StrictRationalCircle110.cross_distance_numerator
#print axioms StrictRationalCircle110.chord_numerator
#print axioms StrictRationalCircle110.circumdiameter_test
#print axioms StrictRationalCircle110.mixed_expansion
#print axioms StrictRationalCircle110.aab_coefficient
#print axioms StrictRationalCircle110.abb_coefficient
#print axioms StrictRationalCircle110.aab_limit_nonzero
#print axioms StrictRationalCircle110.abb_limit_nonzero
