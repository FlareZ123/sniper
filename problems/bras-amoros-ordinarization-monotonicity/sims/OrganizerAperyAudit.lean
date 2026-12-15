import OrdinarizationAperySeven138

namespace OrganizerAperyAudit

open OrdinarizationAperySeven138

-- Explicit expected propositions, with the closure predicates expanded.
example : ∀ (g a w : Nat) (A : Nat → Prop),
    (A a ∧ (∀ x, A x → x + a ≤ g → A (x + a))) → A w →
    ∀ k : Nat, w + k * a ≤ g → A (w + k * a) := @chain_mem
example : ∀ g a z : Nat, a ≤ g → z + a > g → g - a < z :=
  @terminal_endpoint_lower_bound
example : ∀ g a z : Nat, a ≤ g → g - a < z → z + a > g :=
  @final_interval_is_terminal
example : ∀ (g a w z : Nat) (A : Nat → Prop),
    (A a ∧ (∀ x, A x → x + a ≤ g → A (x + a))) → A w →
    ∀ k : Nat, z = w + k * a → z ≤ g →
    ∀ j : Nat, j ≤ k → A (w + j * a) := @endpoint_chain_reconstruction
example : ∀ (a z : Nat) (B : Nat → Prop), 0 < a →
    (∀ t, a < t → B t → B (t - a)) → 1 ≤ z → B z →
    ∃ t, 1 ≤ t ∧ t ≤ a ∧ B t := @exists_minimal_offset
example : ∀ a w x : Nat, w ≤ x → x % a = w % a →
    ∃ k : Nat, x = w + k * a := @same_residue_decomposition
example : ∀ (g a w x : Nat) (A : Nat → Prop),
    (A a ∧ (∀ t, A t → t + a ≤ g → A (t + a))) →
    A w → w ≤ x → x % a = w % a → A x → x ≤ g →
    ∃ k : Nat, x = w + k * a ∧ A x ∧
      (∀ j : Nat, j ≤ k → A (w + j * a)) := @residue_class_is_chain
example : ∀ (g a z : Nat) (A : Nat → Prop),
    (A a ∧ (∀ x, A x → x + a ≤ g → A (x + a))) →
    a ≤ g → A z → (¬ A (z + a)) → g - a < z :=
  @maximal_chain_endpoint
example : ∀ (g a w x : Nat) (A : Nat → Prop),
    (A a ∧ (∀ t, A t → t + a ≤ g → A (t + a))) →
    A w → w ≤ x → x % a = w % a → x ≤ g →
    (A x ↔ ∃ k : Nat, x = w + k * a) := @residue_class_iff_chain

#print axioms OrdinarizationAperySeven138.chain_mem
#print axioms OrdinarizationAperySeven138.terminal_endpoint_lower_bound
#print axioms OrdinarizationAperySeven138.final_interval_is_terminal
#print axioms OrdinarizationAperySeven138.endpoint_chain_reconstruction
#print axioms OrdinarizationAperySeven138.exists_minimal_offset
#print axioms OrdinarizationAperySeven138.same_residue_decomposition
#print axioms OrdinarizationAperySeven138.residue_class_is_chain
#print axioms OrdinarizationAperySeven138.maximal_chain_endpoint
#print axioms OrdinarizationAperySeven138.residue_class_iff_chain

end OrganizerAperyAudit
