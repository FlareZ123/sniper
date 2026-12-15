import Std

theorem square_completion (a p k : Rat) (ha : a != 0) :
  a*p*p + k*p = a*(p+k/(2*a))*(p+k/(2*a))-k*k/(4*a) := by
  grind

theorem profile_integral (t : Rat) :
  1+(1-1/t)=2-1/t := by grind

#print axioms square_completion
#print axioms profile_integral
