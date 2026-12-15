import Std

/-
The minimum-vertex decomposition of a linearly ordered path is a binary
split tree: remove the least vertex, then recurse on the left and right
subpaths. Every vertex on a root-to-node chain is weakly reachable from the
terminal vertex, so the height of this tree is at most the maximum weak
reachability-set size. This file kernel-checks the numerical tree bound
used in the path-family lower bound.
-/

inductive SplitTree where
  | leaf : SplitTree
  | node : SplitTree -> SplitTree -> SplitTree
  deriving Repr

open SplitTree

def treeSize : SplitTree -> Nat
  | leaf => 1
  | node l r => treeSize l + treeSize r + 1

def treeHeight : SplitTree -> Nat
  | leaf => 1
  | node l r => max (treeHeight l) (treeHeight r) + 1

theorem pow_le_pow_base_two {a b : Nat} (h : a <= b) : 2 ^ a <= 2 ^ b := by
  induction b with
  | zero => simp at h; simp [h]
  | succ b ih =>
    by_cases hab : a <= b
    · have hpow := ih hab
      calc
        2 ^ a <= 2 ^ b := hpow
        _ <= 2 ^ b * 2 := by omega
        _ = 2 ^ (b + 1) := by simp [Nat.pow_succ]
    · have hEq : a = b + 1 := by omega
      rw [hEq]
      exact Nat.le_refl _

theorem split_tree_size_bound (t : SplitTree) :
    treeSize t <= 2 ^ (treeHeight t) - 1 := by
  induction t with
  | leaf => decide
  | node l r ihl ihr =>
    let h := max (treeHeight l) (treeHeight r)
    have hl : 2 ^ treeHeight l <= 2 ^ h := pow_le_pow_base_two (Nat.le_max_left _ _)
    have hr : 2 ^ treeHeight r <= 2 ^ h := pow_le_pow_base_two (Nat.le_max_right _ _)
    have hll : treeSize l <= 2 ^ h - 1 :=
      Nat.le_trans ihl (Nat.sub_le_sub_right hl 1)
    have hrr : treeSize r <= 2 ^ h - 1 :=
      Nat.le_trans ihr (Nat.sub_le_sub_right hr 1)
    have hpos : 0 < 2 ^ h := Nat.pow_pos (by decide : 0 < 2)
    have hpow : 2 ^ (h + 1) = 2 ^ h * 2 := by simp [Nat.pow_succ]
    change treeSize l + treeSize r + 1 <= 2 ^ (h + 1) - 1
    rw [hpow]
    omega

#print axioms split_tree_size_bound


theorem split_tree_size_bound_of_height_le (t : SplitTree) {m : Nat}
    (h : treeHeight t <= m) : treeSize t <= 2 ^ m - 1 := by
  exact Nat.le_trans (split_tree_size_bound t)
    (Nat.sub_le_sub_right (pow_le_pow_base_two h) 1)

#print axioms split_tree_size_bound_of_height_le
