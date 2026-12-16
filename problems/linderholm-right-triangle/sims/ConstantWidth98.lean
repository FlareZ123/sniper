import Std

set_option autoImplicit false

theorem weight_three : (48 : Int)*8 - 8*8 = 320 := by decide
theorem weight_five : (48 : Int)*24 - 24*24 = 576 := by decide
theorem weight_high (a : Int) (h : 48 <= a) : 48*a - a*a <= 0 := by
  have h1 : 0 <= a := by omega
  have h2 : 0 <= a-48 := by omega
  have h3 := Int.mul_nonneg h1 h2
  grind

theorem small_margin (x y : Int) :
  x*x*(47-288*y*y)-47*(x-y)*(x-y) =
  y*(94*x-(47+288*x*x)*y) := by grind

theorem large_margin (X : Int) :
  42*X*X-47*(X-1)*(X-1) = -5*X*X+94*X-47 := by grind

theorem small_numeric : (47 : Rat)+288*(7/4)^2 < 752*(3/2) := by decide_cbv
theorem small_area_positive : (288 : Rat)*(1/8)^2 < 47 := by decide_cbv
theorem large_numeric : (3 : Rat)*(3/2) > 47/64 := by decide_cbv
theorem sqrt_upper_squared : (2 : Rat) < (10/7)^2 := by decide_cbv
theorem factor_bound : (48 : Rat)*(3+2*(10/7)) < 94*3 := by decide_cbv

#print axioms weight_three
#print axioms weight_five
#print axioms weight_high
#print axioms small_margin
#print axioms large_margin
#print axioms small_numeric
#print axioms small_area_positive
#print axioms large_numeric
#print axioms sqrt_upper_squared
#print axioms factor_bound
