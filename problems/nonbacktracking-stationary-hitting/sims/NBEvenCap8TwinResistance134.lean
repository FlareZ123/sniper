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

end NBEvenCap8TwinResistance134
