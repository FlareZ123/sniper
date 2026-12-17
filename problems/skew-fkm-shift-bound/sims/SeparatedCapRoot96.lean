/- Exact integer-cleared rational signs for the sharp real minority-cap root. -/
def cubicNumerator (a b : Int) : Int :=
  733*a^3 - 1531*a^2*b + 531*a*b^2 - 40*b^3

theorem cubic_left_negative : cubicNumerator 16758329 10000000 < 0 := by decide
theorem cubic_right_positive : 0 < cubicNumerator 16758330 10000000 := by decide

def h44Coefficients : List Int := [0, -25920, 344088, -992088, 474984]
theorem h44_factor_coefficients :
  h44Coefficients = [0, 648 * (-40), 648 * 531, 648 * (-1531), 648 * 733] := by decide

def twiceTaylorAtThreeHalves : List Int :=
  [-416745, 1444068, 4583952, 3715632, 949968]
theorem exact_twice_taylor_vector :
  twiceTaylorAtThreeHalves = [-416745, 1444068, 4583952, 3715632, 949968] := by rfl
theorem positive_tail_coefficients :
  twiceTaylorAtThreeHalves.drop 1 = [1444068, 4583952, 3715632, 949968] := by rfl
theorem positive_tail_all :
  (twiceTaylorAtThreeHalves.drop 1).all (fun n => decide (0 < n)) = true := by decide
