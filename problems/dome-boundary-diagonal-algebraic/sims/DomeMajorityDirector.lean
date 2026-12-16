import Std

 theorem balance_identity (x y : Int) :
  x * (3*y*(4-y) + (x-1)^2) - (4-x)*(4*x*y-(x+y-1)^2) =
    2*(x-1)*(x*(y+2)-2*(y-1)^2) := by grind

 theorem comparison_identity (y : Int) :
  3*y*(4-y) - (y*(5-2*y))^2 = 4*y*(3-y)*(y-1)^2 := by grind

 theorem small_s_identity (s : Int) :
  3*(4-s^2)-(2+s)^2=4*(1-s)*(s+2) := by grind

 theorem bridge_budget (n ell p : Nat) (hp : p = n + ell) (hl : 2*ell <= 3*n) :
  p + (p+1)/2 <= (15*n+3)/4 := by omega

 theorem deterministic_budget (n ell p : Nat) (hp : p = n + ell) (hl : ell <= 2*n) :
  p + (p+1)/2 <= (9*n+1)/2 := by omega

 theorem exception_budget (n : Nat) (hn : 3 <= n) : 2*3 <= 3*n := by omega

#print axioms balance_identity
#print axioms comparison_identity
#print axioms small_s_identity
#print axioms bridge_budget
#print axioms deterministic_budget
#print axioms exception_budget

 theorem width_bound_identity (x y : Int) :
  4*x*(4-x) - (4-x)*(4*x*y-(x+y-1)^2) =
    (4-x)*(x-y+1)^2 := by grind

 theorem cauchy_identity (a b c d : Int) :
  (a*a+b*b)*(c*c+d*d)-(a*c+b*d)^2 = (a*d-b*c)^2 := by grind

 theorem small_negative_identity (s : Int) :
  4-s^2*(7-3*s^2) = (1-s^2)*(4-3*s^2) := by grind

 theorem large_y_identity (y : Int) : 3*y*(4-y)-9 = 3*(y-1)*(3-y) := by grind

 theorem small_positive_compare : (4 : Int)*16+3*25 < 12*16-3 := by decide

#print axioms width_bound_identity
#print axioms cauchy_identity
#print axioms small_negative_identity
#print axioms large_y_identity
#print axioms small_positive_compare
