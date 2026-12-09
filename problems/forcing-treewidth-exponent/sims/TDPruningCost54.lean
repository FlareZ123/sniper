import Std

namespace TDPruningCost54

inductive Tree where
  | leaf
  | unary (t : Tree)
  | fork (l r : Tree)
  deriving Repr

def active : Tree → Bool
  | .leaf => true
  | .unary t => !active t
  | .fork l r => !(active l || active r)

def size : Tree → Nat
  | .leaf => 1
  | .unary t => size t + 1
  | .fork l r => size l + size r + 1

-- For a passive root, cost to activate it by pruning while keeping it.
-- For an active root, cost to render it passive or absent by pruning.
def cost : Tree → Nat
  | .leaf => 1
  | .unary t => cost t
  | .fork l r =>
    match active l, active r with
    | true, true => cost l + cost r
    | true, false => cost l
    | false, true => cost r
    | false, false => min (cost l) (cost r)

theorem size_pos (t : Tree) : 1 ≤ size t := by
  cases t <;> simp [size]

theorem cost_pos (t : Tree) : 1 ≤ cost t := by
  induction t with
  | leaf => decide
  | unary t ih => simpa [cost] using ih
  | fork l r il ir =>
    cases hl : active l <;> cases hr : active r <;>
      simp [cost, hl, hr, Nat.le_min] <;> omega

theorem cost_le_size (t : Tree) : cost t ≤ size t := by
  induction t with
  | leaf => decide
  | unary t ih => simp [cost, size]; omega
  | fork l r il ir =>
    cases hl : active l <;> cases hr : active r <;>
      simp [cost, size, hl, hr] <;> omega

-- Sharp affine size inequality, accounting for the two root states.
theorem size_bound (t : Tree) :
    3 * cost t ≤ size t + (if active t then 2 else 3) := by
  induction t with
  | leaf => decide
  | unary t ih =>
    cases h : active t <;> simp [h] at ih <;>
      simp [cost, size, active, h] <;> omega
  | fork l r il ir =>
    have pl := size_pos l
    have pr := size_pos r
    cases hl : active l <;> cases hr : active r <;>
      simp [hl] at il <;> simp [hr] at ir <;>
      simp [cost, size, active, hl, hr] <;> omega

def gadget : Nat → Tree
  | 0 => .fork .leaf .leaf
  | n+1 => .fork .leaf (.unary (gadget n))

theorem gadget_passive (n : Nat) : active (gadget n) = false := by
  induction n with
  | zero => decide
  | succ n ih => simp [gadget, active, ih]

theorem gadget_cost (n : Nat) : cost (gadget n) = n + 2 := by
  induction n with
  | zero => decide
  | succ n ih =>
    simp [gadget, cost, active, gadget_passive, ih]
    omega

theorem gadget_size (n : Nat) : size (gadget n) = 3*n + 3 := by
  induction n with
  | zero => decide
  | succ n ih => simp [gadget, size, ih]; omega

theorem gadget_sharp (n : Nat) : 3 * cost (gadget n) = size (gadget n) + 3 := by
  rw [gadget_cost, gadget_size]
  omega

#print axioms size_bound
#print axioms gadget_passive
#print axioms gadget_cost
#print axioms gadget_size
#print axioms gadget_sharp
end TDPruningCost54
