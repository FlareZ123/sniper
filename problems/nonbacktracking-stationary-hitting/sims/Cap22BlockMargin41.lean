import Std

def leftNum : Nat := 1061718613
def leftDen : Nat := 572572800
def rightNum : Nat := 56573957358957
def rightDen : Nat := 35184372088832
def combinedNum : Nat := 544911030511947174997
def combinedDen : Nat := 157387612837065523200
def targetNum : Nat := 25329182
def targetDen : Nat := 6577425
def marginNum : Nat := 1788391356580110380237243
def marginDen : Nat := 4600912086065936439705600

theorem block_sum_exact :
    (leftNum * rightDen + rightNum * leftDen) * combinedDen =
      combinedNum * leftDen * rightDen := by decide

theorem target_fraction_exact :
    4 * targetNum = 21 * 1674427 * 3 - 4172173 := by decide

theorem target_denominator_exact :
    4 * targetDen = 3 * 8769900 := by decide

theorem strict_score_margin : combinedNum * targetDen < targetNum * combinedDen := by decide

theorem margin_numerator_exact :
    225 * marginNum = targetNum * combinedDen - combinedNum * targetDen := by decide

theorem margin_denominator_exact :
    225 * marginDen = targetDen * combinedDen := by decide

theorem margin_positive : 0 < marginNum := by decide
