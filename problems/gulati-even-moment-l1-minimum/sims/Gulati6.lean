import Std

-- Rational field identities and bounds used in the two-moment formula.
theorem lower_ratio_identity (k a b : Rat) :
    (k*a+b)^2 - k*(k*a^2+b^2) = 2*k*a*b - (k-1)*b^2 := by
  grind

theorem upper_ratio_identity (k a b : Rat) :
    (k+1)*(k*a^2+b^2) - (k*a+b)^2 = k*(a-b)^2 := by
  grind

theorem discriminant_identity (k a b : Rat) :
    (k+1)*a-(k*a+b) = a-b := by
  grind

theorem reconstruct_first (k S z a b : Rat)
    (h : (k+1)*a=S+z) (hb : b=S-k*a) : k*a+b=S := by
  grind

theorem reconstruct_second_scaled (k S T z a b : Rat)
    (h : (k+1)*a=S+z) (hb : b=S-k*a)
    (hz : k*z^2=(k+1)*T-S^2) :
    (k+1)*(k*a^2+b^2-T)=0 := by
  grind

#print axioms lower_ratio_identity
#print axioms upper_ratio_identity
#print axioms discriminant_identity
#print axioms reconstruct_first
#print axioms reconstruct_second_scaled

theorem lower_ratio_bound (k a b : Rat) (hk : k>=1) (ha : a>=b) (hb : b>=0) :
    k*(k*a^2+b^2) <= (k*a+b)^2 := by
  have h1 : 0 <= k*b := Rat.mul_nonneg (by grind) hb
  have h2 : 0 <= k*b*(2*a-b) := Rat.mul_nonneg h1 (by grind)
  have h3 : 0 <= b*b := Rat.mul_nonneg hb hb
  grind

theorem upper_ratio_bound (k a b : Rat) (hk : k>=0) :
    (k*a+b)^2 <= (k+1)*(k*a^2+b^2) := by
  have h1 : 0 <= (a-b)*(a-b) := by
    by_cases h : 0 <= a-b
    · exact Rat.mul_nonneg h h
    · have hneg : 0 <= b-a := by grind
      have hsq := Rat.mul_nonneg hneg hneg
      grind
  have h2 : 0 <= k*((a-b)*(a-b)) := Rat.mul_nonneg hk h1
  grind

#print axioms lower_ratio_bound
#print axioms upper_ratio_bound
