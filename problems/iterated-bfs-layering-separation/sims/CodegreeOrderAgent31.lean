import Std

theorem fourthMajorant (x y : Nat) :
    x^3 * (x + 4*y) ≤ (x+y)^4 := by
  have h : (x+y)^4 = x^3*(x+4*y) + 6*x^2*y^2 + 4*x*y^3 + y^4 := by
    grind
  omega
