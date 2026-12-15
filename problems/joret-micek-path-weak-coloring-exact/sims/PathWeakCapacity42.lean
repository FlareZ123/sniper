import Std

namespace PathWeakCapacity42

inductive Tree where
  | empty
  | node (left right : Tree)
  deriving Repr

def size : Tree → Nat
  | .empty => 0
  | .node l r => size l + size r + 1

def height : Tree → Nat
  | .empty => 0
  | .node l r => max (height l) (height r) + 1

/-- Length of the initial inorder segment of vertices of depth < h,
    counting the root at depth 1. -/
def shallowPrefix : Nat → Tree → Nat
  | 0, _ => 0
  | _, .empty => 0
  | 1, .node _ _ => 0
  | h + 2, .node l r =>
    let p := shallowPrefix (h + 1) l
    if p = size l then size l + 1 + shallowPrefix (h + 1) r else p

/-- The actual inorder list of depths, with root depth 1. -/
def inorderDepths : Tree → List Nat
  | .empty => []
  | .node l r => (inorderDepths l).map (· + 1) ++ (1 :: (inorderDepths r).map (· + 1))

theorem inorder_length (t : Tree) : (inorderDepths t).length = size t := by
  induction t with
  | empty => rfl
  | node l r ihl ihr => simp [inorderDepths, size, ihl, ihr, Nat.add_comm, Nat.add_left_comm]

theorem inorder_positive (t : Tree) (d : Nat) (hd : d ∈ inorderDepths t) : 1 ≤ d := by
  cases t with
  | empty => simp [inorderDepths] at hd
  | node l r =>
    simp [inorderDepths] at hd
    rcases hd with ⟨x, _, rfl⟩ | rfl | ⟨x, _, rfl⟩ <;> omega

theorem takeWhile_empty_of_false (p : Nat → Bool) (xs : List Nat)
    (hp : ∀ x ∈ xs, p x = false) : xs.takeWhile p = [] := by
  cases xs with
  | nil => rfl
  | cons a as =>
    have ha := hp a (by simp)
    simp [ha]

theorem shifted_prefix (h : Nat) (xs : List Nat) :
    ((xs.map (· + 1)).takeWhile (fun d => decide (d < h + 1))).length =
      (xs.takeWhile (fun d => decide (d < h))).length := by
  rw [List.takeWhile_map, List.length_map]
  congr 1

/-- The recursive prefix count agrees with the literal inorder-depth prefix. -/
theorem shallowPrefix_semantics (h : Nat) (t : Tree) :
    shallowPrefix h t = ((inorderDepths t).takeWhile (fun d => decide (d < h))).length := by
  induction h generalizing t with
  | zero =>
    rw [takeWhile_empty_of_false]
    · rfl
    · intro d hd
      simp
  | succ h ih =>
    cases t with
    | empty => simp [shallowPrefix, inorderDepths]
    | node l r =>
      cases h with
      | zero =>
        rw [takeWhile_empty_of_false]
        · rfl
        · intro d hd
          have hp := inorder_positive (.node l r) d hd
          simp [show ¬d < 1 by omega]
      | succ k =>
        have hl := ih l
        have hr := ih r
        simp only [shallowPrefix, inorderDepths, List.takeWhile_append, List.length_map]
        rw [shifted_prefix, ← hl, inorder_length]
        split
        · simp only [List.length_append, List.length_map, List.takeWhile_cons]
          simp [shifted_prefix, ← hr, inorder_length, Nat.add_assoc, Nat.add_comm, Nat.add_left_comm]
        · rw [shifted_prefix, ← hl]

theorem prefix_le_size (h : Nat) (t : Tree) : shallowPrefix h t ≤ size t := by
  induction h generalizing t with
  | zero => simp [shallowPrefix]
  | succ h ih =>
    cases t with
    | empty => simp [shallowPrefix, size]
    | node l r =>
      cases h with
      | zero => simp [shallowPrefix]
      | succ k =>
        have hl := ih l
        have hr := ih r
        simp only [shallowPrefix, size]
        split <;> omega

/-- Formal recursive capacity inequality, including empty trees and h=0. -/
theorem size_prefix_capacity (h : Nat) (t : Tree) (ht : height t ≤ h) :
    size t + shallowPrefix h t + 1 ≤ 2 ^ h := by
  induction h generalizing t with
  | zero =>
    cases t <;> simp [height, size, shallowPrefix] at *
  | succ h ih =>
    cases t with
    | empty =>
      have he := ih Tree.empty (by simp [height])
      simp [size, shallowPrefix] at he ⊢
      rw [Nat.pow_succ]
      omega
    | node l r =>
      have hm : max (height l) (height r) ≤ h := by
        simp only [height] at ht
        omega
      have hl := Nat.le_trans (Nat.le_max_left (height l) (height r)) hm
      have hr := Nat.le_trans (Nat.le_max_right (height l) (height r)) hm
      have il := ih l hl
      have ir := ih r hr
      cases h with
      | zero =>
        simp [shallowPrefix, size] at *
        omega
      | succ k =>
        have hp : 2 ^ (k + 1) = 2 * 2 ^ k := by
          rw [Nat.pow_succ, Nat.mul_comm]
        have hp' : 2 ^ (k + 1 + 1) = 2 * 2 ^ (k + 1) := by
          rw [Nat.pow_succ, Nat.mul_comm]
        simp only [shallowPrefix, size]
        split
        · rename_i eq
          rw [eq] at il
          omega
        · omega

theorem shallow_end_capacity (h : Nat) (t : Tree) (p : Nat)
    (ht : height t ≤ h) (hp : p ≤ shallowPrefix h t) :
    size t + p + 1 ≤ 2 ^ h := by
  have hc := size_prefix_capacity h t ht
  omega

theorem literal_shallow_end_capacity (h : Nat) (t : Tree) (p : Nat)
    (ht : height t ≤ h)
    (hp : p ≤ ((inorderDepths t).takeWhile (fun d => decide (d < h))).length) :
    size t + p + 1 ≤ 2 ^ h := by
  apply shallow_end_capacity h t p ht
  rwa [shallowPrefix_semantics]

theorem one_le_pow_two (n : Nat) : 1 ≤ 2 ^ n := by
  induction n with
  | zero => decide
  | succ n ih => rw [Nat.pow_succ]; omega

theorem pos_le_pow_pred (k : Nat) (hk : 1 ≤ k) : k ≤ 2 ^ (k - 1) := by
  obtain ⟨j, rfl⟩ := Nat.exists_eq_add_of_le hk
  induction j with
  | zero => decide
  | succ j ih =>
    have e1 : 1 + j - 1 = j := by omega
    have e2 : 1 + (j + 1) - 1 = j + 1 := by omega
    rw [e1] at ih
    rw [e2, Nat.pow_succ]
    omega

/-- Arithmetic contradiction behind the backward-maximal-gap obstruction. -/
theorem backward_gap_bound (a k L t : Nat) (hk : 1 ≤ k)
    (cap : L + t ≤ 2 ^ a) : k * L + t ≤ 2 ^ (a + k - 1) := by
  have htm : t ≤ k * t := by
    simpa using Nat.mul_le_mul_right t hk
  calc
    k * L + t ≤ k * (L + t) := by rw [Nat.mul_add]; omega
    _ ≤ k * 2 ^ a := Nat.mul_le_mul_left k cap
    _ ≤ 2 ^ (k - 1) * 2 ^ a := Nat.mul_le_mul_right (2 ^ a) (pos_le_pow_pred k hk)
    _ = 2 ^ (a + k - 1) := by rw [← Nat.pow_add]; congr 1; omega

end PathWeakCapacity42

#print axioms PathWeakCapacity42.shallowPrefix_semantics
#print axioms PathWeakCapacity42.literal_shallow_end_capacity
#print axioms PathWeakCapacity42.backward_gap_bound
