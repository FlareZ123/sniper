import Std

namespace FirstPairCurvature69

def scale : Int := 10000000000
def lower : Int := 5857864376
def upper : Int := 5857864377

def curvatureNumerator (n : Int) : Int :=
  n*n - 4*n*scale + 2*scale*scale

/-- Exact integer certificate: the curvature polynomial is positive at
    0.5857864376 and negative at 0.5857864377. -/
theorem lower_curvature_positive : curvatureNumerator lower > 0 := by decide

theorem upper_curvature_negative : curvatureNumerator upper < 0 := by decide

theorem interval_inside_unit : 0 < lower ∧ lower < upper ∧ upper < scale := by decide

end FirstPairCurvature69
