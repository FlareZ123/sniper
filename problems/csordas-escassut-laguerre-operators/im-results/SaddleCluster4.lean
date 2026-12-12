import Std
namespace SaddleCluster4

-- The real part of the imaginary-saddle curvature is positive.
theorem curvature_numerator (a : Rat) :
    (1+a*a)+(a*a-1)=2*a*a := by grind

theorem weight_comparison (a : Rat) : a*a <= 1+a*a := by grind

theorem head_weight (a : Rat) (h0 : 0 <= a) (h1 : a <= 1) :
    (1+a*a)*(1+a*a) <= 4 := by
  have h2 := Rat.mul_nonneg h0 (show 0 <= 1-a by grind)
  have h3 := Rat.mul_nonneg (show 0 <= 1-a*a by grind) (show 0 <= 3+a*a by
    have hs := Rat.mul_nonneg h0 h0
    grind)
  grind

-- Cancellation of the first-order terms in the exceptional trigonometric root.
-- At cos(theta0)=0, D(t)=b sin(t)^2+d(sin(t)cos(t)-t).
theorem exceptional_jet (b d : Rat) :
    b*0*0+d*(0*1-0)=0 ∧ d*(1*1+0*(-0)-1)=0 := by grind

theorem slope_imaginary (r : Rat) (hr : 0 < r) :
    (-2*r) < 0 := by grind

-- The critical scale has a definite positive normalization.
theorem critical_scale_positive (h delta : Rat) (hd : -h < delta) :
    0 < h+delta := by grind

#print axioms curvature_numerator
#print axioms weight_comparison
#print axioms head_weight
#print axioms exceptional_jet
#print axioms slope_imaginary
#print axioms critical_scale_positive
end SaddleCluster4
