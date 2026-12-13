import Std

namespace SchneiderSpectral27

/-- Integer-scaled versions of upper/lower spectral-boundary area
    polynomial and the resulting brightness and volume numerators.
    For t=T/D (D>0), the common normalization for a,v is 17 D^4. -/
def upper (T D : Int) : Int :=
  17*D*D*D*D - 60*T*D*D*D - 90*T*T*D*D + 324*T*T*T*D + 81*T*T*T*T

def brightNum (T D : Int) : Int :=
  17*D*D*D*D - 90*T*T*D*D + 81*T*T*T*T

def volNum (T D : Int) : Int :=
  17*D*D*D*D - 150*T*T*D*D + 405*T*T*T*T

theorem even_area (T D : Int) : upper T D + upper (-T) D = 2*brightNum T D := by
  unfold upper brightNum
  grind

theorem weighted_area (T D : Int) :
    (D+T)*upper T D + (D-T)*upper (-T) D = 2*D*volNum T D := by
  unfold upper volNum
  grind

/-- Direct polynomial representation from the eigenvalue-gap integral.
    The geometric upper area is proportional to
    2 a^2 b^2 - b^4, with a=3(1+t)/2, b=(1-3t)/2.
    Multiplying by the common denominator yields this identity. -/
theorem gap_integral (T D : Int) :
    2*(3*(D+T))*(3*(D+T))*(D-3*T)*(D-3*T)
      -(D-3*T)*(D-3*T)*(D-3*T)*(D-3*T) = upper T D := by
  unfold upper
  grind

theorem exact_brightness_numerator : brightNum 1 10 = 161081 := by decide
theorem exact_volume_numerator : volNum 1 10 = 155405 := by decide

/-- With delta^2=1892/161081 the planar ratio v2=1-3 delta^2
    is exactly v5/a5, expressed without division. -/
theorem matching_factor : 161081 - 3*1892 = 155405 := by decide
theorem planar_parameter_admissible : 0 < (1892 : Int) ∧ 9*1892 < 161081 := by decide
theorem exact_ratios_ordered : 0 < volNum 1 10 ∧ volNum 1 10 < brightNum 1 10 ∧ brightNum 1 10 < 17*10^4 := by decide

#print axioms even_area
#print axioms weighted_area
#print axioms gap_integral
#print axioms exact_brightness_numerator
#print axioms exact_volume_numerator
#print axioms matching_factor
#print axioms planar_parameter_admissible
#print axioms exact_ratios_ordered

end SchneiderSpectral27
