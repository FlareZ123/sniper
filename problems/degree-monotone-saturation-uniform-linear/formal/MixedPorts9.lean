import Std

/-!
# Finite port-graph consequences for the mixed cubic/quartic branch

This file proves only the finite combinatorial implications for the graph
induced by the attachment ports.  It does not formalize Hamilton paths,
degree recomputation, or the analytic deductions of the hypotheses.

Four-port convention: attachment pairs are {0,1} and {2,3}.
Three-port convention: attachment pairs are {0,1} and {0,2}.
Every adjacency below is symmetric and irreflexive by its definition.
The nonedge-root condition says that each pair of distinct nonadjacent
ports has a third port nonadjacent to both.  All quantifiers are literal
finite port quantifiers.  No external solver or native_decide is used.
-/

namespace MixedPorts9

def edge4 (e01 e02 e03 e12 e13 e23 : Bool) (i j : Fin 4) : Bool :=
  match i.val, j.val with
  | 0, 1 | 1, 0 => e01
  | 0, 2 | 2, 0 => e02
  | 0, 3 | 3, 0 => e03
  | 1, 2 | 2, 1 => e12
  | 1, 3 | 3, 1 => e13
  | 2, 3 | 3, 2 => e23
  | _, _ => false

def noPairCommon4 (E : Fin 4 → Fin 4 → Bool) : Prop :=
  (∀ p, ¬ (E p 0 = true ∧ E p 1 = true)) ∧
  (∀ p, ¬ (E p 2 = true ∧ E p 3 = true))

def nonedgeRoot4 (E : Fin 4 → Fin 4 → Bool) : Prop :=
  ∀ x y, x ≠ y → E x y = false →
    ∃ p, p ≠ x ∧ p ≠ y ∧ E p x = false ∧ E p y = false

def count4 (e01 e02 e03 e12 e13 e23 : Bool) : Nat :=
  e01.toNat + e02.toNat + e03.toNat + e12.toNat + e13.toNat + e23.toNat

instance (E : Fin 4 → Fin 4 → Bool) : Decidable (noPairCommon4 E) :=
  inferInstanceAs (Decidable ((∀ p, ¬ (E p 0 = true ∧ E p 1 = true)) ∧
    (∀ p, ¬ (E p 2 = true ∧ E p 3 = true))))

instance (E : Fin 4 → Fin 4 → Bool) : Decidable (nonedgeRoot4 E) :=
  inferInstanceAs (Decidable (∀ x y, x ≠ y → E x y = false →
    ∃ p, p ≠ x ∧ p ≠ y ∧ E p x = false ∧ E p y = false))

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem four_port_exact_classification :
    ∀ e01 e02 e03 e12 e13 e23 : Bool,
      (noPairCommon4 (edge4 e01 e02 e03 e12 e13 e23) ∧
        nonedgeRoot4 (edge4 e01 e02 e03 e12 e13 e23)) ↔
      count4 e01 e02 e03 e12 e13 e23 ≤ 1 := by
  decide

theorem four_ports_at_most_one_edge (e01 e02 e03 e12 e13 e23 : Bool)
    (hc : noPairCommon4 (edge4 e01 e02 e03 e12 e13 e23))
    (hr : nonedgeRoot4 (edge4 e01 e02 e03 e12 e13 e23)) :
    count4 e01 e02 e03 e12 e13 e23 ≤ 1 :=
  (four_port_exact_classification e01 e02 e03 e12 e13 e23).mp ⟨hc, hr⟩

def edge3 (e01 e02 e12 : Bool) (i j : Fin 3) : Bool :=
  match i.val, j.val with
  | 0, 1 | 1, 0 => e01
  | 0, 2 | 2, 0 => e02
  | 1, 2 | 2, 1 => e12
  | _, _ => false

def noPairCommon3 (E : Fin 3 → Fin 3 → Bool) : Prop :=
  (∀ p, ¬ (E p 0 = true ∧ E p 1 = true)) ∧
  (∀ p, ¬ (E p 0 = true ∧ E p 2 = true))

def nonedgeRoot3 (E : Fin 3 → Fin 3 → Bool) : Prop :=
  ∀ x y, x ≠ y → E x y = false →
    ∃ p, p ≠ x ∧ p ≠ y ∧ E p x = false ∧ E p y = false

instance (E : Fin 3 → Fin 3 → Bool) : Decidable (noPairCommon3 E) :=
  inferInstanceAs (Decidable ((∀ p, ¬ (E p 0 = true ∧ E p 1 = true)) ∧
    (∀ p, ¬ (E p 0 = true ∧ E p 2 = true))))

instance (E : Fin 3 → Fin 3 → Bool) : Decidable (nonedgeRoot3 E) :=
  inferInstanceAs (Decidable (∀ x y, x ≠ y → E x y = false →
    ∃ p, p ≠ x ∧ p ≠ y ∧ E p x = false ∧ E p y = false))

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem three_port_exact_classification :
    ∀ e01 e02 e12 : Bool,
      (noPairCommon3 (edge3 e01 e02 e12) ∧
        nonedgeRoot3 (edge3 e01 e02 e12)) ↔
      (e01 = false ∧ e02 = false ∧ e12 = false) := by
  decide

theorem three_ports_independent (e01 e02 e12 : Bool)
    (hc : noPairCommon3 (edge3 e01 e02 e12))
    (hr : nonedgeRoot3 (edge3 e01 e02 e12)) :
    e01 = false ∧ e02 = false ∧ e12 = false :=
  (three_port_exact_classification e01 e02 e12).mp ⟨hc, hr⟩

#print axioms four_port_exact_classification
#print axioms four_ports_at_most_one_edge
#print axioms three_port_exact_classification
#print axioms three_ports_independent

end MixedPorts9
