import Std
namespace HouseMulti109
example : (23 : Rat) / 6 + 23 / 17 < 159 / 40 + 61 / 50 := by grind
example : (61 : Rat) / 50 * (23 / 6 - 1) + (61 / 50 - 1) * (23 / 6 - 23 / 17) > 4 := by grind
example : (4 : Rat) / 3 - 61 / 50 = 17 / 150 := by grind
example : (1 : Rat) - (1 / 6) * (3 / 4) = 7 / 8 := by grind
example : (1 : Rat) - 40 / 159 > 37 / 50 := by grind
example : (40 : Rat) * (17 / 150) > ((17 / 150 + 8 / 3) / (7 / 8)) + 50 / 37 := by grind

theorem impossible_mass (D B W : Rat)
    (hD : D ≤ 1 / 40)
    (_hB : 0 ≤ B)
    (hgap : 17 * B ≤ 150 * D)
    (hupper : 3 * W ≤ 3 * D + 8 * B)
    (hlower : 296 * W ≥ 259 - 350 * B) : False := by
  grind

theorem proper_saturation_clash (h : Nat) (hh : h ≥ 2) :
    h * (8*h+4) > (4*h+1) + 3*(3*h+1) := by
  have hz : 2 * (8*h+4) ≤ h*(8*h+4) := Nat.mul_le_mul_right _ hh
  omega

#print axioms impossible_mass
#print axioms proper_saturation_clash
end HouseMulti109
