import Std

/-! Scalar checks for the two-map sphere classification and the admissible
spherical lift. The rational algebraic geometry, differential argument, and
genericity proof remain in the companion manuscript. -/

theorem stereo_norm (t : Rat) :
    4*t+(t-1)^2=(t+1)^2 := by grind

theorem stereo_chord (t u v : Rat) :
    2*(1+t)*(1+u)-2*(4*v+(t-1)*(u-1))=4*(t+u-2*v) := by grind

theorem stereo_circle_plane (t w ax : Rat) :
    (1+w)*(1+t)+(1-w)*(t-1)-4*ax=2*(t-2*ax+w) := by grind

theorem spherical_lift_denominator (t a w r : Rat) (h : w=a-r) :
    4*t*a+(1-t*w)^2-(1+t*w)^2=4*t*r := by grind

theorem inversion_power_sum (x y o a th : Rat)
    (h : a=x+th*(y-x)) :
    th*(y-o)^2+(1-th)*(x-o)^2=(a-o)^2+th*(1-th)*(x-y)^2 := by grind

theorem parallel_pencil_identity (a c w u : Rat)
    (h : a ≠ c) (h1 : w-u=a-c) (h2 : a*u=c*w) : w=a ∧ u=c := by
  have hh : (a-c)*(w-a)=0 := by grind
  have hw : w-a=0 := (Rat.mul_eq_zero.mp hh).resolve_left (by grind)
  grind

theorem parallel_pencil_powers (a r : Rat) (h : r=a*(a-1)) :
    a^2-r=a ∧ (1-a)^2-r=1-a := by grind

theorem circumdiameter_identity (a b c : Rat)
    (h : 4*a*b*(1-c)=(a+b-c)^2) :
    (a-b)^2+c*(4*a*b-2*(a+b)+c)=0 := by grind

theorem mixed_leading_coefficient (a b d : Rat) (hd : 0<d)
    (h : a+b=d) : 0 < 4*(a-b)^2+4*d*(a+b)+d^2 := by
  have hd2 : 0 < d*d := Rat.mul_pos hd hd
  have hsq : 0 ≤ (a-b)*(a-b) := by
    rcases (Rat.le_total (a := 0) (b := a-b)) with hp | hn
    · exact Rat.mul_nonneg hp hp
    · have hnn : 0 ≤ -(a-b) := by grind
      have hm := Rat.mul_nonneg hnn hnn
      grind
  have hsq2 : 0 ≤ (a-b)^2 := by grind
  have hd22 : 0 < d^2 := Rat.pow_pos hd
  have he : 4*(a-b)^2+4*d*(a+b)+d^2=4*(a-b)^2+5*d^2 := by grind
  rw [he]
  grind

theorem lorentz_boost_pair (x y z u v w : Rat) :
    (4*x)*(4*u)+(4*y)*(4*v)+(5*z+3)*(5*w+3)-(5+3*z)*(5+3*w)
      =16*(x*u+y*v+z*w-1) := by grind

theorem boost_scale_denominator (t : Rat) :
    5*(t+1)+3*(t-1)=2*(1+4*t) := by grind

theorem boost_scale_numerator (t : Rat) :
    5*(t-1)+3*(t+1)=2*(4*t-1) := by grind

theorem plane_section_dual (t u v : Rat) :
    (1+t)+(u-1)*(1-t)-2*v=u+(2-u)*t-2*v := by grind

theorem sphere_section_dual (p2 q2 dot r : Rat) (h1 : p2=r)
    (h2 : p2+q2-2*dot=1) : 2*dot=r+q2-1 := by grind

theorem inversion_sphere_radius (a r q dot : Rat)
    (h : r+q-2*dot=1) (ha : a^2=(r-1)^2) :
    a^2*((r-1)^2+q*r-2*(r-1)*dot)=q*(r-1)^2 := by grind

theorem sphere_family_fiber (h r : Rat) :
    h*r*(h+r)=r*(h^2+h*r) := by grind

#print axioms stereo_norm
#print axioms stereo_chord
#print axioms stereo_circle_plane
#print axioms spherical_lift_denominator
#print axioms inversion_power_sum
#print axioms parallel_pencil_identity
#print axioms parallel_pencil_powers
#print axioms circumdiameter_identity
#print axioms mixed_leading_coefficient
#print axioms lorentz_boost_pair
#print axioms boost_scale_denominator
#print axioms boost_scale_numerator
#print axioms plane_section_dual
#print axioms sphere_section_dual
#print axioms inversion_sphere_radius
#print axioms sphere_family_fiber
