import Std

namespace ThinWidth7

-- Rational integral of the parabola 1-4h^2.
def primitive (h : Rat) : Rat := h - (4/3)*h^3
def leftGain (W a : Rat) : Rat := (W-1)*a/2 - (2/3)*a^3
def rightGain (H b : Rat) : Rat := (1-4*b^2)*(H-b)/2 - (1/3-primitive b)

theorem profile_integral (W H a b : Rat) :
    a*(W+1-4*a^2)/2 + primitive b - primitive a +
      (1-4*b^2)*(H-b)/2 = 1/3 + leftGain W a + rightGain H b := by
  simp [primitive, leftGain, rightGain]
  grind

theorem left_tangent (s : Rat) : leftGain (1+s^2) (s/2) = s^3/6 := by
  simp [leftGain]
  grind

theorem right_tangent (q : Rat) (hq : q != 0) :
    rightGain ((1+q^2)/(4*q)) (q/2) = (1-q)^3*(q+3)/(24*q) := by
  simp [rightGain, primitive]
  grind

theorem width_cutoff_368 :
    (44/125 : Rat)^3 > 36*((368000001/1000000000 : Rat)-1/3)^2 := by grind

theorem width_cutoff_369 :
    (179/500 : Rat)^3 > 36*((369/1000 : Rat)-1/3)^2 := by grind

theorem width_cutoff_upper :
    (531/1000 : Rat)^3 > 36*((3978/10000 : Rat)-1/3)^2 := by grind

end ThinWidth7

#print axioms ThinWidth7.profile_integral
#print axioms ThinWidth7.left_tangent
#print axioms ThinWidth7.right_tangent
#print axioms ThinWidth7.width_cutoff_368
#print axioms ThinWidth7.width_cutoff_369
#print axioms ThinWidth7.width_cutoff_upper
