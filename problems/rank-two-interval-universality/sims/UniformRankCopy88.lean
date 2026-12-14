import Lean

/-! Core scalar implications used by uniform-width approximation reduction.
The manuscript proves the construction, general rank anchor and complexity.
These lemmas verify the nonzero-denominator ratio and scale comparison gates. -/
namespace UniformRankCopy88

theorem ratio_order_cycle (a b c d t s : Rat)
    (hb : 0 < b) (hd : 0 < d)
    (h1 : a-t*b ≤ 0) (h2 : 0 ≤ c-t*d)
    (h3 : c-s*d ≤ 0) (h4 : 0 ≤ a-s*b) :
    a*d=c*b := by
  have p1 := Rat.mul_le_mul_of_nonneg_right (show a ≤ t*b by grind) (Rat.le_of_lt hd)
  have p2 := Rat.mul_le_mul_of_nonneg_right (show t*d ≤ c by grind) (Rat.le_of_lt hb)
  have p3 := Rat.mul_le_mul_of_nonneg_right (show c ≤ s*d by grind) (Rat.le_of_lt hb)
  have p4 := Rat.mul_le_mul_of_nonneg_right (show s*b ≤ a by grind) (Rat.le_of_lt hd)
  grind

theorem scale_comparisons (lam x y k : Rat)
    (hlam : 0 < lam) (hk : 0 < k)
    (h1 : x ≤ k) (h2 : k ≤ lam*x)
    (h3 : lam*y ≤ k) (h4 : k ≤ y) : lam=1 := by
  have hp := Rat.le_of_lt hlam
  have p1 := Rat.mul_le_mul_of_nonneg_left h1 hp
  have p2 := Rat.mul_le_mul_of_nonneg_left h4 hp
  have l1 : 1*k ≤ lam*k := by grind
  have l2 : lam*k ≤ 1*k := by grind
  have l1' : k*1 ≤ k*lam := by grind
  have l2' : k*lam ≤ k*1 := by grind
  exact Rat.le_antisymm (Rat.le_of_mul_le_mul_left l2' hk) (Rat.le_of_mul_le_mul_left l1' hk)

-- Cross multiplication provides the shared scale for every coordinate.
theorem common_scale (a b c d lam : Rat)
    (hb : 0 < b) (h1 : a*d=c*b) (h2 : d=lam*b) : c=lam*a := by
  have h : b*c=b*(lam*a) := by grind
  have hp : b*c ≤ b*(lam*a) := by grind
  have hq : b*(lam*a) ≤ b*c := by grind
  exact Rat.le_antisymm (Rat.le_of_mul_le_mul_left hp hb) (Rat.le_of_mul_le_mul_left hq hb)

-- A positive-width interval pair encodes one equality once copies agree.
theorem paired_observation (x y v : Rat) (h : x=y)
    (lo : v ≤ x) (hi : y ≤ v) : x=v := by grind

#print axioms ratio_order_cycle
#print axioms scale_comparisons
#print axioms common_scale
#print axioms paired_observation
end UniformRankCopy88
