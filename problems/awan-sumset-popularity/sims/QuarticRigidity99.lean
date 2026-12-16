import Std

/-- The binomial coefficient for five points, with the half-integral center cleared. -/
theorem centered_quartic (N x : Int) :
    (N-2*x-3)*(N-2*x-1)*(N-2*x+1)*(N-2*x+3) =
    N^4 - 10*N^2 + 9 + (-8*N^3+40*N)*x + (24*N^2-40)*x^2 - 32*N*x^3 + 16*x^4 := by
  grind

/-- The two large moduli in the cubic and quadratic degeneracies share only bounded factors. -/
theorem cubic_modulus_difference (N : Int) : (3*N^2-5)-3*(N^2-5)=10 := by grind

theorem cubic_modulus_with_center (N : Int) : 3*N*N-(3*N^2-5)=5 := by grind

/-- Cleared discriminant identity in the quadruple-leading-factor case. -/
theorem quadruple_discriminant (N r u t s : Int)
    (he : 2*r*u^2 - N*t*u + (3*N^2-5)*s = 0) :
    (4*r*u-N*t)^2 = N^2*(t^2-24*r*s)+40*r*s := by
  calc
    (4*r*u-N*t)^2 = N^2*(t^2-24*r*s)+40*r*s + 8*r*(2*r*u^2-N*t*u+(3*N^2-5)*s) := by grind
    _ = _ := by rw [he]; grind

/-- Exact abstract moment system with a genuinely dense parabolic factor on square centers. -/
theorem abstract_parabola (N x y : Int) :
    (8*x^2*y^2-8*x^4) + 8*N*y^3 + (24*N^2-40)*x^2 + 8*N*(N^2-5)*y - 16*N^4 + 40*N^2 =
    2*(x^2+N*y-N^2)*(4*y^2-4*x^2+4*N*y+8*N^2-20) := by grind

theorem square_center_family (r j : Int) :
    (r*j)^2+r^2*(r^2-j^2)-(r^2)^2=0 := by grind

#print axioms centered_quartic
#print axioms cubic_modulus_difference
#print axioms cubic_modulus_with_center
#print axioms quadruple_discriminant
#print axioms abstract_parabola
#print axioms square_center_family
