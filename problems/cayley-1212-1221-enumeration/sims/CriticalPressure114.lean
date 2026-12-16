import Std

namespace CriticalPressure114

/-- The recursive shuffle skeleton. A terminal word has zero constrained endpoints;
    each internal node contributes one exterior root and r top labels. -/
inductive Plan where
  | leaf (w : Nat)
  | node (r : Nat) (x y z : Plan)
  deriving Repr

def mass : Plan → Nat
  | .leaf w => w
  | .node r x y z => 1 + r + mass x + mass y + mass z

def terminalMass : Plan → Nat
  | .leaf w => w
  | .node _ x y z => terminalMass x + terminalMass y + terminalMass z

def inserted : Plan → Nat
  | .leaf _ => 0
  | .node r x y z => r + inserted x + inserted y + inserted z

def internals : Plan → Nat
  | .leaf _ => 0
  | .node _ x y z => 1 + internals x + internals y + internals z

def leaves : Plan → Nat
  | .leaf _ => 1
  | .node _ x y z => leaves x + leaves y + leaves z

def constrained (binary : Bool) : Plan → Nat
  | .leaf _ => 0
  | .node r x y z => (2 * r - (if binary then 1 else 0)) +
      constrained binary x + constrained binary y + constrained binary z

def valid : Plan → Prop
  | .leaf w => 0 < w
  | .node r x y z => 0 < r ∧ valid x ∧ valid y ∧ valid z

theorem mass_accounting (p : Plan) : mass p = terminalMass p + inserted p + internals p := by
  induction p with
  | leaf w => simp [mass, terminalMass, inserted, internals]
  | node r x y z hx hy hz =>
    simp only [mass, terminalMass, inserted, internals]
    omega

theorem leaf_accounting (p : Plan) : leaves p = 2 * internals p + 1 := by
  induction p with
  | leaf w => simp [leaves, internals]
  | node r x y z hx hy hz =>
    simp only [leaves, internals]
    omega

theorem endpoint_accounting (p : Plan) (h : valid p) (b : Bool) :
    constrained b p + (if b then internals p else 0) = 2 * inserted p := by
  induction p with
  | leaf w => simp [constrained, internals, inserted]
  | node r x y z hx hy hz =>
    simp only [valid] at h
    have ex := hx h.2.1
    have ey := hy h.2.2.1
    have ez := hz h.2.2.2
    cases b <;> simp only [constrained, internals, inserted, Bool.false_eq_true,
      ↓reduceIte] at * <;> omega

theorem endpoint_deficit (p : Plan) (h : valid p) (b : Bool) :
    2 * mass p = constrained b p + 2 * terminalMass p +
      2 * internals p + (if b then internals p else 0) := by
  have hm := mass_accounting p
  have hc := endpoint_accounting p h b
  omega

def fullInternal : Nat → Nat
  | 0 => 0
  | d + 1 => 1 + 3 * fullInternal d

theorem full_tree (d : Nat) : 2 * fullInternal d + 1 = 3 ^ d := by
  induction d with
  | zero => decide
  | succ d ih =>
    rw [fullInternal, Nat.pow_succ]
    omega

/-- A binary shuffle creates exactly two branch vertices on top of the child counts. -/
theorem binary_leaves (bx by' bz lx ly lz : Nat)
    (hx : lx = bx + 1) (hy : ly = by' + 1) (hz : lz = bz + 1) :
    lx + ly + lz = (bx + by' + bz + 2) + 1 := by omega

/-- The two interior endpoint gap counts and middle gap count. -/
theorem gap_counts (l m s : Nat) (hl : 1 ≤ l) (hm : 1 ≤ m) (hs : 1 ≤ s) :
    1 ≤ 3*l-2 ∧ 1 ≤ 3*m+1 ∧ 1 ≤ 3*s-2 := by omega

#print axioms mass_accounting
#print axioms leaf_accounting
#print axioms endpoint_accounting
#print axioms endpoint_deficit
#print axioms full_tree
#print axioms binary_leaves
#print axioms gap_counts

end CriticalPressure114
