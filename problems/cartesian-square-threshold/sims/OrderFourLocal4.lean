import Std
namespace OrderFourLocal4

def noMono3 (a b c : Bool) : Prop := ¬ (a = b ∧ b = c)
def noMono4 (a b c d : Bool) : Prop := ¬ (a = b ∧ b = c ∧ c = d)
def bit (a : Bool) : Nat := if a then 1 else 0
def balanced (a b c d : Bool) : Prop :=
  bit a + bit b + bit c + bit d = 2

instance (a b c : Bool) : Decidable (noMono3 a b c) := by
  unfold noMono3
  infer_instance
instance (a b c d : Bool) : Decidable (noMono4 a b c d) := by
  unfold noMono4
  infer_instance
instance (a b c d : Bool) : Decidable (balanced a b c d) := by
  unfold balanced
  infer_instance

-- After choosing the mixed target orientation b != a, b' = a.
theorem type_step_forbidden :
    ∀ a a' b b' c c' d' : Bool,
      a = a' → b ≠ a → b' = a →
      noMono3 a b' c → noMono3 a' b' c' →
      balanced a' b' c' d' → noMono4 b c c' d' → False := by
  decide

theorem balanced_from_cyclic_triples :
    ∀ a b c d : Bool,
      noMono3 a b c → noMono3 b c d →
      noMono3 c d a → noMono3 d a b → balanced a b c d := by
  decide

theorem involution_type :
    ∀ a a' b' : Bool, a ≠ b' → a' ≠ b' → a = a' := by
  decide

def antiPattern (a b : Bool) (i : Fin 4) : Bool :=
  if i.val = 0 then a else if i.val = 1 then b
  else if i.val = 2 then !a else !b

-- Two anti-opposite patterns on C4 cannot avoid the two-lift sums.
theorem anti_square_sumset :
    ∀ a b c d : Bool, ∃ i j : Fin 4,
      antiPattern a b i = true ∧ antiPattern a b j = true ∧
      antiPattern c d (i+j) = true := by
  decide

theorem swapped_products :
    ∀ a b c : Bool, b ≠ c → a ≠ b → a ≠ c → False := by
  decide

#print axioms type_step_forbidden
#print axioms balanced_from_cyclic_triples
#print axioms involution_type
#print axioms anti_square_sumset
#print axioms swapped_products
end OrderFourLocal4
