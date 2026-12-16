import Std

set_option maxHeartbeats 1000000

theorem starGap (a c g0 g1 g2 : Rat) :
  (a+1)*(a+c*g1)^2-a*(a+1+c*g0)*(a-1+c*g2) =
  a*(a+1)+a*c*((a+1)*(2*g1-g0-g2)+2*g0)+c^2*((a+1)*g1^2-a*g0*g2) := by grind

theorem starGapNonneg (a c g0 g1 g2 d : Rat)
    (ha : 1 ≤ a) (hc : 0 ≤ c) (hg0 : 0 ≤ g0) (hg1 : 0 ≤ g1) (hg2 : 0 ≤ g2)
    (hlog : g0*g2 ≤ g1^2) (hd : g0+g2-2*g1 ≤ d)
    (hcd : c*d ≤ 1) :
    0 ≤ (a+1)*(a+c*g1)^2-a*(a+1+c*g0)*(a-1+c*g2) := by
  have ha0 : 0 ≤ a := by grind
  have hap : 0 ≤ a+1 := by grind
  have h1 := Rat.mul_nonneg (Rat.mul_nonneg ha0 hap) (show 0 ≤ 1-c*d by grind)
  have h2 := Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg ha0 hap) hc) (show 0 ≤ d-(g0+g2-2*g1) by grind)
  have h3 := Rat.mul_nonneg (Rat.mul_nonneg ha0 hc) hg0
  have h4 := Rat.mul_nonneg ha0 (show 0 ≤ g1^2-g0*g2 by grind)
  have h5 := Rat.mul_nonneg hg1 hg1
  have h6 := Rat.mul_nonneg (Rat.mul_nonneg hc hc) (show 0 ≤ (a+1)*g1^2-a*g0*g2 by grind)
  rw [starGap]
  grind

theorem starBound (c w : Rat) (hc : 0 ≤ c) (hcw : c ≤ w) (hw : w ≤ 1) :
    2*c*(1-w) ≤ 1/2 := by
  have H := Rat.mul_nonneg (show 0 ≤ w-c by grind) (show 0 ≤ 1-w by grind)
  by_cases h : 0 ≤ 2*w-1
  · have H2 := Rat.mul_nonneg h h
    grind
  · have H2 := Rat.mul_nonneg (show 0 ≤ 1-2*w by grind) (show 0 ≤ 1-2*w by grind)
    grind

theorem starSecondDiff (j w v : Rat) :
 (j+1)*(1-v*w^2)+(j-1)*(1-v)-2*j*(1-v*w) = v*(1-w)*(2-(j+1)*(1-w)) := by grind

theorem shiftGapIdentity (j d am2 am1 a ap1 : Rat) :
  2*j*(d+1)*a*am1-(j-1)*(d+2)*am2*ap1-(j+1)*d*am1*a =
    2*am1*a+(j-1)*(d+2)*(am1*a-am2*ap1) := by grind

theorem adjacentGapIdentity (am2 am1 a ap1 : Rat) :
  am1*(am1*a-am2*ap1) = a*(am1^2-am2*a)+am2*(a^2-am1*ap1) := by grind

#print axioms starGap
#print axioms starGapNonneg
#print axioms starBound
#print axioms starSecondDiff
#print axioms shiftGapIdentity
#print axioms adjacentGapIdentity
