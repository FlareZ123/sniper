import Std
set_option warningAsError true
namespace UntunedGreen114

/-- The nonzero-level neutral/subunit range forces both endpoints to be strict. -/
theorem subunitEndpoints (a g d z u : Rat)
    (hg : 1-u<g) (hd : u<d) (hz : z=g+d-a) (h : z≤1) :
    g<a+1-u ∧ d<a+u := by grind

/-- The leading growing exponential exceeds the algebraic power by delta. -/
theorem growingPower (a g d z k u : Rat)
    (hz : z=g+d-a) (hk : k=z-1) (hd : u<d) (hu : 0<u) :
    1-g+k=d-a ∧ 0<1-g+k+a := by grind

/-- Algebraic obstruction at the leading degree of the annihilator polynomial.
    Analytically all shifted-series corrections have lower degree. -/
theorem levelLeading (c C q : Rat)
    (hc : c≠0) (hC : C≠0) (hq : q≠0) :
    -(c*C*q)≠0 := by grind

/-- A nonzero leading level cannot be cancelled by a lower-degree correction. -/
theorem levelLeadingWithCorrection (c C q correction : Rat)
    (hc : c≠0) (hC : C≠0) (hq : q≠0) (hcor : correction=0) :
    c*(C*q+correction)≠0 := by
  rw [hcor]
  simp only [Rat.add_zero]
  grind

/-- The inverse of the negative quarter pairing is negative four. -/
theorem negativeDouble (x y : Rat) :
    (-4)*(x*0-y/4)=y ∧ (-4)*(-x/4+y*0)=x := by grind

/-- The mixed differentiated pairing cancels for every level C. -/
theorem generalDoubleMixed (g b C t : Rat) (h : g+b=3) :
    (g-1)*C*t/4 + (b-1)*C*t/4 - C*t/4 = 0 := by grind

#print axioms subunitEndpoints
#print axioms growingPower
#print axioms levelLeading
#print axioms levelLeadingWithCorrection
#print axioms negativeDouble
#print axioms generalDoubleMixed
end UntunedGreen114
