import Std

namespace ZhaiMiddleCost142

/-- Scaled endpoint margin for the displacement-two lane, with
b=L-1 and c=k-3. -/
def displacementMargin (b c : Nat) : Nat :=
  3*b^4 + 2*b^3*c^2 + 12*b^3*c + 27*b^3 +
  4*b^2*c^3 + 27*b^2*c^2 + 70*b^2*c + 66*b^2 +
  2*b*c^4 + 18*b*c^3 + 63*b*c^2 + 106*b*c + 54*b +
  4*c^3 + 40*c^2 + 130*c + 132

theorem displacementMargin_pos (b c : Nat) : 0 < displacementMargin b c := by
  unfold displacementMargin
  omega

/-- Rational upper bound for the error term E in the small-y branch
0<=y<=3/5, 1/256<=tau<=1/64, 1/2<=r<=101/100. -/
def smallYErrorUpper : Rat :=
  9/5000 + 1/200 + 303/64000 + (13/50)*(202/32000) +
  1818/160000 + (101/100)*(329/320)^2 +
  (101/250)^2*(193/24576)

/-- Rational lower bound for the scalar gap G_L in the same branch. -/
def smallYGapLower : Rat := 144/25 - 10/3

theorem smallYErrorUpper_lt : smallYErrorUpper < 11/10 := by
  norm_num [smallYErrorUpper]

theorem smallYGapLower_gt : 11/10 < smallYGapLower := by
  norm_num [smallYGapLower]

theorem smallYGap_positive : smallYErrorUpper < smallYGapLower :=
  lt_trans smallYErrorUpper_lt smallYGapLower_gt

#print axioms displacementMargin_pos
#print axioms smallYGap_positive

end ZhaiMiddleCost142
