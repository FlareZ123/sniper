import Std
namespace SniperFlowHardness43

abbrev nae3 (a b c : Bool) : Prop := ¬ (a = b ∧ b = c)
abbrev nae4 (a b c d : Bool) : Prop := ¬ (a = b ∧ b = c ∧ c = d)
abbrev bit (b : Bool) : Nat := if b then 1 else 0
abbrev exact2 (a b c d : Bool) : Prop := bit a + bit b + bit c + bit d = 2

theorem nae3_exact2 (a b c : Bool) : nae3 a b c ↔ (exact2 a b c false ∨ exact2 a b c true) := by
  cases a <;> cases b <;> cases c <;> decide

theorem nae4_split (a b c d : Bool) : nae4 a b c d ↔ ((nae3 a b false ∧ nae3 true c d) ∨ (nae3 a b true ∧ nae3 false c d)) := by
  cases a <;> cases b <;> cases c <;> cases d <;> decide

theorem exact2_complement (a b c d : Bool) : exact2 a b c d ↔ exact2 (!a) (!b) (!c) (!d) := by
  cases a <;> cases b <;> cases c <;> cases d <;> decide

#print axioms nae3_exact2
#print axioms nae4_split
#print axioms exact2_complement
end SniperFlowHardness43
