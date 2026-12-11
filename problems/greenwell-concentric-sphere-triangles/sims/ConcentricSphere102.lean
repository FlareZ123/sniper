import Std

namespace ConcentricSphere102

-- Algebra behind the two-independent-coordinate representation.
theorem cap_discriminant (a b c t : Rat) :
    a*a*(b*b+c*c+2*b*c*t)-(a*a+b*c*t)^2 =
      a*a*(b*b+c*c-a*a)-(b*c)^2*t*t := by grind

-- After replacing the cosine t by the length s of the opposite sum.
theorem cap_cutoffs (a b c s : Rat) :
    s*s+2*a*a-b*b-c*c-2*a*s = (s-a)^2-(b*b+c*c-a*a) ∧
    s*s+2*a*a-b*b-c*c+2*a*s = (s+a)^2-(b*b+c*c-a*a) := by
  constructor <;> grind

-- Numerator of the stationary equation in u=-t.
theorem stationary_quartic (B K q u : Rat) :
    q*(1-u*u)*(K-q*q*u*u) - u*(B-2*q*u)*(K+q*q-2*q*q*u*u) =
    q*K-B*(K+q*q)*u+q*(K+q*q)*u*u+2*B*q*q*u*u*u-3*q*q*q*u*u*u*u := by
  grind

-- Equal-radius simplification after cancellation of a factor (1+t).
theorem equal_radius_factor (t : Rat) :
    (1-t*t)*(1-t*t) = (1-t)^2*(1+t)^2 := by grind

theorem equal_radius_stationary :
    (1-(-1/3 : Rat))^2*(1+(-1/3 : Rat))/2 = 16/27 ∧
    2/(1-(-1/3 : Rat))^2+1/(1+(-1/3 : Rat))^2 = 27/8 ∧
    ((1+(-1/3 : Rat))/2) = 1/3 := by grind

-- Integrating the three-dimensional uniform cosine case at equal radii.
theorem sphere3_equal : ((2 : Rat)^2/8-2^3/24) = 1/6 ∧
    3*((2 : Rat)^2/8-2^3/24) = 1/2 := by grind

#print axioms cap_discriminant
#print axioms cap_cutoffs
#print axioms stationary_quartic
#print axioms equal_radius_factor
#print axioms equal_radius_stationary
#print axioms sphere3_equal

end ConcentricSphere102
