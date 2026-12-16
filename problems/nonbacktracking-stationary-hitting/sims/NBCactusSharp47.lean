import Lean

/- Scalar companions for the cactus sharp deficit. Graph, electrical,
   block-tree and asymptotic arguments remain analytic. -/
namespace NBCactusSharp47

private theorem sq_nonneg (x : Rat) : 0 <= x*x := by
  by_cases hx : 0 <= x
  · exact Rat.mul_nonneg hx hx
  · have hn : 0 <= -x := by grind
    have h := Rat.mul_nonneg hn hn
    grind

/-- The extra energy of increasing both arms' resistances by a. -/
theorem parallel_energy_num (r s a : Rat) :
    2*((r+a)*(s+a)*(r+s)-r*s*(r+s+2*a)) =
      a*((r+s)*(r+s+2*a)+(r-s)^2) := by grind

/-- The charge for entering a cycle, clearing the positive denominator. -/
theorem cycle_charge_num (r s a : Rat) :
    (r+s)*(r+s+2*a)-(r-s)^2 = 4*r*s+2*a*(r+s) := by grind

/-- At a quarter-to-three-quarter resistance coordinate the charge is
    at least 3/8, even without the positive resistance increment. -/
theorem central_charge (r T : Rat) (h1 : T <= 4*r) (h2 : 4*r <= 3*T) :
    3*T*T <= 16*r*(T-r) := by
  have h := Rat.mul_nonneg (show 0 <= 4*r-T by grind)
    (show 0 <= 3*T-4*r by grind)
  grind

/-- For the nearer cyclic arclength r, the charge numerator dominates r/T. -/
theorem near_charge (r T : Rat) (hr : 0 <= r) (ht : 2*r <= T) :
    r*T <= 2*r*(T-r) := by
  have h := Rat.mul_nonneg hr (show 0 <= T-2*r by grind)
  grind

/-- Degree slack used in the global cactus incidence sum. -/
theorem rho_slack_num (d : Rat) (h : 3 <= d) :
    3*(d-2) <= d*(d-2) := by
  have h' := Rat.mul_nonneg (show 0 <= d-3 by grind) (show 0 <= d-2 by grind)
  grind

/-- Unit-source Jensen loss at a bridge degree-two vertex. -/
theorem bridge_jensen (a b p : Rat) (h : a+b=1-p) :
    (1-p)/2-(a-b)^2/2 = p*(1-p)/2+2*a*b := by
  rw [← h]
  grind

/-- Low smaller-side mass makes the Jensen loss asymptotically linear. -/
theorem bridge_low_mass (a b p eps : Rat) (h : a+b=1-p)
    (ha : 0 <= a) (he : a <= eps) :
    2*a*(1-p-eps) <= 2*a*b := by
  have h' := Rat.mul_nonneg (show 0 <= 2*a by grind) (show 0 <= b-(1-p-eps) by grind)
  grind

/-- The squared-discrepancy bound loses at least the smaller port mass. -/
theorem port_loss (a b p : Rat) (ha : 0 <= a) (hab : a <= b)
    (hp : 0 <= p) (h : a+b=1-p) :
    p/2+a <= (1-(b-a)^2)/2 := by
  have h' := Rat.mul_nonneg (show 0 <= b-a by grind) (show 0 <= 1-(b-a) by grind)
  grind

/-- For a fixed number of chains, the quadratic lower bound is optimized
    at the geometric mean. This is the cleared sharp-constant inequality. -/
theorem sharp_balance (h x n : Rat) (hn : n = (2/3)*x*x) :
    (2/3)*h*h+n-(4/3)*h*x = (2/3)*(h-x)^2 := by
  rw [hn]
  grind

theorem sharp_balance_nonneg (h x n : Rat) (hn : n = (2/3)*x*x) :
    (4/3)*h*x <= (2/3)*h*h+n := by
  have h' := sharp_balance h x n hn
  have hs := sq_nonneg (h-x)
  grind

#print axioms parallel_energy_num
#print axioms cycle_charge_num
#print axioms central_charge
#print axioms near_charge
#print axioms rho_slack_num
#print axioms bridge_jensen
#print axioms bridge_low_mass
#print axioms port_loss
#print axioms sharp_balance
#print axioms sharp_balance_nonneg
end NBCactusSharp47
