import Std

namespace NestedCritical56

-- Algebra of defects, viewed in the integer polynomial coefficient ring.
theorem defect_convert (sp sq f : Int) :
    1 + (sp - 1) * f = (1 + (sq - 1) * f) + (sp - sq) * f := by
  grind

theorem defect_cross_mul (sp sq f : Int) :
    (sq - 1) * (1 + (sp - 1) * f) =
      (sp - 1) * (1 + (sq - 1) * f) + (sq - sp) := by
  grind

theorem prefix_step (s f g : Int) :
    1 + (s - 1) * (f + (1 + (s - 1) * f) * g) =
      (1 + (s - 1) * f) * (1 + (s - 1) * g) := by
  grind

-- Leaves represent empty blocks (one unit of length+1).
-- A node with k children represents k-1 copies of its maximum.
inductive SplitTree where
  | leaf
  | node (children : List SplitTree)
  deriving Repr

-- List bound used in the tree depth induction, with nonempty lists of children.
theorem sum_le_mul_length (xs : List Nat) (a : Nat)
    (h : ∀ x ∈ xs, x ≤ a) : xs.sum ≤ xs.length * a := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have hx : x ≤ a := h x (by simp)
    have ht : ∀ y ∈ xs, y ≤ a := by
      intro y hy
      exact h y (by simp [hy])
    have H := ih ht
    simp only [List.sum_cons, List.length_cons, Nat.succ_mul]
    omega

theorem node_length_bound (xs : List Nat) (k depth : Nat)
    (hlen : xs.length ≤ k+1)
    (hchild : ∀ x ∈ xs, x ≤ (k+1)^depth) :
    xs.sum ≤ (k+1)^(depth+1) := by
  have h := sum_le_mul_length xs ((k+1)^depth) hchild
  have hm := Nat.mul_le_mul_right ((k+1)^depth) hlen
  rw [Nat.pow_succ, Nat.mul_comm ((k+1)^depth) (k+1)]
  exact Nat.le_trans h hm

-- Every possible split tree of depth at most d with at most k+1 children
-- per node has at most (k+1)^d leaves. This is length(w)+1 for a
-- maximum-splitting tree. Inductively encoded via the following predicate.
inductive Bounded : Nat → Nat → Nat → Prop where
  | leaf (k d : Nat) : Bounded k d 1
  | node (k d : Nat) (xs : List Nat) (hlen : xs.length ≤ k+1)
      (hc : ∀ x ∈ xs, Bounded k d x) : Bounded k (d+1) xs.sum

theorem bounded_tree_size {k d n : Nat} (h : Bounded k d n) :
    n ≤ (k+1)^d := by
  induction h with
  | leaf d =>
    exact Nat.one_le_pow _ _ (by omega)
  | node d xs hlen hc ih =>
    exact node_length_bound xs k d hlen ih

#print axioms defect_convert
#print axioms defect_cross_mul
#print axioms prefix_step
#print axioms node_length_bound
#print axioms bounded_tree_size
end NestedCritical56
