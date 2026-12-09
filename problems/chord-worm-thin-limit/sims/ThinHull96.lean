import Std

namespace ThinHull96

/-- Scalar expansion used after summing the two envelope contact identities. -/
theorem square_split (g u l : Rat) :
    (g-u-l)^2 + (u-l)^2 =
       g^2 + 2*(u^2-g*u) + 2*(l^2-g*l) := by grind

/-- Cauchy's two exterior intervals, in a denominator-free form. -/
theorem exterior_square (u v a b : Rat) :
    (a+b)*(u^2*b+v^2*a)-a*b*(u+v)^2=(b*u-a*v)^2 := by grind

theorem support_order (l r k wL wR : Rat)
    (hk : 0 < k) (hl : wR+k*(1-r) ≤ wL+k*(1-l))
    (hr : wL+k*l ≤ wR+k*r) : l ≤ r := by
  by_cases h : l ≤ r
  · exact h
  · have hh : 0 < l-r := by grind
    have hp := Rat.mul_pos hk hh
    grind

/-- Put s=sqrt(q/2); the affine penalty then has a quadratic remainder. -/
theorem high_taper_square (s k : Rat) :
    1+8*k*k-8*k*(s+k*(1-2*s*s))=(4*k*s-1)^2 := by grind

theorem low_taper_factor (s k : Rat) :
    (1+k)/2-(s+k*(1-2*s*s)) =
      (1/2-s)*(1-k-2*k*s) := by grind

theorem sharp_area_polynomial (x : Rat) :
    27*(8*x+1)^4-131072*x^3 =
      (8*x-3)^2*(1728*x^2+112*x+3) := by grind

theorem optimal_parameters :
    (1+(1:Rat)/(8*(3/8)))=4/3 ∧
    1/(8*(3/8):Rat)=1/3 ∧
    ((4/3:Rat)^4*(3/8)/4)=8/27 := by decide +kernel

theorem zigzag_area_energy :
    (1/4:Rat)*1 + (1/2)*1 + (1/4)*1 = 1 ∧
    (1/4:Rat)*(1/4)+(3/4)*(1/4)=1/4 ∧
    (9/25:Rat) < 209/500 ∧ (209/500:Rat)<1/2 := by decide +kernel

#print axioms square_split
#print axioms exterior_square
#print axioms support_order
#print axioms high_taper_square
#print axioms low_taper_factor
#print axioms sharp_area_polynomial
#print axioms optimal_parameters
#print axioms zigzag_area_energy

end ThinHull96
