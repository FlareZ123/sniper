import Std

namespace UltraDetect

/-- Twice the signed-square statistic, with centered rational deviations. -/
def defect (x : Rat) : Rat := if x < 0 then -(x*x) else 2*x*x

theorem nonneg_and_zero_iff (a b c : Rat)
    (hab : a ≤ b) (hbc : b ≤ c) (hs : a+b+c=0) :
    0 ≤ defect a + defect b + defect c ∧
    (defect a + defect b + defect c = 0 ↔ b=c) := by
  have ha : a ≤ 0 := by grind
  have hc : 0 ≤ c := by grind
  by_cases haz : a = 0
  · have hbz : b=0 := by grind
    have hcz : c=0 := by grind
    simp [defect, haz, hbz, hcz] <;> grind
  · have han : a < 0 := by grind
    by_cases hbn : b < 0
    · have hcb : ¬ c < 0 := by grind
      simp [defect, han, hbn, hcb]
      have hp : 0 < -a := by grind
      have hq : 0 < -b := by grind
      have h1 : 0 < (-a)*(-a) := Rat.mul_pos hp hp
      have h2 : 0 < (-b)*(-b) := Rat.mul_pos hq hq
      have h3 : 0 < (-a)*(-b) := Rat.mul_pos hp hq
      have he : -(a*a) + -(b*b) + 2*c*c = (-a)*(-a) + 4*((-a)*(-b)) + (-b)*(-b) := by grind
      have hpos : 0 < -(a*a) + -(b*b) + 2*c*c := by grind
      grind
    · have hcb : ¬ c < 0 := by grind
      simp [defect, han, hbn, hcb]
      have he : -(a*a) + 2*b*b + 2*c*c = (b-c)*(b-c) := by grind
      have hn : 0 ≤ (b-c)*(b-c) := by
        have h : 0 ≤ c-b := by grind
        have hp : 0 ≤ (c-b)*(c-b) := Rat.mul_nonneg h h
        grind
      constructor
      · rw [he]; exact hn
      · rw [he]
        constructor
        · intro hz
          have hh : b-c=0 := by grind
          grind
        · intro h; grind

#print axioms nonneg_and_zero_iff
end UltraDetect
