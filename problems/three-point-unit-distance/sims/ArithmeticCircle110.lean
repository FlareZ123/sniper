import Std

/-! Algebraic checks for the uniform arithmetic circle-cap argument.
Lattice reduction, ideal factorization and geometric incidence arguments are
proved in the companion manuscript. -/
namespace ArithmeticCircle110

theorem binary_norm_completion (a b c i j : Int) :
    a*(a*i^2+2*b*i*j+c*j^2) =
      (a*i+b*j)^2+(a*c-b^2)*j^2 := by grind

theorem reduced_determinant (a b c : Rat) (ha : 0 < a)
    (hc : a <= c) (hb : -a <= 2*b) (hb' : 2*b <= a) :
    3*a^2 <= 4*(a*c-b^2) := by
  have h1 : 0 <= (a-2*b)*(a+2*b) := Rat.mul_nonneg (by grind) (by grind)
  have h2 : 0 <= a*(c-a) := Rat.mul_nonneg (by grind) (by grind)
  grind

theorem lagrange (a b c x y z : Int) :
    (b*z-c*y)^2+(c*x-a*z)^2+(a*y-b*x)^2 =
    (a^2+b^2+c^2)*(x^2+y^2+z^2)-(a*x+b*y+c*z)^2 := by grind

/-- The area determinant is zero when the third point is a midpoint,
so the cleared circumdiameter-one polynomial is nonzero. -/
theorem midpoint_circumdiameter_polynomial (a : Rat) :
    let b := a/4
    let c := a/4
    a^2+b^2+c^2-2*a*b-2*a*c-2*b*c+4*a*b*c = a^3/4 := by grind

theorem circumcenter_dot_u (a b c x y z : Rat) :
    let nx := b*z-c*y
    let ny := c*x-a*z
    let nz := a*y-b*x
    let uu := a^2+b^2+c^2
    let vv := x^2+y^2+z^2
    let cx := uu*(y*nz-z*ny)+vv*(ny*c-nz*b)
    let cy := uu*(z*nx-x*nz)+vv*(nz*a-nx*c)
    let cz := uu*(x*ny-y*nx)+vv*(nx*b-ny*a)
    cx*a+cy*b+cz*c = uu*(nx^2+ny^2+nz^2) := by grind

theorem circumcenter_dot_v (a b c x y z : Rat) :
    let nx := b*z-c*y
    let ny := c*x-a*z
    let nz := a*y-b*x
    let uu := a^2+b^2+c^2
    let vv := x^2+y^2+z^2
    let cx := uu*(y*nz-z*ny)+vv*(ny*c-nz*b)
    let cy := uu*(z*nx-x*nz)+vv*(nz*a-nx*c)
    let cz := uu*(x*ny-y*nx)+vv*(nx*b-ny*a)
    cx*x+cy*y+cz*z = vv*(nx^2+ny^2+nz^2) := by grind

theorem circumcenter_plane (a b c x y z : Rat) :
    let nx := b*z-c*y
    let ny := c*x-a*z
    let nz := a*y-b*x
    let uu := a^2+b^2+c^2
    let vv := x^2+y^2+z^2
    let cx := uu*(y*nz-z*ny)+vv*(ny*c-nz*b)
    let cy := uu*(z*nx-x*nz)+vv*(nz*a-nx*c)
    let cz := uu*(x*ny-y*nx)+vv*(nx*b-ny*a)
    cx*nx+cy*ny+cz*nz = 0 := by grind

theorem midpoint_ball_identity (ax ay az bx byy bz x y z : Rat) :
    (x-ax)*(x-bx)+(y-ay)*(y-byy)+(z-az)*(z-bz) =
    (x-(ax+bx)/2)^2+(y-(ay+byy)/2)^2+(z-(az+bz)/2)^2
      -((ax-bx)^2+(ay-byy)^2+(az-bz)^2)/4 := by grind

end ArithmeticCircle110

#print axioms ArithmeticCircle110.binary_norm_completion
#print axioms ArithmeticCircle110.reduced_determinant
#print axioms ArithmeticCircle110.lagrange
#print axioms ArithmeticCircle110.midpoint_circumdiameter_polynomial
#print axioms ArithmeticCircle110.circumcenter_dot_u
#print axioms ArithmeticCircle110.circumcenter_dot_v
#print axioms ArithmeticCircle110.circumcenter_plane
#print axioms ArithmeticCircle110.midpoint_ball_identity
