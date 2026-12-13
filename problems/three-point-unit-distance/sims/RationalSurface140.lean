import Std

/-! Rational scalar checks for the second-order meridian reduction.
The real algebraic geometry, differential geometry and incidence arguments
remain in the prose proof. -/

theorem meridian_discriminant (a b x y c : Rat)
    (hl : a*x+b*y=c) (hn : x^2+y^2=1) :
    (b*x-a*y)^2 = a^2+b^2-c^2 := by
  have h : (a*x+b*y)^2+(b*x-a*y)^2 = (a^2+b^2)*(x^2+y^2) := by grind
  rw [hl,hn] at h
  grind

theorem meridian_square (k t z : Rat) (h : t^2+z^2=1) :
    (1-k*z)^2+(k^2-1)*t^2=(z-k)^2 := by grind

theorem square_factor (r a k t : Rat) (h : r^2=a^2+k*t^2) :
    (r-a)*(r+a)=k*t^2 := by grind

theorem nonconformal_expand (b a d e g s delta : Rat)
    (h1 : d^2=1) (h2 : e^2=1) :
    g*((d*g+b*s)^2-g^2)-delta*s*((e*s+a*g)^2-s^2) =
      g*s*((2*d*b-delta*a^2)*g+(b^2-2*e*delta*a)*s) := by grind

theorem alternative_linear (k z : Rat) :
    (1-k^2)*(1-k*z)+k*(2*k-(1+k^2)*z)=1-2*k*z+k^2 := by grind

theorem alternative_norm (k t z : Rat) (h : t^2+z^2=1) :
    (1-k^2)^2*t^2+(2*k-(1+k^2)*z)^2=(1-2*k*z+k^2)^2 := by grind

theorem alternative_factor (k z l y : Rat)
    (hl : l*(1-k*z)+k*y=1) (hn : l^2*(1-z^2)+y^2=1) :
    (l-1)*((1-2*k*z+k^2)*l-(1-k^2))=0 := by
  have he : (k*y)^2=(1-l*(1-k*z))^2 := by grind
  have hq : k^2*(l^2*(1-z^2)+y^2)=k^2 := by rw [hn]; grind
  grind

theorem pole_ratio_injective (s k j : Rat) (hs : s^2=1)
    (h : (1+s*k)*(1-s*j)=(1+s*j)*(1-s*k)) : k=j := by
  have hz : 2*s*(k-j)=0 := by grind
  have hs0 : s ≠ 0 := by intro hh; subst s; grind
  have hz' := Rat.mul_eq_zero.mp hz
  have h2s : (2:Rat)*s ≠ 0 := by
    intro hh
    rcases Rat.mul_eq_zero.mp hh with h2 | hs'
    · grind
    · exact hs0 hs'
  have he := hz'.resolve_left h2s
  grind

theorem conformal_umbilic (l k b : Rat) (hdet : b^2=k^2)
    (hquad : b^2-k^2=l^2-1) : l^2=1 := by grind

theorem same_distance_plane (r q2 dot : Rat)
    (h : r + q2 - 2*dot = 1) : 2*dot=r+q2-1 := by grind

theorem other_sphere_center (r q2 c : Rat) (h : 2*q2*c=r+q2-1) :
    q2*(2*c-1)=r-1 := by grind

#print axioms meridian_discriminant
#print axioms meridian_square
#print axioms square_factor
#print axioms nonconformal_expand
#print axioms alternative_linear
#print axioms alternative_norm
#print axioms alternative_factor
#print axioms pole_ratio_injective
#print axioms conformal_umbilic
#print axioms same_distance_plane
#print axioms other_sphere_center
