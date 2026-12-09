import Std

namespace DoubleShave36

-- A98's tangent polygon and the later one-end parameter point reported by A73.
def H : Rat := 5671 / 20000
def h : Rat := 549 / 2000
def alpha : Rat := 43 / 500
def h36 : Rat := 277 / 1000

def height (i : Nat) : Rat := H + (1 / 2 - H) * (i : Rat) / 16
def lineAtQuarter (i : Nat) : Rat := height i * (1 - 1 / 4) + (1 / 4) / (4 * height i)
def lineValues : List Rat := (List.range 17).map lineAtQuarter
def reflectedLineAtQuarter (i : Nat) : Rat :=
    height i * (1 - 3 / 4) + (3 / 4) / (4 * height i)
def reflectedLineValues : List Rat := (List.range 17).map reflectedLineAtQuarter

def h1 : Rat := height 1
def firstKnot : Rat := 4 * H * h1 / (1 + 4 * H * h1)
def baseQuarter : Rat := lineAtQuarter 0

def newSlope : Rat := 1 / (4 * H) - H + (H - h) / alpha
def newLine (x : Rat) : Rat := h + newSlope * x

def pairThreshold : Rat := (2 * h + baseQuarter) / 3
def oneEndRightThreshold : Rat := (2 * H + baseQuarter) / 3
def a36LeftThreshold : Rat := (2 * h36 + baseQuarter) / 3
def a36RightThreshold : Rat := (2 * H + baseQuarter) / 3
def pairNorm : Rat := 2 / 3
def rightEndpointFloor : Rat := (1 - baseQuarter) / 2
def doubleAreaSaving : Rat := (H - h) * alpha

theorem first_tangent_active : (1 : Rat) / 4 < firstKnot := by decide +kernel

theorem first_line_is_minimum : forall v, v ∈ lineValues -> baseQuarter <= v := by decide +kernel

theorem reflected_lines_above_first : forall v, v ∈ reflectedLineValues -> baseQuarter <= v := by decide +kernel

theorem base_quarter_exact : baseQuarter = 196480723 / 453680000 := by decide +kernel

theorem new_lines_do_not_cut_quarter :
    baseQuarter < newLine (1 / 4) ∧ baseQuarter < newLine (3 / 4) := by decide +kernel

theorem double_shaved_roof_quarter :
    min baseQuarter (min (newLine (1 / 4)) (newLine (3 / 4))) = baseQuarter := by decide +kernel

theorem pair_threshold_exact : pairThreshold = 445551043 / 1361040000 := by decide +kernel

theorem right_endpoint_floor_exact :
    rightEndpointFloor = 257199277 / 907360000 := by decide +kernel

theorem untouched_endpoint_margin_exact :
    H - rightEndpointFloor = 82651 / 907360000 := by decide +kernel

theorem double_area_saving_exact : doubleAreaSaving = 7783 / 10000000 := by decide +kernel

theorem one_end_other_threshold_exact :
    oneEndRightThreshold = 151254217 / 453680000 := by decide +kernel

theorem one_end_thresholds_straddle_third :
    pairThreshold < 1 / 3 ∧ 1 / 3 < oneEndRightThreshold := by decide +kernel

theorem one_end_pair_test_still_fails :
    pairThreshold + oneEndRightThreshold < pairNorm := by decide +kernel

theorem a36_one_end_thresholds_straddle_third :
    a36LeftThreshold < 1 / 3 ∧ 1 / 3 < a36RightThreshold := by decide +kernel

theorem a36_one_end_pair_test_fails :
    a36LeftThreshold + a36RightThreshold < pairNorm := by decide +kernel

theorem pair_gap_exact :
    pairNorm - 2 * pairThreshold = 8128957 / 680520000 := by decide +kernel

theorem pair_squared_gap_exact :
    pairNorm ^ 2 - (2 * pairThreshold) ^ 2 =
    2436603493870717 / 154369156800000000 := by decide +kernel

theorem pair_test_fails : 2 * pairThreshold < pairNorm := by decide +kernel

-- The three interval lengths are 1/4, 1/2, 1/4. The bridge kernels for
-- T=(0,1/4,3/4), S=(1/4,3/4,1) and the unit-energy zigzag derivative are:
-- k_T=(2/3,-1/3,0), k_S=(0,1/3,-2/3), f'=(1,-1,1).
def leftDeviation : Rat :=
    (1 / 4) * (2 / 3) * 1 + (1 / 2) * (-1 / 3) * (-1) + (1 / 4) * 0 * 1
def rightDeviation : Rat :=
    (1 / 4) * 0 * 1 + (1 / 2) * (1 / 3) * (-1) + (1 / 4) * (-2 / 3) * 1
def derivativeEnergy : Rat :=
    (1 / 4) * 1 ^ 2 + (1 / 2) * (-1) ^ 2 + (1 / 4) * 1 ^ 2
def bridgeDifferenceNormSq : Rat :=
    (1 / 4) * (2 / 3 - 0) ^ 2 +
    (1 / 2) * (-1 / 3 - 1 / 3) ^ 2 +
    (1 / 4) * (0 - (-2 / 3)) ^ 2

theorem left_deviation_exact : leftDeviation = 1 / 3 := by decide +kernel
theorem right_deviation_exact : rightDeviation = -(1 / 3) := by decide +kernel
theorem zigzag_has_unit_energy : derivativeEnergy = 1 := by decide +kernel
theorem bridge_difference_norm_exact : bridgeDifferenceNormSq = 4 / 9 := by decide +kernel

#print axioms first_tangent_active
#print axioms first_line_is_minimum
#print axioms reflected_lines_above_first
#print axioms base_quarter_exact
#print axioms new_lines_do_not_cut_quarter
#print axioms double_shaved_roof_quarter
#print axioms pair_threshold_exact
#print axioms right_endpoint_floor_exact
#print axioms untouched_endpoint_margin_exact
#print axioms double_area_saving_exact
#print axioms one_end_other_threshold_exact
#print axioms one_end_thresholds_straddle_third
#print axioms one_end_pair_test_still_fails
#print axioms a36_one_end_thresholds_straddle_third
#print axioms a36_one_end_pair_test_fails
#print axioms pair_gap_exact
#print axioms pair_squared_gap_exact
#print axioms pair_test_fails
#print axioms left_deviation_exact
#print axioms right_deviation_exact
#print axioms zigzag_has_unit_energy
#print axioms bridge_difference_norm_exact

end DoubleShave36
#print axioms right_floor247_exact
#print axioms right_endpoint_drop_exact
