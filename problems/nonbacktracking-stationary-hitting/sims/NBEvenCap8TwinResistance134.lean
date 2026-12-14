import Std

namespace NBEvenCap8TwinResistance134

def d8TwinFloor : Rat := 2 / 9
def d8NonTwinFloor : Rat := 9 / 40
def d8MaxDefectFloor : Rat := 15 / 64
def d8BaseEnergy : Rat := 9 / 32
def d8PerturbedEnergy : Rat := 5 / 18
def d8TerminalDrop : Rat := 1 / 4
def d8K1Gap : Rat := 1 / 360
def d8K7Gap : Rat := 7 / 576
def d8Reserve (w : Rat) : Rat := (w - 2 / 9) * (1 - w)

def c1Lower : Rat := 7 / 30
def c1Upper : Rat := 2 / 3
def c2Lower : Rat := 13 / 56
def c2Upper : Rat := 1 / 2
def c3Lower : Rat := 3 / 13
def c3Upper : Rat := 2 / 5
def fourCutUniformReserve : Rat := 10 / 1521

theorem d8_base_energy : d8BaseEnergy = 9 / 32 := by decide +kernel
theorem d8_perturbed_energy : d8PerturbedEnergy = 5 / 18 := by decide +kernel
theorem d8_rayleigh_quotient_k1 :
    d8TerminalDrop * d8TerminalDrop / d8PerturbedEnergy = d8NonTwinFloor := by
  decide +kernel
theorem d8_rayleigh_quotient_k7 :
    (1 / 4 : Rat) * (1 / 4) / (4 / 15) = d8MaxDefectFloor := by
  decide +kernel
theorem d8_twin_rayleigh_quotient :
    d8TerminalDrop * d8TerminalDrop / d8BaseEnergy = d8TwinFloor := by
  decide +kernel
theorem d8_k1_strict_gap : d8NonTwinFloor - d8TwinFloor = d8K1Gap := by decide +kernel
theorem d8_k7_strict_gap : d8MaxDefectFloor - d8TwinFloor = d8K7Gap := by decide +kernel
theorem d8_non_twin_strict : d8TwinFloor < d8NonTwinFloor := by decide +kernel
theorem d8_max_defect_strict : d8TwinFloor < d8MaxDefectFloor := by decide +kernel

theorem d8_cut_six_k1_forest_contribution :
    d8NonTwinFloor * (1 / 2 - 2 / 6) = 3 / 80 := by decide +kernel
theorem d8_cut_eight_k1_forest_contribution :
    d8NonTwinFloor * (1 / 2 - 2 / 8) = 9 / 160 := by decide +kernel
theorem d8_cut_six_k7_forest_contribution :
    d8MaxDefectFloor * (1 / 2 - 2 / 6) = 5 / 128 := by decide +kernel
theorem d8_cut_eight_k7_forest_contribution :
    d8MaxDefectFloor * (1 / 2 - 2 / 8) = 15 / 256 := by decide +kernel

theorem c1_lower_reserve : d8Reserve c1Lower = 23 / 2700 := by decide +kernel
theorem c1_upper_reserve : d8Reserve c1Upper = 4 / 27 := by decide +kernel
theorem c2_lower_reserve : d8Reserve c2Lower = 215 / 28224 := by decide +kernel
theorem c2_upper_reserve : d8Reserve c2Upper = 5 / 36 := by decide +kernel
theorem c3_lower_reserve : d8Reserve c3Lower = 10 / 1521 := by decide +kernel
theorem c3_upper_reserve : d8Reserve c3Upper = 8 / 75 := by decide +kernel
theorem c1_uniform_floor : fourCutUniformReserve <= d8Reserve c1Lower := by decide +kernel
theorem c2_uniform_floor : fourCutUniformReserve <= d8Reserve c2Lower := by decide +kernel
theorem c3_uniform_floor : fourCutUniformReserve <= d8Reserve c3Lower := by decide +kernel


def c0ExampleResistance : Rat := 161 / 396
def c0ExampleReserve : Rat := 17155 / 156816
def c0ExampleCutLeverageSum : Rat := 161 / 99

theorem c0_example_resistance_value : c0ExampleResistance = 161 / 396 := by decide +kernel
theorem c0_example_reserve_value :
    d8Reserve c0ExampleResistance = c0ExampleReserve := by decide +kernel
theorem c0_example_cut_leverage_sum :
    4 * c0ExampleResistance = c0ExampleCutLeverageSum := by decide +kernel
theorem c0_example_bond_sum_exceeds_one :
    1 < c0ExampleCutLeverageSum := by decide +kernel


def c0X : Rat := 161 / 792
def c0Y : Rat := 73 / 792
def c0Z : Rat := 9 / 88
def c0T : Rat := 1 / 8

theorem c0_kcl_source : 9 * c0X - 2 * c0Z - 5 * c0T = 1 := by decide +kernel
theorem c0_kcl_mate : 9 * c0Y - 2 * c0Z - 5 * c0T = 0 := by decide +kernel
theorem c0_kcl_other_ports : 9 * c0Z - c0X - c0Y - 5 * c0T = 0 := by decide +kernel
theorem c0_kcl_core : 4 * c0T - c0X - c0Y - 2 * c0Z = 0 := by decide +kernel
theorem c0_voltage_drop : 2 * c0X = c0ExampleResistance := by decide +kernel

theorem d8_four_cut_shore_size_obstruction :
    forall m : Fin 9, 0 < m.val -> 8 * m.val - 4 > m.val * (m.val - 1) := by
  decide +kernel


def d8QRefinedFloor : Rat := 11 / 46
def d8QRefinedGap : Rat := 7 / 414
def d8QRefinedReserve : Rat := 245 / 19044

theorem d8_q_refined_resistance : 2 / (9 - 49 / 77) = d8QRefinedFloor := by decide +kernel
theorem d8_q_refined_gap : d8QRefinedFloor - d8TwinFloor = d8QRefinedGap := by decide +kernel
theorem d8_q_refined_stronger : d8MaxDefectFloor < d8QRefinedFloor := by decide +kernel
theorem d8_q_refined_reserve : d8Reserve d8QRefinedFloor = d8QRefinedReserve := by decide +kernel
theorem d8_q_refined_upper_endpoint : d8Reserve (3 / 4) = 19 / 144 := by decide +kernel
theorem d8_q_refined_reserve_minimum :
    d8QRefinedReserve <= d8Reserve (3 / 4) := by decide +kernel


def c0NineteenX : Rat := 1339 / 3266
def c0NineteenY : Rat := 971 / 3266
def c0NineteenZ : Rat := 1013 / 3266
def c0NineteenT : Rat := 1084 / 3266
def c0NineteenB : Rat := 374 / 3266
def c0NineteenR : Rat := 322 / 3266
def c0NineteenS : Rat := 535 / 6532
def c0NineteenReserve : Rat := 10635113 / 96000804

theorem c0_nineteen_kcl_source :
    8 * c0NineteenX - 2 * c0NineteenZ - 5 * c0NineteenT = 1 := by decide +kernel
theorem c0_nineteen_kcl_a0 :
    8 * c0NineteenY - 2 * c0NineteenZ - 5 * c0NineteenT - c0NineteenR = 0 := by decide +kernel
theorem c0_nineteen_kcl_p :
    8 * c0NineteenZ - c0NineteenX - c0NineteenY - 5 * c0NineteenT - c0NineteenB = 0 := by decide +kernel
theorem c0_nineteen_kcl_center :
    4 * c0NineteenT - c0NineteenX - c0NineteenY - 2 * c0NineteenZ = 0 := by decide +kernel
theorem c0_nineteen_kcl_b :
    7 * c0NineteenB - 6 * c0NineteenS - c0NineteenZ = 0 := by decide +kernel
theorem c0_nineteen_kcl_r :
    8 * c0NineteenR - 6 * c0NineteenS - c0NineteenY = 0 := by decide +kernel
theorem c0_nineteen_kcl_w :
    4 * c0NineteenS - 2 * c0NineteenB - c0NineteenR = 0 := by decide +kernel
theorem c0_nineteen_resistance :
    c0NineteenX = 1339 / 3266 := by decide +kernel
theorem c0_nineteen_reserve :
    d8Reserve c0NineteenX = c0NineteenReserve := by decide +kernel

#print axioms c0_nineteen_kcl_source
#print axioms c0_nineteen_kcl_a0
#print axioms c0_nineteen_kcl_p
#print axioms c0_nineteen_kcl_center
#print axioms c0_nineteen_kcl_b
#print axioms c0_nineteen_kcl_r
#print axioms c0_nineteen_kcl_w
#print axioms c0_nineteen_resistance
#print axioms c0_nineteen_reserve
#print axioms d8_q_refined_resistance
#print axioms d8_q_refined_gap
#print axioms d8_q_refined_stronger
#print axioms d8_q_refined_reserve
#print axioms d8_q_refined_upper_endpoint
#print axioms d8_q_refined_reserve_minimum
#print axioms c0_kcl_source
#print axioms c0_kcl_mate
#print axioms c0_kcl_other_ports
#print axioms c0_kcl_core
#print axioms c0_voltage_drop
#print axioms d8_four_cut_shore_size_obstruction
#print axioms c0_example_resistance_value
#print axioms c0_example_reserve_value
#print axioms c0_example_cut_leverage_sum
#print axioms c0_example_bond_sum_exceeds_one
#print axioms d8_base_energy
#print axioms d8_perturbed_energy
#print axioms d8_rayleigh_quotient_k1
#print axioms d8_rayleigh_quotient_k7
#print axioms d8_twin_rayleigh_quotient
#print axioms d8_k1_strict_gap
#print axioms d8_k7_strict_gap
#print axioms d8_non_twin_strict
#print axioms d8_max_defect_strict
#print axioms d8_cut_six_k1_forest_contribution
#print axioms d8_cut_eight_k1_forest_contribution
#print axioms d8_cut_six_k7_forest_contribution
#print axioms d8_cut_eight_k7_forest_contribution
#print axioms c1_lower_reserve
#print axioms c1_upper_reserve
#print axioms c2_lower_reserve
#print axioms c2_upper_reserve
#print axioms c3_lower_reserve
#print axioms c3_upper_reserve
#print axioms c1_uniform_floor
#print axioms c2_uniform_floor
#print axioms c3_uniform_floor

end NBEvenCap8TwinResistance134
