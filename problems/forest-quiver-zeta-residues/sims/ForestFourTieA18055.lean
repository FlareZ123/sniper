import Std.Tactic
namespace ForestFourTieA18055

def M : Int := 1089
def A : Int := 180
def armExcess : Int := A - 121
def coreMass : Int := 121 - 2 * armExcess

theorem arm_excess_is_59 : armExcess = 59 := by
  unfold armExcess A
  omega

theorem balanced_core_mass_is_3 : coreMass = 3 := by
  unfold coreMass armExcess A
  omega

theorem x_core_exponent : coreMass - 3 * M = -3264 := by
  unfold coreMass M armExcess A
  omega

theorem y_core_exponent : coreMass - M = -1086 := by
  unfold coreMass M armExcess A
  omega

theorem x_kernel_denominator : 3 * M - coreMass = 3264 := by
  unfold coreMass M armExcess A
  omega

theorem total_kernel_denominator : 4 * M - 2 * coreMass = 4350 := by
  unfold coreMass M armExcess A
  omega

theorem maximum_prefix_cancels_uniformizer : 121 + armExcess = A := by
  unfold armExcess A
  omega

#print axioms arm_excess_is_59
#print axioms balanced_core_mass_is_3
#print axioms x_core_exponent
#print axioms y_core_exponent
#print axioms x_kernel_denominator
#print axioms total_kernel_denominator
#print axioms maximum_prefix_cancels_uniformizer
end ForestFourTieA18055
