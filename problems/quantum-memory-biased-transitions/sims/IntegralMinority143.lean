import Std

set_option warningAsError true

namespace IntegralMinority143

-- Integer-scaled valuation budget (the scale is v(2)>0).
theorem strict_loss (scale A B x y w : Int)
    (hA : A <= x) (hB : B <= y) (hw : scale <= w)
    (hgap : -scale < A + B) : 0 < w + x + y := by
  omega

theorem boundary_growth (skips A C : Int)
    (h : -A - C < skips) : 0 < skips + A + C := by
  omega

-- Rank obstruction uses the general determinant polynomial in prose.
-- These explicit low-dimensional identities check its perturbation algebra.
theorem det_two_perturbation {F : Type} [Lean.Grind.CommRing F]
    (e a b c d : F) :
    (1+e*a)*(1+e*d)-(e*b)*(e*c) =
      1+e*(a+d+e*(a*d-b*c)) := by
  grind

theorem det_three_perturbation {F : Type} [Lean.Grind.CommRing F]
    (t a b c d e f g h j : F) :
    (1+t*a)*((1+t*e)*(1+t*j)-t*f*(t*h))
      - t*b*(t*d*(1+t*j)-t*f*(t*g))
      + t*c*(t*d*(t*h)-(1+t*e)*(t*g)) =
    1+t*(a+e+j+t*(a*e+a*j+e*j-f*h-b*d-c*g)
      +t*t*(a*e*j-a*f*h-b*d*j+b*f*g+c*d*h-c*e*g)) := by
  grind

theorem stereographic_norm {F : Type} [Lean.Grind.CommRing F] (t : F) :
    (1-t*t)^2+(2*t)^2=(1+t*t)^2 := by
  grind

theorem denominator_odd (u v : Int)
    (hu : u % 2 = 0) (hv : v % 2 = 1) :
    (u*u+v*v) % 2 = 1 := by
  simp [Int.add_emod, Int.mul_emod, hu, hv]

-- The equal real components of the two squared moduli follow from
-- orthogonal rotation of a unit vector; tensor overlaps multiply.
theorem rotation_norm {F : Type} [Lean.Grind.CommRing F]
    (a b c d : F) (h1 : a*a+b*b=1) (h2 : c*c+d*d=1) :
    (a*c-b*d)^2+(a*d+b*c)^2=1 := by
  grind

theorem odd_count_even (total oddCount evenPart : Int)
    (hD : total % 2 = 0)
    (h : total = oddCount + 2*evenPart) :
    oddCount % 2 = 0 := by
  omega

#print axioms strict_loss
#print axioms boundary_growth
#print axioms det_two_perturbation
#print axioms det_three_perturbation
#print axioms stereographic_norm
#print axioms denominator_odd
#print axioms rotation_norm
#print axioms odd_count_even
end IntegralMinority143
