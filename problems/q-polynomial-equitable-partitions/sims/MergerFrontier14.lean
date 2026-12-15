import Std
namespace MergerFrontier14

theorem foreignPair16 : ∀ a b : Fin 17,
    a.val ≥ 3 → b.val ≥ 3 → a.val % 2 = 1 → b.val % 2 = 1 →
    a.val ≠ b.val → a.val*b.val ≤ 16 →
    (a.val = 3 ∧ b.val = 5) ∨ (a.val = 5 ∧ b.val = 3) := by decide

theorem noThreeForeign (a b c : Nat) (ha : 3 ≤ a) (hb : 3 ≤ b) (hc : 3 ≤ c) :
    ¬ a*b*c ≤ 16 := by
  have h1 : 9 ≤ a*b := Nat.mul_le_mul ha hb
  have h2 : 27 ≤ a*b*c := Nat.mul_le_mul h1 hc
  omega

theorem noTwoTriples (a b c : Nat) (ha : 3 ≤ a) (hb : 3 ≤ b)
    (hc : 1 ≤ c) : ¬ a+b+c ≤ 6 := by omega

-- Outside R union J there is one vertex, so a private triple avoiding J
-- cannot meet R in at most one vertex.
theorem impossiblePrivateTriple (inR outsideR : Nat)
    (hR : inR ≤ 1) (hout : outsideR ≤ 1) : ¬ 3 ≤ inR+outsideR := by omega

theorem digit13 (a b : Int) (ha : -8 ≤ a ∧ a ≤ 8) (hb : -5 ≤ b ∧ b ≤ 5) :
    -13 ≤ a-b ∧ a-b ≤ 13 := by omega

theorem digit14 (a b : Int) (ha : -8 ≤ a ∧ a ≤ 8) (hb : -6 ≤ b ∧ b ≤ 6) :
    -14 ≤ a-b ∧ a-b ≤ 14 := by omega

#print axioms foreignPair16
#print axioms noThreeForeign
#print axioms noTwoTriples
#print axioms impossiblePrivateTriple
#print axioms digit13
#print axioms digit14
end MergerFrontier14
