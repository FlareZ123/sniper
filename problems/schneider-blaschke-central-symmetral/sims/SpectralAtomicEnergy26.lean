import Std

/-! Polynomial identities for the filled-graph spectral energy at m=1.
The measure chain rule and Stieltjes integration are analytic. -/
open Std Lean.Grind

section
variable {R : Type} [CommRing R] [LE R] [LT R] [IsLinearOrder R]
  [LawfulOrderLT R] [OrderedRing R]

omit [LE R] [LT R] [IsLinearOrder R] [LawfulOrderLT R] [OrderedRing R] in
def G12 (a k r : R) : R := 4*a^3*k+(1-2*r)*a^4

omit [LE R] [LT R] [IsLinearOrder R] [LawfulOrderLT R] [OrderedRing R] in
theorem atomic_energy_polynomial (x y u z r : R) :
  G12 (x+u) (y+r*x-(z-r*u)) r + G12 (x-u) (y+r*x+(z-r*u)) r - 2*G12 x (y+r*x) r
    = 12*x*(2*y+x)*u^2 - 8*(3*x^2*u+u^3)*(z-r*u) + 2*(1-2*r)*u^4 := by
  simp [G12]
  grind

theorem monotone_weight (x u s : R) (hx : 0 <= x)
    (hu1 : -x <= u) (hu2 : u <= x) (hs1 : -1 <= s) (hs2 : s <= 1) :
    0 <= 3*x+u*s := by
  by_cases hu : 0 <= u
  · have h := OrderedRing.mul_nonneg (a := u) (b := 1+s) hu (by grind)
    grind
  · have h := OrderedRing.mul_nonneg (a := -u) (b := 1-s) (by grind) (by grind)
    grind

theorem upper_coefficient (x y : R) (hx : 0 <= x) (hx1 : x <= 1) (hy : y <= 2-x) :
    2*x*y+x^2 <= 3 := by
  have h := OrderedRing.mul_nonneg (a := 2*x) (b := 2-x-y) (by grind) (by grind)
  have h1 := OrderedRing.mul_nonneg (a := 1-x) (b := 3-x) (by grind) (by grind)
  grind

theorem lower_density (x y : R) (hx : 0 <= x) (_hx1 : x <= 1) (hy : 3-x <= 2*y) :
    x*(9-x^2) <= 4*x*y*(x+y) := by
  have h := OrderedRing.mul_nonneg (a := 2*y-3+x) (b := 2*y+3+x) (by grind) (by grind)
  have h2 := OrderedRing.mul_nonneg (a := x) (b := 4*y*(x+y)-(9-x^2)) hx (by grind)
  grind

omit [LE R] [LT R] [IsLinearOrder R] [LawfulOrderLT R] [OrderedRing R] in
theorem deficit_constant (d a : R) (h : 17*d=12*a^2) :
    17*d = 12*a*a := by grind

end
#print axioms atomic_energy_polynomial
#print axioms monotone_weight
#print axioms upper_coefficient
#print axioms lower_density
#print axioms deficit_constant
