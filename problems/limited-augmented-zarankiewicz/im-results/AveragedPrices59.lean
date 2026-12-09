import Std

namespace AveragedPrices59

private theorem sq_nonneg (x : Rat) : 0 ≤ x*x := by
  by_cases h : 0 ≤ x
  · exact Rat.mul_nonneg h h
  · have hx : 0 ≤ -x := by grind
    have hh := Rat.mul_nonneg hx hx
    grind

/-- The two branches of the all-cell price envelope, cleared of division by k. -/
theorem linear_envelope (a k u : Rat) :
    k*(3*u/4+k/4-3*a/4) - (3*k*(u-a)/4+a*(k-a)) =
      (a-k/2)*(a-k/2) := by grind

theorem floor_envelope (a k u : Rat) :
    (3*u/4+k/4-3*a/4) - (3*(u-a)/4+a/4) = (k-a)/4 := by grind

/-- Projected prices of the two ends of an exclusive pair sum to at least one,
    after multiplying by the positive reference-mask size. -/
theorem projected_pair (a b k : Rat) (h : a+b ≤ k) :
    (k-a)+(k-b) ≥ k := by grind

theorem projected_pair_degenerate (a b k : Rat) (h : a+b ≤ k+1) :
    (k-a)+(k-b) ≥ k-1 := by grind

/-- Exact limiting cost of the projected branch; its maximum is rigid. -/
theorem projected_cost_identity (x y z : Rat) :
    1-z/2+z*z/8 - (x+y+z-(x*x+y*y+z*z+x*z+2*y*z)/2) =
      ((x-(1-z/2))*(x-(1-z/2))+(y-(1-z))*(y-(1-z)))/2 := by grind

theorem projected_cost_bound (x y z : Rat) (hz : 0 ≤ z) (hz1 : z ≤ 1) :
    x+y+z-(x*x+y*y+z*z+x*z+2*y*z)/2 ≤ 1 := by
  have h1 := sq_nonneg (x-(1-z/2))
  have h2 := sq_nonneg (y-(1-z))
  have h3 := Rat.mul_nonneg hz (show 0 ≤ 1-z by grind)
  have he := projected_cost_identity x y z
  grind

theorem projected_cost_rigid (x y z : Rat) (hz : 0 ≤ z) (hz1 : z ≤ 1)
    (h : 1 ≤ x+y+z-(x*x+y*y+z*z+x*z+2*y*z)/2) :
    x=1 ∧ y=1 ∧ z=0 := by
  have h1 := sq_nonneg (x-(1-z/2))
  have h2 := sq_nonneg (y-(1-z))
  have h3 := Rat.mul_nonneg hz (show 0 ≤ 1-z by grind)
  have he := projected_cost_identity x y z
  have hz0 : z=0 := by grind
  subst z
  have hx : (x-1)*(x-1)=0 := by grind
  have hy : (y-1)*(y-1)=0 := by grind
  grind

/-- The branch where the largest normalized group uses the total-size price. -/
theorem total_cost_identity (x t : Rat) :
    1/2+2*x/3-5*x*x/18 - (x+t-(x*x+x*t)/3-t*t/2) =
      (t-(1-x/3))*(t-(1-x/3))/2 := by grind

theorem total_cost_bound (x t : Rat) (hx : 0 ≤ x) (hx1 : x ≤ 1) :
    x+t-(x*x+x*t)/3-t*t/2 ≤ 8/9 := by
  have h1 := sq_nonneg (t-(1-x/3))
  have h2 := Rat.mul_nonneg hx (show 0 ≤ 1-x by grind)
  have he := total_cost_identity x t
  -- the quadratic gap at x=1 equals (1-x)(7-5x)/18
  have h3 := Rat.mul_nonneg (show 0 ≤ 1-x by grind) (show 0 ≤ 7-5*x by grind)
  grind

/-- The local contraction when a near-full block loses r cells. -/
theorem contraction_identity (a r e p beta : Rat) :
    (a-r-e)*(p+beta*r)-(a-e)*p = r*((a-e)*beta-p)-beta*r*r := by grind

theorem contraction_nonpositive (a r e p beta : Rat)
    (hr : 0 ≤ r) (he : 0 ≤ e) (hb : 0 ≤ beta) (hcap : beta*a ≤ p) :
    (a-r-e)*(p+beta*r) ≤ (a-e)*p := by
  have h1 := Rat.mul_nonneg he hb
  have h2 : (a-e)*beta ≤ p := by grind
  have h3 := Rat.mul_nonneg hr (show 0 ≤ p-(a-e)*beta by grind)
  have h4 := Rat.mul_nonneg (Rat.mul_nonneg hb hr) hr
  have hI := contraction_identity a r e p beta
  grind

theorem contraction_strict (a r e p beta : Rat)
    (hr : 0 < r) (he : 0 ≤ e) (hb : 0 < beta) (hcap : beta*a ≤ p) :
    (a-r-e)*(p+beta*r) < (a-e)*p := by
  have h1 := Rat.mul_nonneg he (show 0 ≤ beta by grind)
  have h2 : (a-e)*beta ≤ p := by grind
  have h3 := Rat.mul_nonneg (show 0 ≤ r by grind) (show 0 ≤ p-(a-e)*beta by grind)
  have h4 := Rat.mul_pos (Rat.mul_pos hb hr) hr
  have hI := contraction_identity a r e p beta
  grind

/-- Prices remain feasible for a cross-block pair after extending a pure-root dual. -/
theorem block_pair (p q beta ai aj si sj ti tj : Rat)
    (hpq : p+q=1) (hb : 0 ≤ beta) (h : si+sj+ti+tj ≤ ai+aj) :
    1 ≤ (p+beta*(ai-si-sj))+(q+beta*(aj-ti-tj)) := by
  have H := Rat.mul_nonneg hb (show 0 ≤ ai+aj-si-sj-ti-tj by grind)
  grind

/-- Two pure-block deficit identities, scaled by the positive denominator.
    These are the exact identities in section 7, with n=x+y+z. -/
theorem pure_deficit_one (x y z : Rat) :
    let n := x+y+z; let h := y+z; let eta := (3*x-n)/2
    (n/3-1/2)*h*(n-2) - (h-1)*((x-1)*h+y*z) =
      eta*(2*eta-1)*h/6+(h-1)*(y-z)*(y-z)/4 := by
  dsimp; grind

theorem pure_deficit_two (x y z : Rat) :
    let n := x+y+z; let u := x+y-2; let eta := (n-3*z)/2
    (n/3-1/2)*u*(n-1) - (u+1)*(z*u+(x-1)*(y-1)) =
      eta*(2*eta-1)*u/6+(u+1)*(x-y)*(x-y)/4 := by
  dsimp; grind

#print axioms linear_envelope
#print axioms floor_envelope
#print axioms projected_pair
#print axioms projected_pair_degenerate
#print axioms projected_cost_identity
#print axioms projected_cost_bound
#print axioms projected_cost_rigid
#print axioms total_cost_identity
#print axioms total_cost_bound
#print axioms contraction_identity
#print axioms contraction_nonpositive
#print axioms contraction_strict
#print axioms block_pair
#print axioms pure_deficit_one
#print axioms pure_deficit_two
end AveragedPrices59
