import Std

namespace FourGap1

/-- The arithmetic restriction from a varying two-free ABC slab. -/
theorem pair16 {a b : Nat} (ha : 3 ≤ a) (hb : 3 ≤ b)
    (oa : a % 2 = 1) (ob : b % 2 = 1) (hne : a ≠ b)
    (h : a * b ≤ 16) : (a = 3 ∧ b = 5) ∨ (a = 5 ∧ b = 3) := by
  have ha3 : a * 3 ≤ a * b := Nat.mul_le_mul_left a hb
  have hb3 : 3 * b ≤ a * b := Nat.mul_le_mul_right b ha
  omega

/-- Two distinct alien pairs with the same anchor cannot both fit. -/
theorem twoPairs16 {a b c : Nat} (ha : 3 ≤ a) (hb : 3 ≤ b) (hc : 3 ≤ c)
    (oa : a % 2 = 1) (ob : b % 2 = 1) (oc : c % 2 = 1)
    (hab : a ≠ b) (hac : a ≠ c) (hbc : b ≠ c)
    (pab : a*b ≤ 16) (pac : a*c ≤ 16) : False := by
  have h1 := pair16 ha hb oa ob hab pab
  have h2 := pair16 ha hc oa oc hac pac
  omega

/-- The exceptional Y pair and foreign W direction force a forbidden coatom digit. -/
theorem foreignW {a y b f : Nat}
    (ha : 3 ≤ a) (hy : 3 ≤ y) (hb : 3 ≤ b) (hf : 3 ≤ f)
    (oa : a % 2 = 1) (oy : y % 2 = 1) (ob : b % 2 = 1) (of_ : f % 2 = 1)
    (hay : a ≠ y) (hab : a ≠ b) (hyb : y ≠ b)
    (haf : a ≠ f) (hyf : y ≠ f) (hbf : b ≠ f) (hf9 : f ≠ 9)
    (small : a*y ≤ 16) (b8 : b ≤ 8) (coatom : a*f ≤ 32) : False := by
  have hp := pair16 ha hy oa oy hay small
  have hb7 : b = 7 := by omega
  have hf11 : 11 ≤ f := by omega
  have hlow : 3 * f ≤ a * f := Nat.mul_le_mul_right f ha
  omega

#print axioms pair16
#print axioms twoPairs16
#print axioms foreignW

end FourGap1
