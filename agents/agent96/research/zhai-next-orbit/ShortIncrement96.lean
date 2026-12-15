import Std

namespace ShortIncrement96

-- All budget inequalities are expressed in units of one sixth.
-- These are scalar algebra checks, not a formalization of the downset theorem.

theorem lower_branch (l r : Rat) (hl : 0 ≤ l) (hr : l ≤ r) :
    l*l ≤ 4*r*l-3*l*l := by
  have h := Rat.mul_le_mul_of_nonneg_left hr hl
  grind

theorem upper_branch (l r : Rat) (hr : r ≤ l) (hl : l ≤ 1) :
    l*l ≤ 4*(1+r)*l-3*l*l-4*r := by
  have h : 0 ≤ (1-l)*(l-r) := Rat.mul_nonneg (by grind) (by grind)
  grind

theorem pairing (l f : Rat) (h : l*l ≤ f) :
    2*l ≤ 1+f := by
  by_cases hl : l ≤ 1
  · have hh : 0 ≤ (1-l)*(1-l) := Rat.mul_nonneg (by grind) (by grind)
    grind
  · have hh : 0 ≤ (l-1)*(l-1) := Rat.mul_nonneg (by grind) (by grind)
    grind

theorem partial_pair_slack (l h : Rat) (hl : 0 ≤ l) (hh : 0 ≤ h)
    :
    (1:Rat)/2 ≤ (1-l)*(1-l)+h*h+2*(l-min l h) := by
  by_cases hle : l ≤ h
  · have hsq : l*l ≤ h*h := by
      have hm := Rat.mul_le_mul_of_nonneg_left hle hl
      have hn := Rat.mul_le_mul_of_nonneg_left hle hh
      grind
    by_cases h2 : l ≤ 1/2
    · have hpos : 0 ≤ (1/2-l)*(1/2-l) := Rat.mul_nonneg (by grind) (by grind)
      grind
    · have hpos : 0 ≤ (l-1/2)*(l-1/2) := Rat.mul_nonneg (by grind) (by grind)
      grind
  · have hsq : (1-l)*(1-l)+2*(l-h) ≥ (1-h)*(1-h) := by
      have hp : 0 ≤ (l-h)*(l+h) := Rat.mul_nonneg (by grind) (by grind)
      grind
    by_cases h2 : h ≤ 1/2
    · have hpos : 0 ≤ (1/2-h)*(1/2-h) := Rat.mul_nonneg (by grind) (by grind)
      grind
    · have hpos : 0 ≤ (h-1/2)*(h-1/2) := Rat.mul_nonneg (by grind) (by grind)
      grind

end ShortIncrement96
