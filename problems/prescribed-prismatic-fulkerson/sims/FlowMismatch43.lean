import Std
namespace SniperFlowMismatch43
abbrev bit (b : Bool) : Nat := if b then 1 else 0
abbrev nae3 (a b c : Bool) : Prop := ¬ (a = b ∧ b = c)
abbrev nae5 (a b c g h : Bool) : Prop := ¬ (a = b ∧ b = c ∧ c = g ∧ g = h)
abbrev chain (a b c g h z t : Bool) : Prop := nae3 a b z ∧ nae3 (!z) c t ∧ nae3 (!t) g h

theorem nae5_chain (a b c g h : Bool) : nae5 a b c g h ↔
    (chain a b c g h false false ∨ chain a b c g h false true ∨
     chain a b c g h true false ∨ chain a b c g h true true) := by
  cases a <;> cases b <;> cases c <;> cases g <;> cases h <;> decide

theorem gate_balanced (g h : Bool) : bit g + bit g + bit h + bit h = 2 ↔ g ≠ h := by
  cases g <;> cases h <;> decide

theorem gate_pure (g h : Bool) : (bit g + bit g + bit h + bit h = 0 ∨ bit g + bit g + bit h + bit h = 4) ↔ g = h := by
  cases g <;> cases h <;> decide

theorem taut_e2 (g h : Bool) : bit g + bit (!g) + bit h + bit (!h) = 2 := by
  cases g <;> cases h <;> decide

#print axioms nae5_chain
#print axioms gate_balanced
#print axioms gate_pure
#print axioms taut_e2
end SniperFlowMismatch43
