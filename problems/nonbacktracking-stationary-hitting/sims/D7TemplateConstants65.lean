import Lean

/-!
Exact arithmetic for the degree-seven hub/cap candidate in the
nonbacktracking stationary-hitting entrance-template problem.

The cap calculation is symmetry-reduced on K_8 with one external stub at
vertex 0. For a fixed target leaf, the other six leaves have equal
potential. The base root-leaf / leaf-leaf conductances are 56/41 and 7/5;
after the target-star increment they are 8/7 and 7/6. The resulting root
currents are recorded below and checked exactly.
-/

namespace D7TemplateConstants65

def A7 : Rat := 317829 / 333976
def rho7 : Rat := 13127871 / 95851112
def lambda7 : Rat := 13806045 / 95851112

def cRootLeaf : Rat := 56 / 41
def cLeafLeaf : Rat := 7 / 5
def cRootLeafPlus : Rat := 8 / 7
def cLeafLeafPlus : Rat := 7 / 6

def baseRootPotential : Rat :=
  1 / (cRootLeaf + 6 * cRootLeaf * cLeafLeaf / (cRootLeaf + cLeafLeaf))

def baseDirectCurrent : Rat := cRootLeaf * baseRootPotential
def baseSideCurrent : Rat :=
  cRootLeaf * cLeafLeaf / (cRootLeaf + cLeafLeaf) * baseRootPotential

def plusRootPotential : Rat :=
  1 / (cRootLeafPlus +
    6 * cRootLeaf * cLeafLeafPlus / (cRootLeaf + cLeafLeafPlus))

def plusDirectCurrent : Rat := cRootLeafPlus * plusRootPotential
def plusSideCurrent : Rat :=
  cRootLeaf * cLeafLeafPlus / (cRootLeaf + cLeafLeafPlus) * plusRootPotential

def capCross : Rat :=
  baseDirectCurrent * plusDirectCurrent +
    12 * baseSideCurrent * plusSideCurrent

def capEnergy : Rat := 1 + 7 * capCross - 9 / 8

theorem d7_hub_equality : rho7 + 5 * lambda7 = 6 / 7 := by decide

theorem d7_cap_dual_equality : 8 * rho7 - lambda7 = A7 := by decide

theorem d7_scaled_rho : 7 * rho7 = 13127871 / 13693016 := by decide

theorem d7_cap_cross_exact : capCross = 44947 / 292229 := by decide

theorem d7_cap_energy_exact : capEnergy = A7 := by decide

theorem d7_A_positive : 0 < A7 := by decide

end D7TemplateConstants65
