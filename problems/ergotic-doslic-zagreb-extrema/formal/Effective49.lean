import Std
namespace Effective49
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def P (h : Rat) : Rat := h-h*h
def Phi (h l : Rat) : Rat := if h+l<=1/3 then h-(h+l)*(h+l) else h+(l-h)*(h+l)-(2/3)*l

theorem lowGapLeft (h l : Rat) (hh : 3/20<=h) (hl : 0<=l) (hs : h+l<=1/3) :
    (3/10)*l <= P h-Phi h l := by
  have hp := Rat.mul_nonneg hl (show 0<=2*h+l-3/10 by grind)
  simp [P,Phi,hs]
  grind

theorem lowGapRight (h l : Rat) (hl : 0<=l) (hL : l<=2/3) (hs : ¬ h+l<=1/3) :
    ((1/3)* (if l<=1/3 then l else 2/3-l)) <= P h-Phi h l := by
  simp [P,Phi,hs]
  split
  · rename_i hmid
    have hp := Rat.mul_nonneg hl (show 0<=1/3-l by grind)
    grind
  · rename_i hmid
    have hp := Rat.mul_nonneg (show 0<=2/3-l by grind) (show 0<=l-1/3 by grind)
    grind

theorem middleGap (h : Rat) (_hh : 0<=h) (hH : h<=1/3) :
    (1/3)*(1/3-h) <= 2/9-P h := by
  have hp := Rat.mul_nonneg (show 0<=1/3-h by grind) (show 0<=1/3-h by grind)
  simp [P]
  grind

theorem outerGap (h t : Rat) (_hh : 0<=h) (_ht : 0<=t) (hs : h+t<=1/3) :
    (2/3)*(1/3-h-t)+(h-t)*(h-t)/2 <= 5/18-P h-P t := by
  have hp := Rat.mul_nonneg (show 0<=1/3-h-t by grind) (show 0<=1/3-h-t by grind)
  simp [P]
  grind

theorem highLower (h t e : Rat) (hE : e<=1/20000)
    (hs : h+t>=1/3-(3/2)*e) (hd1 : h-t<=1/100) (hd2 : t-h<=1/100) :
    161/1000<=h ∧ 161/1000<=t := by grind

-- All exact rational margins used after the loss bound epsilon<=1/20000.
theorem margins :
    ( (99/100 : Rat)*(161/1000)-40/20000 > 15/100 ) ∧
    ( (1 : Rat)-5/20000-40/20000 > 98/100 ) ∧
    ( (33/100 : Rat)-4/20000-40/20000 > 32/100 ) ∧
    ( (34/100 : Rat)+2/20000+40/20000+3/10^16 < 35/100 ) ∧
    ( (66/100 : Rat)-6/20000-40/20000 > 65/100 ) ∧
    ( (6/20000 : Rat)+40/20000 < 1/100 ) ∧
    ( (33/100 : Rat)-1/100 > 1/4 ) ∧
    ( (66/100 : Rat)-34/100-4/20000 > 1/5 ) ∧
    ( (5/20000 : Rat)<(15/100 : Rat) ) := by grind

theorem editMargins (r : Rat) (_hr : 10^16<=r) :
    (65/100-34/100)*r-3 >= (30/100)*r ∧
    (30/100-35/100+63/100)*r > 0 ∧
    (2*(32/100-3/100)-3/100)*r > 0 ∧
    (30/100-37/100+61/100)*r > 0 ∧
    (33/100+14/100-22/100)*r-4 > 0 ∧
    (65/100-35/100-35/100+30/100)*r-2 > 0 := by grind

-- Centered score rounding: absolute upper bound on the cubic remainder step.
theorem mainStep (w : Rat) (hw : 2<=w) : 9*w<=6*(w*w-(w-3)*(w-3)) := by grind

theorem remainderStep (w u : Rat) (hw : 2<=w) (hu : 0<=u) (hu' : u<=4*w) :
    18*u*u+216*u+1053 <= 1000*w*w := by
  have h1 := Rat.mul_nonneg (show 0<=4*w-u by grind) (show 0<=4*w+u by grind)
  have h2 := Rat.mul_nonneg (show 0<=w-2 by grind) (show 0<=w by grind)
  have h3 := Rat.mul_nonneg (show 0<=w-2 by grind) (show 0<=w+2 by grind)
  grind

theorem roundingDominance (r w s : Rat) (hs : 100000000<=s) (hr : r=s*s)
    (hw : 2<=w) (hw' : w<=22*s) : 1000*w*w<9*r*w := by
  have h1 := Rat.mul_pos (show 0<s by grind) (show 0<9*s-22000 by grind)
  have h2 := Rat.mul_pos (show 0<9*r-1000*w by grind) (show 0<w by grind)
  grind

-- Bound absolute residual by replacing every variable by its magnitude bound.
theorem residualConstant : (2*7^3+27*7^2+108*7+27*2^2+54*2+54*2 : Nat)<4000 := by decide

theorem quadraticGap (u c : Rat) (_hc : 0<=c) (_hu : u<=c) :
    (c-u)*(c-u) = c*c+u*u-2*c*u := by grind

#print axioms lowGapLeft
#print axioms lowGapRight
#print axioms middleGap
#print axioms outerGap
#print axioms highLower
#print axioms margins
#print axioms editMargins
#print axioms mainStep
#print axioms remainderStep
#print axioms roundingDominance
#print axioms residualConstant
#print axioms quadraticGap
end Effective49
