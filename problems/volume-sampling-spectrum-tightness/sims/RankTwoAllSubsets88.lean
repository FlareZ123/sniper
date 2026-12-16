import Lean

-- Scalar algebra for the all-subset reduction (analytic incidence and matrix bridges).
theorem scaled_positive_square (m t x : Rat) :
    m*((m-1)*(t*t-2*t*x)+m*x*x) =
      (m*x-(m-1)*t)^2+(m-1)*t*t := by grind

theorem positive_general_cross (n m p s t d q D : Rat)
    (hd : n*(n-1)*d=2*p*s) (hq : n*q=p+s) :
    n*(p*(t*t-D)-(n-1)*t*(t*q+(m-1)*d)) =
      (p-(n-1)*s)*t*t-2*(m-1)*p*s*t-n*p*D := by grind

theorem negative_general_cross (n m p s t d q D : Rat)
    (hd : n*(n-1)*d=2*p*s) (hq : n*q=p+s) :
    n*(p*(t*t-D)-(n-1)*t*(t*q-(m-1)*d)) =
      (p-(n-1)*s)*t*t+2*(m-1)*p*s*t-n*p*D := by grind

theorem negative_threshold_factor (n m : Rat) :
    (n-1)*(n-1-2*(m-1))+m*(m-1) =
      (n-1)+(n-m)*(n-m-1) := by grind

theorem lower_endpoint_factor (n m : Rat) :
    (n-1)*(n-2*m)+m*(m-1) = (n-m)*(n-m-1) := by grind

theorem lower_endpoint_difference (n m R : Rat) :
    (n-1)*R^2-(2*m-1)*R-((n-1)-(2*m-1)) =
      (R-1)*((n-1)*(R+1)-(2*m-1)) := by grind

theorem block_subset_pair_sum (m X w w1 b : Rat)
    (h : b=2*X*w) :
    (m-1)*X*(w-w1) = -(m-1)*X*((m-1)*w+w1)+m*(m-1)*b/2 := by grind

#print axioms scaled_positive_square
#print axioms positive_general_cross
#print axioms negative_general_cross
#print axioms negative_threshold_factor
#print axioms lower_endpoint_factor
#print axioms lower_endpoint_difference
#print axioms block_subset_pair_sum
