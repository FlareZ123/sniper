import Std

namespace MatchedResonance52

-- Paired logarithmic-derivative numerator, before taking norms.
theorem pair_num (a b z : Rat) :
    a*z*(1-b*z) - b*z*(1-a*z) = z*(a-b) := by grind

-- Bound a mixed reciprocal denominator by the two squared ones:
-- after multiplication by 2*a^2*b^2, this is (a-b)^2 >= 0.
theorem mixed_denominator (a b : Rat) : 2*a*b <= a*a+b*b := by
  have h : 0 <= (a-b)*(a-b) := by
    rcases (Rat.le_total : (0 : Rat) <= a-b \/ a-b <= 0) with h | h
    . exact Rat.mul_nonneg h h
    . have h2 : 0 <= b-a := by grind
      have h3 := Rat.mul_nonneg h2 h2
      grind
  grind

-- Exact repeated-face example: the first two signed root jets agree,
-- but the next jets differ. Its coefficient-level gap is fourth order.
theorem repeated_face_identity (A x z : Rat) :
    (A+x*x*z)*(A-x*x*z) = A*A-x*x*x*x*z*z := by grind

theorem second_jet_polynomial (s : Rat) :
    (s*s+1/4) - s*s = 1/4 := by grind

-- Scaled radial-log-derivative nonvanishing for the example,
-- with common positive denominator s*(s^2+1/4).
theorem nonzero_cluster (s : Rat) :
    2*(s*s+1/4)-2*s*s = 1/2 := by grind

-- Exponents for medium norm bound when 1<r<2.
theorem medium_power (r e d : Rat)
    (hr : 1 < r) (_hr' : r < 2)
    (he : 0 < e) (he' : e < (r-1)/8)
    (_hd : 0 < d) (hd' : d < (r-1)/64) :
    -r + 2*d + (1+e)*(2-r) < 0 := by
  have h1 : 0 <= e*(r-1) := Rat.mul_nonneg (by grind) (by grind)
  grind

-- Small-prime exponent and medium exponent for r>=2.
theorem other_powers (r d : Rat) (hr : 1 < r) (hd : d < 1/32) :
    -r + 1/8 + 1/4 < 0 ∧ -r + 2*d < 0 := by grind

-- Compact strip extraction: low-degree elimination leaves k>=d+1.
-- The inequality ensures remaining q-power exceeds one.
theorem strip_exponent (d C e : Rat) (_hd : 0 < d) (_hC : 0 < C)
    (_he : 0 < e) (h : e*C*(d+1)*d < 1) :
    d < (d+1) - e*C*(d+1)*d := by grind

end MatchedResonance52

#print axioms MatchedResonance52.pair_num
#print axioms MatchedResonance52.mixed_denominator
#print axioms MatchedResonance52.repeated_face_identity
#print axioms MatchedResonance52.second_jet_polynomial
#print axioms MatchedResonance52.nonzero_cluster
#print axioms MatchedResonance52.medium_power
#print axioms MatchedResonance52.other_powers
#print axioms MatchedResonance52.strip_exponent
