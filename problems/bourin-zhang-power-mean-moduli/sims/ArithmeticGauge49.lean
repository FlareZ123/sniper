import Std

namespace ArithmeticGauge49

-- All quantities are rational proxies for the cleared real scalar algebra.
-- No analytic differentiability or spectral calculus is asserted here.

theorem reducedDet (l z beta d v : Rat) :
  (1-l)*(z-2*beta-d*(1-z)*v-l*(1-z)*(1-v))-l^2*(1-z)*(1-v)
    = (1-l)*(z-2*beta-d*(1-z)*v)-l*(1-z)*(1-v) := by grind

-- The x^2=0 determinant is affine in z.
theorem zeroDirection (l z beta : Rat) :
  (1-l)*(z-2*beta)-l*(1-z)=z-2*beta-l*(1-2*beta) := by grind

-- E1 implies beta <= t^2/2; hence E2 is redundant. Here u=t^2,
-- and a=u*b_t^2=beta^2 is the denominator-cleared square.
theorem E2Lower (u beta : Rat) (hu : 0 < u) (hu1 : u < 1)
    (hb : 0 <= beta) (h2b : 2*beta <= u) :
    0 < u*(1-2*beta)-beta^2*(1-u) := by
  have h1 : 0 < 1-u := by grind
  have h2 : 0 <= u-2*beta := by grind
  have h3 : 0 <= u+2*beta := by grind
  have h4 := Rat.mul_nonneg h2 h3
  have h5 : 0 <= u^2-4*beta^2 := by grind
  have h6 := Rat.mul_nonneg h5 (Rat.le_of_lt h1)
  have h7 := Rat.mul_nonneg (Rat.le_of_lt hu) h2
  have h8 : 0 < 4-u := by grind
  have h9 := Rat.mul_pos hu h1
  have h10 := Rat.mul_pos h9 h8
  grind

-- Quadratic profile f(t)=sqrt(1+lambda*t^2), u=t^2.
-- N1 is (1+lambda*u)*E1/u; N3 is (1+lambda*u)^2*E3/u.
theorem weightedE1 (l u : Rat) :
  (1-l+l*u)*(1+l*u)-2*l = 1-3*l+l*u*(2-l)+l^2*u^2 := by grind

theorem weightedE3 (l u : Rat) :
  (1+l*u)^2-2*l*(1+l*u)-l*(1-l*u)*(1-u)
    = 1-3*l+l*u*(3-l) := by grind

theorem weightedE1Positive (l u : Rat) (hl : 0 < l) (h3l : 3*l <= 1)
    (hu : 0 < u) : 0 < (1-l+l*u)*(1+l*u)-2*l := by
  rw [weightedE1]
  have h0 : 0 <= 1-3*l := by grind
  have h1 : 0 < 2-l := by grind
  have h2 := Rat.mul_pos (Rat.mul_pos hl hu) h1
  have h3 := Rat.mul_nonneg (Rat.le_of_lt (Rat.mul_pos hl hl)) (Rat.le_of_lt (Rat.mul_pos hu hu))
  grind

theorem weightedE3Positive (l u : Rat) (hl : 0 < l) (h3l : 3*l <= 1)
    (hu : 0 < u) : 0 < (1+l*u)^2-2*l*(1+l*u)-l*(1-l*u)*(1-u) := by
  rw [weightedE3]
  have h0 : 0 <= 1-3*l := by grind
  have h1 : 0 < 3-l := by grind
  have h2 := Rat.mul_pos (Rat.mul_pos hl hu) h1
  grind

-- Exact square completion: multiplying by a positive coefficient avoids division.
theorem completeScaled (a b x : Rat) :
  a*(a*x^2+2*b*x) = (a*x+b)^2-b^2 := by grind

#print axioms reducedDet
#print axioms zeroDirection
#print axioms E2Lower
#print axioms weightedE1
#print axioms weightedE3
#print axioms weightedE1Positive
#print axioms weightedE3Positive
#print axioms completeScaled
end ArithmeticGauge49
