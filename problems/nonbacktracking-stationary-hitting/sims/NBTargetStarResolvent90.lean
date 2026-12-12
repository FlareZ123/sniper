import Std

namespace NBTargetStarResolvent90

def c8 : Rat := 1156379 / 17539800
def h8 : Rat := 1 / 8 + c8
def m1 : Rat := -(6129403 / 38002900)

theorem d8_resolvent_factor :
    ((1 : Rat) / 6) / (1 + (1 : Rat) / 6) = 1 / 7 := by
  decide

theorem d8_endpoint_cross_score :
    2 * ((17 : Rat) / 52) + 7 * ((4 : Rat) / 31) = 1255 / 806 := by
  decide

theorem d8_base_score :
    2 * ((11 : Rat) / 32) + 7 * ((7 : Rat) / 54) = 689 / 432 := by
  decide

theorem d8_contraction_loss :
    (689 : Rat) / 432 - (1255 : Rat) / 806 = 6587 / 174096 := by
  decide

theorem d8_local_dual_equality :
    9 * h8 + m1 = 1255 / 806 := by
  decide

end NBTargetStarResolvent90
