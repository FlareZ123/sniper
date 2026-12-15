import Std
namespace QubitQ4Witness3
def c : Rat := 98 / 117
def deltaSq : Rat := 4085 / 13689
def S : Rat := 49685 / 93548
def C : Rat := 1209 / 3598
def H : Rat := 4888210625 / 52507369824
def I : Rat := 18007635 / 51782416
def K : Rat := 1002339 / 25891208
def A0 : Rat := 20603 / 70161
def E1 : Rat := A0 + deltaSq * (K - I^2 / H)
def jCoeff : Rat := -I / H
theorem delta_sq_exact : 1 - c^2 = deltaSq := by unfold c deltaSq; grind
theorem H_positive : 0 < H := by unfold H; grind
theorem E1_exact : E1 = -(4750213663583 / 57617573270985) := by
  unfold E1 A0 deltaSq K I H
  grind
theorem E1_negative : E1 < 0 := by rw [E1_exact]; grind
theorem j_coefficient_exact : jCoeff = -(3651948378 / 977642125) := by
  unfold jCoeff I H
  grind
#print axioms delta_sq_exact
#print axioms H_positive
#print axioms E1_exact
#print axioms E1_negative
#print axioms j_coefficient_exact
end QubitQ4Witness3
