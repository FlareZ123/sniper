import Std
namespace GeneralRays87

-- x = tan(s/2). C,D are endpoint values of the phase derivative,
-- E=C+D*x^2, F=|1+a exp(is)|^2*(1+x^2), and G a second quadratic.
theorem factor_denom (m a x : Rat) :
  let t := (m-1)*a
  let C := (1+a)*(1-t)
  let D := (1-a)*(1+t)
  let E := C+D*x*x
  let F := (1+a)^2+(1-a)^2*x*x
  let G := (1-t)^2+(1+t)^2*x*x
  E^2+4*m^2*a^2*x^2 = F*G := by grind

-- After differentiating H=h-g(2 atan(y0)), its sign is the sign
-- of E times this quartic. Denominator is strictly positive in
-- the relevant open phase interval. This identity is exact.
set_option maxHeartbeats 4000000 in
theorem derivative_numerator (m a x : Rat) :
  let t := (m-1)*a
  let C := (1+a)*(1-t)
  let D := (1-a)*(1+t)
  let E := C+D*x*x
  let F := (1+a)^2+(1-a)^2*x*x
  let G := (1-t)^2+(1+t)^2*x*x
  let L := E^2+4*(m+2)^2*a^2*x*x
  let Q := (1-t)^2*((1-t)^2-4*(m+1)*a) +
    2*(1-t*t)^2*x*x + (1+t)^2*((1+t)^2+4*(m+1)*a)*x^4
  G*L-4*(m+1)*a*(C-D*x*x)*E*(1+x*x) = F*Q := by grind

-- The coefficient of x^4 is always positive for a>=0,m>=2.
theorem quartic_leading (m a : Rat) (hm : 2 ≤ m) (ha : 0 ≤ a) :
  0 < (1+(m-1)*a)^2*((1+(m-1)*a)^2+4*(m+1)*a) := by
  have h : 0 ≤ (m-1)*a := by exact Rat.mul_nonneg (by grind) ha
  have h1 : 0 < (1+(m-1)*a)^2 := by
    have hh : 0 < 1+(m-1)*a := by grind
    have := Rat.mul_pos hh hh
    grind
  have h2 : 0 ≤ (m+1)*a := by exact Rat.mul_nonneg (by grind) ha
  exact Rat.mul_pos h1 (by grind)

-- Envelope derivative at the unique phase minimum factors as
-- cos(s) - (m-1)*a, after clearing positive denominators.
theorem envelope_derivative (m a c : Rat) :
    (c+a)*(1-(m-2)*a*c-(m-1)*a*a)-m*a*(1-c*c) =
      (1+2*a*c+a*a)*(c-(m-1)*a) := by grind

-- At the stationary global maximum cos(s)=(m-1)*a, the exact
-- value is b^2=1+3*(2*m+1)*a^2.
theorem optimum_value (m a : Rat) :
    (1+2*a*((m-1)*a)+a*a)*
      (1-((m-1)*a)^2+(m+2)^2*a*a) =
    (1+3*(2*m+1)*a*a)*(1-((m-1)*a)^2+m*m*a*a) := by grind

-- Positive phase derivative denominator, and threshold polynomial.
theorem phase_derivative (m a c : Rat) :
    1+2*a*c+a*a-m*a*(c+a) =
    1-(m-2)*a*c-(m-1)*a*a := by grind

-- g'(u)=(n-1)(n-2)(1+cos u)/((n-1)^2+1-2(n-1)cos u).
theorem radial_phase_derivative (n c : Rat) :
    (n-1)^2+1-2*(n-1)*c+n*((n-1)*c-1) =
    (n-1)*(n-2)*(1+c) := by grind

#print axioms factor_denom
#print axioms derivative_numerator
#print axioms quartic_leading
#print axioms envelope_derivative
#print axioms optimum_value
#print axioms phase_derivative
#print axioms radial_phase_derivative
end GeneralRays87
