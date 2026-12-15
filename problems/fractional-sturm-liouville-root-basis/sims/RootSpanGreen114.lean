import Std
set_option warningAsError true
namespace RootSpanGreen114

/-- Neutral fractional branch: shift the supercritical dual by a. -/
theorem neutralShift (a g d u z b : Rat)
    (hg0 : 1-u<g)
    (hg : g<a+1-u) (hz : z=g+d-a) (hn : z=a+1) (hb : b=d-a) :
    a+u<d ∧ u<b ∧ b<a+u ∧ g+b=a+1 := by grind

/-- Shifted second-order positive branch, including zeta=3. -/
theorem secondShift (g d u z b : Rat)
    (hg0 : 1-u<g) (hd : 2+u<d) (hz : z=g+d-2)
    (hz' : z≤3) (hb : b=d-2) :
    g<3-u ∧ u<b ∧ b<2+u ∧ g+b=z := by grind

/-- Outside the neutral/subcritical wedge the growing exponential wins. -/
theorem growingPower (a g d u z k : Rat)
    (hz : z=g+d-a) (hk : k=z-a-1) (hd : a+u<d) (hu : 0<u) :
    a+1-g+k=d-a ∧ 0<a+1-g+k := by grind

/-- No strictly subcritical endpoint is possible at the unshifted double root. -/
theorem doubleUnshiftedCritical (g d u : Rat)
    (hs : g+d=5) (hg : g≤3-u) (hd : d≤2+u) :
    g=3-u ∧ d=2+u := by grind

/-- Algebra of the double-pole biorthogonality check after the analytic
    divided-difference evaluation: scaled mixed derivative is -t/4. -/
theorem doubleMixedCancel (g b t : Rat) (h : g+b=3) :
    (g-1)*t/4 + (b-1)*t/4 - t/4 = 0 := by grind

/-- The antidiagonal quarter-pairing matrix makes the factor-four
    double-pole projection reproduce both coordinates. -/
theorem doubleProjection (x y : Rat) :
    4*(x*0+y/4)=y ∧ 4*(x/4+y*0)=x := by grind

/-- If the weights of adjacent bands are positive, a cancelled full
    common tail still has a nonzero selected tail across a density gap. -/
theorem densityGap (w d0 d1 : Rat) (hw : 0<w)
    (h0 : 3/4<d0) (h1 : d1<1/4) :
    w/2 < w*(d0-d1) := by
  have h : (1:Rat)/2 < d0-d1 := by grind
  have hh := Rat.mul_lt_mul_of_pos_left h hw
  grind

#print axioms neutralShift
#print axioms secondShift
#print axioms growingPower
#print axioms doubleUnshiftedCritical
#print axioms doubleMixedCancel
#print axioms doubleProjection
#print axioms densityGap
end RootSpanGreen114
