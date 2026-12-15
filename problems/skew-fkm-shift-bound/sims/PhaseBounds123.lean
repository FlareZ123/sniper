import Std

namespace Agent123

-- Polynomial identity in the k=2 Schur complement.
theorem schurNumerator (t : Int) :
    (t+8)^2 * (t+1)^2 - (t^2-t+16)*(t^2+3*t+4) = 4*t*(2*t+5)^2 := by
  grind

-- Worst angular-potential estimate after clearing 6*k^4.
theorem angularPolynomial (x : Int) :
    8*(x+2)^5 - 18*(x+2)^3 - 30*(x+2)^2 + 9*(x+2)-9 =
      8*x^5+80*x^4+302*x^3+502*x^2+313*x+1 := by
  grind

theorem angularRational (x : Rat) (hx : 0 ≤ x) :
    0 < 8*(x+2)^5 - 18*(x+2)^3 - 30*(x+2)^2 + 9*(x+2)-9 := by
  have h : 8*(x+2)^5 - 18*(x+2)^3 - 30*(x+2)^2 + 9*(x+2)-9 =
      8*x^5+80*x^4+302*x^3+502*x^2+313*x+1 := by grind
  rw [h]
  have h2 : 0 ≤ x^2 := Rat.pow_nonneg hx
  have h3 : 0 ≤ x^3 := Rat.pow_nonneg hx
  have h4 : 0 ≤ x^4 := Rat.pow_nonneg hx
  have h5 : 0 ≤ x^5 := Rat.pow_nonneg hx
  grind

theorem pairedRatioIdentity (r a b h : Rat) :
    (r+a)*(r+h*b) - (r+b)*(r+h*a) = r*(a-b)*(1-h) := by
  grind

theorem pairedRatioNegative (r a b h : Rat) (hr : 0 < r) (hab : b < a) (hh : 1 < h) :
    (r+a)*(r+h*b) < (r+b)*(r+h*a) := by
  have hpos : 0 < a-b := by grind
  have hprod : 0 < r*(a-b) := Rat.mul_pos hr hpos
  have hn : 0 < h-1 := by grind
  have hneg : 0 < (r*(a-b))*(h-1) := Rat.mul_pos hprod hn
  have hident := pairedRatioIdentity r a b h
  have hident2 : r*(a-b)*(1-h) = -(r*(a-b)*(h-1)) := by grind
  grind

end Agent123

#print axioms Agent123.schurNumerator
#print axioms Agent123.angularPolynomial
#print axioms Agent123.angularRational
#print axioms Agent123.pairedRatioIdentity
#print axioms Agent123.pairedRatioNegative
