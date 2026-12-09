import Std

def bit (b : Bool) : Nat := if b then 1 else 0

def rowSum (x y : Bool) : Nat := bit x + bit y

def swapBlock (a b c d : Bool) : Bool × Bool × Bool × Bool := (d, c, b, a)

theorem binary_block_classification (a b c d : Bool)
    (hrow : rowSum a b = rowSum c d)
    (hcol : rowSum a c = rowSum b d) :
    (a = false ∧ b = false ∧ c = false ∧ d = false) ∨
    (a = true ∧ b = true ∧ c = true ∧ d = true) ∨
    (a = true ∧ b = false ∧ c = false ∧ d = true) ∨
    (a = false ∧ b = true ∧ c = true ∧ d = false) := by
  cases a <;> cases b <;> cases c <;> cases d <;>
    simp_all [rowSum, bit]

theorem binary_block_fixed_by_simultaneous_swap (a b c d : Bool)
    (hrow : rowSum a b = rowSum c d)
    (hcol : rowSum a c = rowSum b d) :
    swapBlock a b c d = (a, b, c, d) := by
  rcases binary_block_classification a b c d hrow hcol with h | h | h | h
  · rcases h with ⟨rfl, rfl, rfl, rfl⟩
    rfl
  · rcases h with ⟨rfl, rfl, rfl, rfl⟩
    rfl
  · rcases h with ⟨rfl, rfl, rfl, rfl⟩
    rfl
  · rcases h with ⟨rfl, rfl, rfl, rfl⟩
    rfl
