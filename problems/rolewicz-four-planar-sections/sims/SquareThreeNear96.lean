import Std

/-! Rational algebra for the square plus three nearly Euclidean theorem.
The real convex-body normalization and perturbation argument are analytic. -/
namespace SquareThreeNear96

def eps : Rat := 1/10

theorem sq_nonneg (x : Rat) : 0 ≤ x*x := by
  by_cases hx : 0 ≤ x
  · exact Rat.mul_nonneg hx hx
  · have hx2 : 0 ≤ -x := by grind
    have hp : 0 ≤ (-x)*(-x) := Rat.mul_nonneg hx2 hx2
    grind

theorem d1_to_d3 (q r b t : Rat) :
    (q+b)*(q+b)+(r-t*b)*(r-t*b)-(q*q+r*r) =
      b*(2*(q-t*r)+(1+t*t)*b) := by grind

theorem d2_min_identity (x b t : Rat) (h : (1+t*t)*b=t*x) :
    (1+t*t)*(b*b+(x-t*b)*(x-t*b))=x*x := by
  have h2 : (1+t*t)*b*b=t*x*b := by grind
  have h3 : (1+t*t)*(1+t*t)*b*b=t*t*x*x := by grind
  grind

theorem cauchy_minus (q r t : Rat) :
    (r-t*q)*(r-t*q) ≤ (1+t*t)*(q*q+r*r) := by
  have h : 0 ≤ (q+t*r)*(q+t*r) := sq_nonneg _
  grind

theorem cauchy_plus (q r t : Rat) :
    (r+t*q)*(r+t*q) ≤ (1+t*t)*(q*q+r*r) := by
  have h : 0 ≤ (q-t*r)*(q-t*r) := sq_nonneg _
  grind

theorem small_q (q r : Rat) (_hq : 0 ≤ q) (hq1 : q ≤ 1) (_hr : 0 ≤ r)
    (hd : q*q+r*r ≤ 1) (h : 1 ≤ r+q/10) : q ≤ 20/101 := by
  have h1 : 0 ≤ (r-(1-q/10))*(r+(1-q/10)) := Rat.mul_nonneg (by grind) (by grind)
  by_cases hq2 : q ≤ 20/101
  · exact hq2
  · have h2 : 0 < q*(101*q-20) := Rat.mul_pos (by grind) (by grind)
    grind

theorem d3_large_q (q r : Rat) (hq : 0 < q) (_hr : 0 ≤ r) (h : q ≥ r/5) :
    (q/2)*(q/2)+(r+q/20)*(r+q/20) < q*q+r*r := by
  have h1 : 0 ≤ q*(q-r/5) := Rat.mul_nonneg (by grind) (by grind)
  have h2 : 0 < q*q := Rat.mul_pos hq hq
  grind

theorem d3_other_diff (q r a t : Rat) :
    (a*a+(r+t*(q-a))*(r+t*(q-a))) -
      ((q-a)*(q-a)+(r-t*a)*(r-t*a)) =
      q*(2*(1-t*t)*(a-q/2)+2*t*r) := by grind

theorem d3_small_q_order (q r a : Rat) (hq : 0 < q) (_hr : 0 < r)
    (ha : 0 ≤ a) (h : q < r/5) :
    0 < q*(2*(1-(1/10 : Rat)*(1/10))*(a-q/2)+r/5) := by
  have h1 : 0 < 2*(1-(1/10 : Rat)*(1/10))*(a-q/2)+r/5 := by grind
  exact Rat.mul_pos hq h1

-- The gap at the formerly double-tight contacts survives perturbations.
theorem contact_slack (delta x y : Rat) (hdelta : 0 ≤ delta) (hdmax : delta ≤ 1/10)
    (hx : x*x ≤ (441/200 : Rat)*delta) (hy : y*y ≤ delta/1000) :
    (1-3*delta/2)*(1-3*delta/2)+(x+y)*(x+y) ≤ 1 := by
  have h1 : 0 ≤ (x-10*y)*(x-10*y) := sq_nonneg _
  have h2 : 0 ≤ delta*(1/10-delta) := Rat.mul_nonneg hdelta (by grind)
  grind

theorem baseline_constants :
    (2*(1/10 : Rat)/(1+(1/10)*(1/10))+(1/10)*(1+1/10)/(1+(1/10)*(1/10))) < 1 ∧
    (2*(1/10 : Rat)+2*(1/10)*(1+1/10)/(1+(1/10)*(1/10))) < 1 := by decide +kernel

#print axioms d1_to_d3
#print axioms d2_min_identity
#print axioms cauchy_minus
#print axioms cauchy_plus
#print axioms small_q
#print axioms d3_large_q
#print axioms d3_other_diff
#print axioms d3_small_q_order
#print axioms contact_slack
#print axioms baseline_constants
end SquareThreeNear96
