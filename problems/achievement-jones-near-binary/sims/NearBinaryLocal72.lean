import Std

namespace NearBinaryLocal72

inductive Tree where
  | leaf : Tree
  | unary : Tree → Tree
  | fork : Tree → Tree → Tree
  deriving Repr

def leaves : Tree → Nat
  | .leaf => 1
  | .unary t => leaves t
  | .fork t u => leaves t + leaves u

def splitHeight : Tree → Nat
  | .leaf => 0
  | .unary t => splitHeight t
  | .fork t u => 1 + max (splitHeight t) (splitHeight u)

theorem tree_bound (t : Tree) : leaves t ≤ 2 ^ splitHeight t := by
  induction t with
  | leaf => decide
  | unary t ih => exact ih
  | fork t u ht hu =>
    simp only [leaves, splitHeight]
    have h1 : 2 ^ splitHeight t ≤ 2 ^ max (splitHeight t) (splitHeight u) :=
      Nat.pow_le_pow_right (by decide) (Nat.le_max_left _ _)
    have h2 : 2 ^ splitHeight u ≤ 2 ^ max (splitHeight t) (splitHeight u) :=
      Nat.pow_le_pow_right (by decide) (Nat.le_max_right _ _)
    rw [Nat.add_comm 1, Nat.pow_succ]
    omega

def forestLeaves : List Tree → Nat
  | [] => 0
  | t :: ts => leaves t + forestLeaves ts

theorem forest_bound (ts : List Tree) (b : Nat)
    (h : ∀ t ∈ ts, splitHeight t ≤ b) : forestLeaves ts ≤ ts.length * 2 ^ b := by
  induction ts with
  | nil => simp [forestLeaves]
  | cons t ts ih =>
    have ht : splitHeight t ≤ b := h t (by simp)
    have hts : ∀ u ∈ ts, splitHeight u ≤ b := by
      intro u hu
      exact h u (by simp [hu])
    have h1 := Nat.le_trans (tree_bound t) (Nat.pow_le_pow_right (by decide) ht)
    have h2 := ih hts
    simp only [forestLeaves, List.length_cons, Nat.add_mul, Nat.one_mul]
    omega

-- A nonnegative shift preserves multiplicative separation of positive depths.
theorem shift_separation (q q' t a b : Nat) (hab : b ≤ a)
    (ht : t ≤ q) (htt : t ≤ q') (h : a*q ≤ b*q') :
    a*(q-t) ≤ b*(q'-t) := by
  have h1 : q = (q-t) + t := by omega
  have h2 : q' = (q'-t) + t := by omega
  have h3 : b*t ≤ a*t := Nat.mul_le_mul_right t hab
  rw [h1, h2, Nat.mul_add, Nat.mul_add] at h
  omega

-- An interval meeting a closed window either contains an endpoint of that
-- window or is contained in the window. Integer model of ordered arithmetic.
theorem mesh_boundary (a b l r : Int) (hab : a ≤ b) (hlr : l ≤ r)
    (h1 : a ≤ r) (h2 : l ≤ b) :
    (a ≤ l ∧ l ≤ b) ∨ (a ≤ r ∧ r ≤ b) ∨ (l ≤ a ∧ b ≤ r) := by
  omega

end NearBinaryLocal72

#print axioms NearBinaryLocal72.tree_bound
#print axioms NearBinaryLocal72.forest_bound
#print axioms NearBinaryLocal72.shift_separation
#print axioms NearBinaryLocal72.mesh_boundary
