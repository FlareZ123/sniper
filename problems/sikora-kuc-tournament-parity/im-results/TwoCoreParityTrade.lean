import Std

/-! Finite Boolean core of the two-cell parity trade. Rank order is
    root endpoint, middle, other endpoint. The root row/column is zero.
    `a b c d` are the four remaining cross-defect bits. -/
namespace TwoCoreParityTrade

def trade (a b c d : Bool) : Prop :=
  (a ^^ b) = true ∧ (c ^^ d) = false ∧
  (a ^^ c) = true ∧ (b ^^ d) = false

theorem trade_iff (a b c d : Bool) :
    trade a b c d ↔
      (a = true ∧ b = false ∧ c = false ∧ d = false) ∨
      (a = false ∧ b = true ∧ c = true ∧ d = true) := by
  cases a <;> cases b <;> cases c <;> cases d <;> simp [trade]

theorem row_col_parity (a b c d : Bool) :
    ((a ^^ b) ^^ (c ^^ d)) = ((a ^^ c) ^^ (b ^^ d)) := by
  cases a <;> cases b <;> cases c <;> cases d <;> decide

/-! Every crossing defect contributes to two vertex equations, so the
    aggregate parity of required corrections in a component is even.
    The following generic finite bit-list form is independent of geometry. -/
def xorList : List Bool → Bool
  | [] => false
  | x :: xs => x ^^ xorList xs

theorem xor_append (xs ys : List Bool) :
    xorList (xs ++ ys) = (xorList xs ^^ xorList ys) := by
  induction xs with
  | nil => simp [xorList]
  | cons x xs ih =>
      simp only [List.cons_append, xorList, ih]
      cases x <;> cases xorList xs <;> cases xorList ys <;> decide

theorem doubled_defects (xs : List Bool) : xorList (xs ++ xs) = false := by
  rw [xor_append]
  cases xorList xs <;> decide

theorem no_three_middle_flips : xorList [true, true, true] = true := by decide
theorem two_middle_flips : xorList [true, true] = false := by decide

#print axioms trade_iff
#print axioms row_col_parity
#print axioms xor_append
#print axioms doubled_defects
#print axioms no_three_middle_flips
#print axioms two_middle_flips
end TwoCoreParityTrade
