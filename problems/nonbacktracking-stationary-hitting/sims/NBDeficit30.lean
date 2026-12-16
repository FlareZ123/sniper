import Lean

/- Scalar and counting inequalities used in the matching square-root deficit
   theorem. Graph, spanning-tree and electrical-flow bridges are analytic. -/
namespace NBDeficit30

def w (k : Nat) : Rat := (2*(k : Rat)-3)/(3*(k : Rat)*((k : Rat)-1))

/-- The worst parallel-compensation margin is uniformly positive. -/
theorem parallel_margins :
    3/8-4*w 7 ≥ 1/200 ∧
    1/11-(4*w 6-3/8) ≥ 1/200 ∧
    1/9-(4*w 5-3/8) ≥ 1/200 ∧
    1/7-(2*(w 4+w 5)-3/8) ≥ 1/200 ∧
    1/5-(2*(w 3+w 5)-3/8) ≥ 1/200 ∧
    1/3-(2*(w 3+w 3)-3/8) ≥ 1/200 ∧
    1/4-(2*(w 3+w 4)-3/8) ≥ 1/200 ∧
    1/4-(2*(w 4+w 4)-3/8) ≥ 1/200 := by grind [w]

/-- Weighted harmonic-mean improvement for a good high-degree endpoint.
    Divide by positive r+1/9 to obtain the asserted resistance bound. -/
theorem harmonic_improvement (r : Rat) (hr : 1/2 ≤ r) :
    (r+1/30)*(r+1/9) ≤ r*(r+1/6) := by grind

/-- Reciprocal cut lower bound has at least the advertised additive charge. -/
theorem good_endpoint_margin (W S U R : Rat)
    (hW : 0 ≤ W) (hS : 0 ≤ S) (hU : 0 ≤ U) (hUS : U ≤ S)
    (hR : R+W=1-S/3) :
    (W+U/30)*(R+W+U/30) ≤ W+U/30 := by
  have h1 : R+W+U/30 ≤ 1 := by grind
  have h2 : 0 ≤ W+U/30 := by grind
  have hp := Rat.mul_le_mul_of_nonneg_left h1 h2
  grind

/-- If one endpoint is low (degree 3, 4 or 5), W>=w_5 and S>=1/4. -/
theorem low_endpoint_margin (W S : Rat) (hW : 7/60 ≤ W) (hS : 1/4 ≤ S) :
    1/500 ≤ W*S/3 := by
  have h1 := Rat.mul_le_mul_of_nonneg_right hW (show 0 ≤ S by grind)
  have h2 := Rat.mul_le_mul_of_nonneg_left hS (show (0:Rat) ≤ 7/60 by grind)
  grind

/-- Direct edge charge from the two independent margins. -/
theorem direct_charge (margin U L : Rat)
    (hU : 0 ≤ U) (hL : 0 ≤ L) (h1 : U/30 ≤ margin)
    (h2 : L/500 ≤ margin) : (U+L)/1000 ≤ margin := by grind

/-- One direct edge and t>=1 parallel subdivided paths. The two-port
    resistance fractions give subdivided variance >=3q/8. This theorem
    accounts for every path plus the two possible endpoint charges. -/
theorem parallel_charge (p W t L U : Rat)
    (hW : W ≤ 1/3) (ht : 1 ≤ t) (hL : L ≤ 1) (hU : U ≤ 1)
    (hp : 1/200 ≤ p-(2*W-3/8)) :
    (t+L+U)/1000 ≤ p-W+t*(3/8-W) := by
  have h1 : 1/24 ≤ 3/8-W := by grind
  have hm := Rat.mul_le_mul_of_nonneg_left h1 (show 0 ≤ t-1 by grind)
  grind

/-- All global count estimates after charging path and endpoint variance. -/
theorem branch_count (D Qs Ql Qg S Hgood Hbad L45 C : Rat)
    (hD : 0 ≤ D) (hs : 0 ≤ Qs) (hl : 0 ≤ Ql) (hg : 0 ≤ Qg)
    (hQ : Qs+Ql+Qg ≤ 1000*D) (hS : S ≤ 36*D)
    (hgood : Hgood ≤ Qg+Qs+S)
    (hbad : 2*Hbad ≤ S+Ql+Qs)
    (hlow : 3*L45 ≤ 2*(Ql+Qs)+S)
    (hc : C ≤ Hgood+Hbad+L45+2*(Ql+Qs)) :
    Hgood+Hbad+L45+C ≤ 7000*D := by grind

/-- Number of subdivided paths (loops included) is controlled by expected
    kernel tree edge count plus their omission charge. -/
theorem path_count (D b Qs P : Rat) (hb : b ≤ 7000*D)
    (hs : Qs ≤ 1000*D) (hp : P ≤ b-1+Qs) : P ≤ 8000*D := by grind

/-- One-branch kernel: the variance excess of t loops controls t.
    This is the denominator-cleared form of t/3-5/6+1/(2t)>=0. -/
theorem loop_count (t : Rat) (ht : 2 ≤ t) :
    0 ≤ 2*t*t-5*t+3 := by
  have hp : 0 ≤ (2*t-3)*(t-1) := Rat.mul_nonneg (by grind) (by grind)
  grind

/-- Cross term on a compulsory zero edge when both sides contain mass c. -/
theorem zero_edge_cross (a b c : Rat) (hab : a+b=1)
    (hc : 0 ≤ c) (ha : c ≤ a) (hb : c ≤ b) : c ≤ 2*a*b := by
  by_cases h : a ≤ b
  · have hh : 1/2 ≤ b := by grind
    have h1 := Rat.mul_le_mul_of_nonneg_left hh (show 0 ≤ a by grind)
    grind
  · have hh : 1/2 ≤ a := by grind
    have h1 := Rat.mul_le_mul_of_nonneg_right hh (show 0 ≤ b by grind)
    grind

/-- Loss per bridge-path vertex in the many-armed example. -/
theorem arm_loss (x : Rat) : 1/2-2*x ≤ (1-2*x)*(1-2*x)/2 := by
  have hh : 0 ≤ x*x := by
    by_cases h : 0 ≤ x
    · exact Rat.mul_nonneg h h
    · have hp : 0 ≤ (-x)*(-x) := Rat.mul_nonneg (by grind) (by grind)
      grind
  grind

#print axioms parallel_margins
#print axioms harmonic_improvement
#print axioms good_endpoint_margin
#print axioms low_endpoint_margin
#print axioms direct_charge
#print axioms parallel_charge
#print axioms branch_count
#print axioms path_count
#print axioms loop_count
#print axioms zero_edge_cross
#print axioms arm_loss
end NBDeficit30
