import Std
namespace RecursiveMerge62
inductive Tree where
  | nil : Tree
  | node : Tree → Tree → Tree
  deriving DecidableEq

def count : Tree → Nat
  | .nil => 1
  | .node l r => 1 + count l * count r

def size : Tree → Nat
  | .nil => 0
  | .node l r => 1 + size l + size r

def leaves : Tree → Nat
  | .nil => 0
  | .node .nil .nil => 1
  | .node l r => leaves l + leaves r

theorem count_pos (t : Tree) : 0 < count t := by
  cases t <;> simp [count] <;> omega

theorem count_size (t : Tree) : size t + 1 ≤ count t := by
  induction t with
  | nil => decide
  | node l r hl hr =>
    simp [count,size]
    have h := Nat.mul_le_mul hl hr
    rw [Nat.add_mul, Nat.one_mul, Nat.mul_add, Nat.mul_one] at h
    omega

theorem leaves_lower (t : Tree) : 2 ^ leaves t ≤ count t := by
  induction t with
  | nil => decide
  | node l r hl hr =>
    cases l <;> cases r
    · decide
    · simp [leaves,count] at *
      omega
    · simp [leaves,count] at *
      omega
    · simp only [leaves, count, Nat.pow_add] at *
      have h := Nat.mul_le_mul hl hr
      omega

theorem count_intersection (t u : Tree) : 0 < count t * count u := Nat.mul_pos (count_pos t) (count_pos u)
#print axioms count_pos
#print axioms count_size
#print axioms leaves_lower
#print axioms count_intersection
end RecursiveMerge62
