import Std
set_option autoImplicit false

-- Two possible attachments change at most four existing types in their union.
-- This is the exact Cauchy constant used in the covariance domination proof.
theorem four_difference_squares (a b c d : Rat) :
    4*(a*a+b*b+c*c+d*d)-(a+b+c+d)*(a+b+c+d) =
    (a-b)*(a-b)+(a-c)*(a-c)+(a-d)*(a-d)+
    (b-c)*(b-c)+(b-d)*(b-d)+(c-d)*(c-d) := by grind

theorem rational_square_nonneg (x : Rat) : 0 ≤ x*x := by
  rcases (Rat.le_total (a:=0) (b:=x)) with h | h
  · exact Rat.mul_nonneg h h
  · have hn : 0 ≤ -x := by grind
    have hh := Rat.mul_nonneg hn hn
    grind

theorem four_term_variance (a b c d : Rat) :
    (a+b+c+d)*(a+b+c+d) ≤ 4*(a*a+b*b+c*c+d*d) := by
  have ha : 0 ≤ (a-b)*(a-b) := rational_square_nonneg (a-b)
  have hb : 0 ≤ (a-c)*(a-c) := rational_square_nonneg (a-c)
  have hc : 0 ≤ (a-d)*(a-d) := rational_square_nonneg (a-d)
  have hd : 0 ≤ (b-c)*(b-c) := rational_square_nonneg (b-c)
  have he : 0 ≤ (b-d)*(b-d) := rational_square_nonneg (b-d)
  have hf : 0 ≤ (c-d)*(c-d) := rational_square_nonneg (c-d)
  have h := four_difference_squares a b c d
  grind

-- Generator cancellation for z = l - b/lambda, lambda = a+1.
-- The denominator-cleared centered deviation has changes +a and -(a+1).
theorem tagged_leaf_drift (a b l z : Rat) (hz : z=(a+1)*l-b) :
    b*a-a*l*(a+1) = -a*z := by grind

theorem tagged_leaf_square_drift (a b l z : Rat)
    (hz : z=(a+1)*l-b) :
    b*((z+a)*(z+a)-z*z)+a*l*((z-(a+1))*(z-(a+1))-z*z)
      = -2*a*z*z + b*a*a + a*l*(a+1)*(a+1) := by
  have h := tagged_leaf_drift a b l z hz
  grind

#print axioms rational_square_nonneg
#print axioms four_difference_squares
#print axioms four_term_variance
#print axioms tagged_leaf_drift
#print axioms tagged_leaf_square_drift
