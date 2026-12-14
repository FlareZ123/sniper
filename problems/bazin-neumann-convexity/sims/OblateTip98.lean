import Std
set_option autoImplicit false

theorem shifted_root_gap (p q A : Int) :
    A*(p+q+4)-(p+2) = (A-1)*(p+q+4)+q+2 := by grind

theorem first_two_births (p q : Int) :
    q*((p+q)*(q+2)) = (p+q)*(q*(q+2)) := by grind

theorem third_factorial_increment (j : Int) :
    (j+1)*j*(j-1)-j*(j-1)*(j-2) = 3*j*(j-1) := by grind

theorem third_factorial_drift (j q : Int) :
    (q+4*j)*3*j*(j-1) =
      12*j*(j-1)*(j-2)+3*(q+8)*j*(j-1) := by grind

theorem up_numerator (n k q : Int) :
    (2*k+q)*(4*k+n-2)*(4*k+n)-n*(2*k+n-2)*(2*k+q) =
      (2*k+q)*(2*k*(8*k+3*n-4)) := by grind

theorem scale_factor (q r n : Int) :
    q*(q+2)*r^6-4*n^2 = (q*q+2*q)*(r*r*r)^2-(2*n)^2 := by grind

#print axioms shifted_root_gap
#print axioms first_two_births
#print axioms third_factorial_increment
#print axioms third_factorial_drift
#print axioms up_numerator
#print axioms scale_factor
