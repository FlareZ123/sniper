import Std

namespace TraceFiberRigidity30

-- A prime-field-valued polynomial with exponents <= 2p-2 over F_(p^2)
-- has only the four exponent patterns 0,1,p,p+1 after digit transposition.
theorem digit_transpose (p a b : Int) (hp : p >= 3)
    (ha : a >= 0) (hb : b >= 0)
    (h1 : a+p*b <= 2*p-2) (h2 : b+p*a <= 2*p-2) :
    a <= 1 ∧ b <= 1 := by
  have hpa : 0 <= p := by omega
  constructor
  · by_cases h : a <= 1
    · exact h
    · have hmul := Int.mul_le_mul_of_nonneg_left (show 2 <= a by omega) hpa
      grind
  · by_cases h : b <= 1
    · exact h
    · have hmul := Int.mul_le_mul_of_nonneg_left (show 2 <= b by omega) hpa
      grind

-- The norm profile's least possible digit sum is p(p-1)^2/2.
-- At p>=5 it exceeds p^2, so a nonzero norm profile is impossible.
theorem norm_digit_bound (p A N : Int) (hp : p >= 5)
    (hA : A <= p-1)
    (hN : 2*N = (p+1)*p*(p-1)-2*p*A) : N >= p*p := by
  have h1 := Int.mul_nonneg (show 0 <= p by omega) (show 0 <= p-1-A by omega)
  have h2 := Int.mul_nonneg (show 0 <= p-5 by omega) (show 0 <= p-1 by omega)
  have h3 : 2*p <= (p-1)*(p-1) := by grind
  have h4 := Int.mul_le_mul_of_nonneg_left h3 (show 0 <= p by omega)
  grind

-- For h>=3 the elementary polynomial root bound already forces n_t mod p=0.
theorem high_degree_support (p m N : Int) (hp : p>=3)
    (hm : m>=p*p) (hN : N<=p*p-1)
    (hs : N >= (p-2)*m+2) : False := by
  have hp2 := Int.mul_nonneg (show 0<=p by omega) (show 0<=p by omega)
  have h1 := Int.mul_nonneg (show 0<=p-3 by omega) (show 0<=m by omega)
  have h2 : (p-2)*m = (p-3)*m+m := by grind
  omega

-- Once every slice is a prime triangle, a third slice exceeds the budget.
theorem at_most_two (p k N : Int) (hp : p>=3) (hk : k>=0)
    (hN : N<=p*p-1) (heq : 2*N=k*p*(p-1)) : k<=2 := by
  by_cases h : k<=2
  · exact h
  · have h1 := Int.mul_nonneg (show 0<=p by omega) (show 0<=p-1 by omega)
    have h2 := Int.mul_le_mul_of_nonneg_right (show 3<=k by omega) h1
    have h3 := Int.mul_pos (show 0<p-1 by omega) (show 0<p-2 by omega)
    have h4 : 3*p*(p-1)>2*(p*p-1) := by grind
    have h5 : 3*p*(p-1)=3*(p*(p-1)) := by grind
    have h6 : k*p*(p-1)=k*(p*(p-1)) := by grind
    omega

-- The line-profile variance is three times the variance of a nonconstant
-- affine profile; no fourth special direction can occur in the prime plane.
theorem three_directions (p s : Int) (hp : p>=3)
    (h : s*(p*p-1)=3*(p*p-1)) : s=3 := by
  have hpp := Int.mul_le_mul_of_nonneg_left (show 3<=p by omega) (show 0<=p by omega)
  have hpos : 0 < p*p-1 := by omega
  by_cases h1 : s<3
  · have hh := Int.mul_lt_mul_of_pos_right h1 hpos
    omega
  · by_cases h2 : 3<s
    · have hh := Int.mul_lt_mul_of_pos_right h2 hpos
      omega
    · omega

-- In the prime-plane incidence formula the third special digit is the
-- representative of -1-a-b. Its carry exactly determines membership.
theorem carry_digit (p a b c e : Int) (_hp : p>=3)
    (_ha : 0<=a ∧ a<p) (_hb : 0<=b ∧ b<p) (hc : 0<=c ∧ c<p)
    (he : e=0 ∨ e=1) (hs : a+b+c=p-1+p*e) :
    e=1 ↔ a+b>=p := by
  rcases he with h|h <;> subst e <;> simp at hs ⊢ <;> omega

end TraceFiberRigidity30

#print axioms TraceFiberRigidity30.digit_transpose
#print axioms TraceFiberRigidity30.norm_digit_bound
#print axioms TraceFiberRigidity30.high_degree_support
#print axioms TraceFiberRigidity30.at_most_two
#print axioms TraceFiberRigidity30.three_directions
#print axioms TraceFiberRigidity30.carry_digit
