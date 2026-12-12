import Std

namespace TerminalMatch10
abbrev C := Fin 3

-- The only possible tight ordinary triangle has one unary restriction
-- at each position. The forbidden labels must not all coincide.
theorem triangle_forbids : ∀ a b c : C,
    ¬ (a = b ∧ b = c) → ∃ x y z : C,
      x ≠ a ∧ y ≠ b ∧ z ≠ c ∧ x ≠ y ∧ y ≠ z ∧ x ≠ z := by decide

theorem triangle_same_forbid : ∀ a : C,
    ¬ ∃ x y z : C,
      x ≠ a ∧ y ≠ a ∧ z ≠ a ∧ x ≠ y ∧ y ≠ z ∧ x ≠ z := by decide

-- A fixed triple leaves an edge whose two lists omit h. Distinct
-- unary forbids always admit a proper assignment.
theorem fixed_edge_forbids : ∀ h a b : C, a ≠ b → ∃ x y : C,
    x ≠ h ∧ y ≠ h ∧ x ≠ y ∧ x ≠ a ∧ y ≠ b := by decide

theorem fixed_edge_exact : ∀ h a b : C,
    (∃ x y : C, x ≠ h ∧ y ≠ h ∧ x ≠ y ∧ x ≠ a ∧ y ≠ b) ↔
    ¬ (a = b ∧ a ≠ h) := by decide

-- In a two-list path, the next position can avoid any previous label.
theorem path_step : ∀ a b p : C, a ≠ b →
    ∃ x : C, (x = a ∨ x = b) ∧ x ≠ p := by decide

-- For unequal two-element lists, a color in the first but not the
-- second exists. This starts the even-cycle list argument.
theorem differing_lists : ∀ a b c d : C, a ≠ b → c ≠ d →
    ¬ ((a = c ∧ b = d) ∨ (a = d ∧ b = c)) →
    ∃ x : C, (x = a ∨ x = b) ∧ x ≠ c ∧ x ≠ d := by decide

-- Fixed colors distinct: any matched inequality between their
-- attached pair-block partners is satisfied. In F2^2 they also
-- extend to a balanced triple.
theorem fixed_pair_triple : ∀ a b : Fin 4,
    a.val ≠ 0 → b.val ≠ 0 → a ≠ b →
    ∃ c : Fin 4, c.val ≠ 0 ∧ (a.val ^^^ b.val) ^^^ c.val = 0 := by decide

-- Tight tree slot count: m triples, s fixed edges, with a tree on the
-- m+s blocks, have exactly m+2 unused external slots.
theorem tree_slots (m s e u : Nat) (he : e + 1 = m+s)
    (hu : 3*m + 2*s = 2*e + u) : u = m+2 := by omega

theorem tight_budget (m s u : Nat) (hu : u=m+2)
    (hbudget : u+s ≤ 3) : m+s ≤ 1 := by omega

end TerminalMatch10
#print axioms TerminalMatch10.triangle_forbids
#print axioms TerminalMatch10.triangle_same_forbid
#print axioms TerminalMatch10.fixed_edge_forbids
#print axioms TerminalMatch10.fixed_edge_exact
#print axioms TerminalMatch10.path_step
#print axioms TerminalMatch10.differing_lists
#print axioms TerminalMatch10.fixed_pair_triple
#print axioms TerminalMatch10.tree_slots
#print axioms TerminalMatch10.tight_budget
