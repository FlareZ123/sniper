import Std

/-! Rational coefficient identities for the regular polygon perturbation.
The real analytic implicit-function and geometric arguments are in the manuscript. -/
namespace RegularTriangles41

def c (t : Rat) : Rat := 2*t*t-1
def h (t : Rat) : Rat := t + c t
def k (t : Rat) : Rat := (1-c t)*(1+2*c t)/2
def lam (t : Rat) : Rat := (1-t)*(2*t+1)

theorem angular_factor (t : Rat) : h t = (2*t-1)*(t+1) := by
  unfold h c
  grind

theorem angular_ratio (t : Rat) : k t = lam t * h t := by
  unfold k lam h c
  grind

theorem lambda_pos (t : Rat) (h0 : 0 < t) (h1 : t < 1) : 0 < lam t := by
  unfold lam
  exact Rat.mul_pos (by grind) (by grind)

theorem apex_elimination (t u : Rat) :
    u*t - lam t*u = u*c t := by
  unfold lam c
  grind

theorem base_elimination (t u : Rat) :
    u*t*(1/2-c t) - lam t*(u/2+u*t) = -u/2 := by
  unfold lam c
  grind

theorem combined_row (t u x y z theta : Rat) :
    (u*t*x + u*t*(1/2-c t)*(y+z) + k t*theta) -
      lam t*(u*x + (u/2+u*t)*(y+z) + h t*theta) =
      u*c t*x-u*(y+z)/2 := by
  unfold k lam h c
  grind

theorem alternating_area (s cc : Rat) (hs : 0<s) (hc : cc<0) :
    -2*s*(1/2-cc) < -s := by
  have p : 0 < s*(-cc) := Rat.mul_pos hs (by grind)
  grind

theorem alternating_perimeter (u s : Rat) (hs : 0<s) :
    -(u+2*s) < -u := by grind

-- A proper cyclic lift chain with every strict step using at least two
-- coordinates has rank budget 3N and at least 3m steps.
theorem chain_step (a b c d e f : Nat)
    (ha : a ≤ d) (hb : b ≤ e) (hc : c ≤ f)
    (hpair : (a < d ∧ b < e) ∨ (a < d ∧ c < f) ∨ (b < e ∧ c < f)) :
    a+b+c+2 ≤ d+e+f := by omega

theorem chain_budget (m n : Nat) (h : 2*(3*m) ≤ 3*n) : 2*m ≤ n := by omega

-- At a scalene apex the base length is a local coordinate: with fixed
-- altitude H and sum of the two arms S, squared apex displacement x^2
-- follows from the usual ellipse identity. The real square roots are
-- reconstructed only in the open nondegenerate/scalene regime.
theorem ellipse_cleared (a b x l : Rat)
    (h1 : a*a-b*b=2*l*x) :
    (a+b)*(a-b)=2*l*x := by grind

#print axioms angular_factor
#print axioms angular_ratio
#print axioms lambda_pos
#print axioms apex_elimination
#print axioms base_elimination
#print axioms combined_row
#print axioms alternating_area
#print axioms alternating_perimeter
#print axioms chain_step
#print axioms chain_budget
#print axioms ellipse_cleared
end RegularTriangles41
