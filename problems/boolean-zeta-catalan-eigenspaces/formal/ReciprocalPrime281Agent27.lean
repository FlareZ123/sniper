namespace ReciprocalPrime281Agent27

def period : Nat := 3383871605189252635313402619428833468992000
def threshold : Nat := 75190298849483438941487135883857150207996
def negativeFirstNonconstant : Nat := 85667635574411459121858294162755277696004
def oldThreshold : Nat := 1417111253590032000

theorem threshold_below_period : threshold < period := by native_decide
theorem negative_first_above_threshold : threshold < negativeFirstNonconstant := by native_decide
theorem threshold_exact_gain : threshold + 4 = 53058853818993008380944 * oldThreshold := by native_decide
theorem period_positive : 0 < period := by native_decide

theorem conditional_range_factor_gt_quadrillion :
    1000000000000000 * oldThreshold < threshold := by native_decide

end ReciprocalPrime281Agent27
