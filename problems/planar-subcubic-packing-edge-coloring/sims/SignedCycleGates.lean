import Std

/-! Kernel-checked finite port-state gates for signed cycle flow.
    Physical length-three edge: 00 unconstrained, single selection equal,
    both selections unequal. h-offsets translate signed values by XOR. -/
namespace SignedCycleGates

def ok3 (b p c x : Bool) : Bool :=
  if b && c then p != x else if b || c then p == x else true

def bit {n : Nat} (root : Fin n) (i : Nat) : Bool := root.val == i

def sig {n : Nat} (x : Bool) (root : Fin n) (i : Nat) : Bool := x.xor (bit root i)

-- Input 0 carries the desired signed value; input 1 is arbitrary.
theorem transfer : ∀ r b q p : Bool, ∃ root : Fin 3, ∃ x : Bool,
    ok3 b (b.xor r) (bit root 0) x = true ∧
    ok3 q p (bit root 1) x = true ∧ sig x root 2 = r := by decide

-- A cycle source can generate either output sign using a distinct alternate port.
theorem source : ∀ r b p c q : Bool, ∃ root : Fin 4, ∃ x : Bool,
    ok3 b p (bit root 0) x = true ∧
    ok3 c q (bit root 1) x = true ∧ sig x root 2 = r := by decide

-- The two incoming signed values are chosen BEFORE their actual selected bits.
theorem junction22 : ∀ a z : Bool, ∃ r s : Bool, ∀ b c : Bool,
    ∃ root : Fin 4, ∃ x : Bool,
      ok3 b (b.xor r) (bit root 0) x = true ∧
      ok3 c (c.xor s) (bit root 1) x = true ∧
      sig x root 2 = a ∧ sig x root 3 = z := by decide

-- One signal plus a cycle injection; the other input's state is known.
-- When that input is known unselected, the same choices must work for either label.
theorem junction12 : ∀ a z q p : Bool, ∃ r : Bool, ∀ b : Bool,
    ∃ root : Fin 4, ∃ x : Bool,
      ok3 b (b.xor r) (bit root 0) x = true ∧
      ok3 q p (bit root 1) x = true ∧
      sig x root 2 = a ∧ sig x root 3 = z := by decide

theorem junction12_free : ∀ a z : Bool, ∃ r : Bool, ∀ b : Bool,
    ∃ root : Fin 4, ∃ x : Bool, ∀ p : Bool,
      ok3 b (b.xor r) (bit root 0) x = true ∧
      ok3 false p (bit root 1) x = true ∧
      sig x root 2 = a ∧ sig x root 3 = z := by decide

-- Two signals plus a cycle injection give three arbitrary output signs.
theorem junction23 : ∀ a z w : Bool, ∃ r s : Bool, ∀ b c : Bool,
    ∃ root : Fin 5, ∃ x : Bool,
      ok3 b (b.xor r) (bit root 0) x = true ∧
      ok3 c (c.xor s) (bit root 1) x = true ∧
      sig x root 2 = a ∧ sig x root 3 = z ∧ sig x root 4 = w := by decide

-- Two unselected incoming parents permit any desired output sign.
theorem freeSource : ∀ r : Bool, ∃ root : Fin 3, ∃ x : Bool, ∀ p q : Bool,
    ok3 false p (bit root 0) x = true ∧
    ok3 false q (bit root 1) x = true ∧ sig x root 2 = r := by decide

-- Prescribing this outgoing sign suffices for either exterior selected bit.
theorem exitSign : ∀ x c h b y : Bool,
    x.xor c = (h.xor y).xor (!b) → ok3 c (x.xor h) b y = true := by decide

#print axioms transfer
#print axioms source
#print axioms junction22
#print axioms junction12
#print axioms junction12_free
#print axioms junction23
#print axioms freeSource
#print axioms exitSign
end SignedCycleGates
