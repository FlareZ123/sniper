import Std

namespace CubicGraph91

/-- Depression of an arbitrary cubic without dividing by its leading coefficient. -/
theorem depress (a b c d y : Int) :
    (3*a*y+b)^3 - 3*(b^2-3*a*c)*(3*a*y+b) +
      (2*b^3-9*a*b*c+27*a^2*d) =
    27*a^2*(a*y^3+b*y^2+c*y+d) := by
  grind

/-- Root differences control the second invariant of a depressed cubic. -/
theorem root_diff_identity (r s t D : Int)
    (h1 : r+s+t=0) (h2 : r*s+r*t+s*t = -3*D) :
    (r-s)^2+(s-t)^2+(t-r)^2=18*D := by
  grind

/-- The nonzero leading coefficient of the quadratic invariant. -/
theorem invariant_coeff (a b1 b0 c2 c1 c0 x : Int) :
    (b1*x+b0)^2-3*a*(c2*x^2+c1*x+c0) =
      (b1^2-3*a*c2)*x^2 + (2*b1*b0-3*a*c1)*x + (b0^2-3*a*c0) := by
  grind

/-- A zero of the graph satisfies the depressed congruence, expressed as divisibility. -/
theorem graph_divisibility (M a b c d y v : Int)
    (h : M*v+(a*y^3+b*y^2+c*y+d)=0) :
    M ∣ (3*a*y+b)^3-3*(b^2-3*a*c)*(3*a*y+b)+
      (2*b^3-9*a*b*c+27*a^2*d) := by
  rw [depress]
  refine ⟨-27*a^2*v, ?_⟩
  grind

/-- The two valuation inequalities used to select the covering modulus. -/
theorem root_spacing (e t r : Nat) (h1 : e ≤ 3*t) (h2 : 2*e ≤ 4*t+r) :
    (e+2)/3 ≤ t ∧ (2*e-r+3)/4 ≤ t := by
  omega

/-- The quadratic interpolation identity used in the residue cover. -/
theorem quadratic_interpolation (a b c x y z : Int) :
    (a*x^2+b*x+c)*(y-z) + (a*y^2+b*y+c)*(z-x) +
      (a*z^2+b*z+c)*(x-y) = a*(x-y)*(x-z)*(y-z) := by
  grind

#print axioms depress
#print axioms root_diff_identity
#print axioms invariant_coeff
#print axioms graph_divisibility
#print axioms root_spacing
#print axioms quadratic_interpolation

end CubicGraph91
