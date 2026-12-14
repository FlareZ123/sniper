import Std
set_option warningAsError true

theorem cubic_division (t i k l j : Int) :
    (t+i)*(t+k)*(t+l) =
    (t+j)*(t*t+(i+k+l-j)*t+(i*k+i*l+k*l-j*(i+k+l)+j*j))
      +(i-j)*(k-j)*(l-j) := by grind

theorem count_polynomial (j : Int) :
    5*j^3-4*(j-1)*(j+1)^2 = j*(j-2)^2+4 := by grind

theorem count_bound (j : Int) (hj : 2 <= j) :
    4*(j-1)*(j+1)^2 <= 5*j^3 := by
  have h : 0 <= j*(j-2)^2 := by
    have hj0 : 0 <= j := by omega
    have h2 : 0 <= j-2 := by omega
    have hs : 0 <= (j-2)^2 := by
      have hsq := Int.mul_nonneg h2 h2
      grind
    exact Int.mul_nonneg hj0 hs
  have hh := count_polynomial j
  omega

theorem slack_numerator (r s : Int) :
    (s+1)*(s+2) + r*(s+2) - (r+s+1)*s = 2*(r+s+1) := by grind

theorem linear_correction_bound (s : Int) (hs : 1 <= s) :
    10*(s-1) <= (s+1)*(s+2) := by
  have h : 0 <= (s-3)*(s-4) := by
    by_cases h3 : s <= 3
    · exact Int.mul_nonneg_of_nonpos_of_nonpos (by omega) (by omega)
    · exact Int.mul_nonneg (by omega) (by omega)
  grind

theorem negative_digit_x (j x : Int) :
    0*0+0*(j-x)+0*(j-x)-j*(0+0+(j-x))+j*j = j*x := by grind

theorem negative_digit_y (j y : Int) :
    0*(j-y)+0*(j-1)+(j-y)*(j-1)-j*(0+(j-y)+(j-1))+j*j = y := by grind

theorem negative_digit_z (j z : Int) :
    (j-z)*(j-1)+(j-z)*(j-1)+(j-1)*(j-1)-j*((j-z)+(j-1)+(j-1))+j*j =
      (j-1)^2-(j-2)*z := by grind

#print axioms cubic_division
#print axioms count_polynomial
#print axioms count_bound
#print axioms slack_numerator
#print axioms linear_correction_bound
#print axioms negative_digit_x
#print axioms negative_digit_y
#print axioms negative_digit_z
