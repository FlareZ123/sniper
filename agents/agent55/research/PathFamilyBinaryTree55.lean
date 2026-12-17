inductive BinTree where
  | empty : BinTree
  | node : BinTree -> BinTree -> BinTree
  deriving Repr

def BinTree.size : BinTree -> Nat
  | .empty => 0
  | .node l r => 1 + l.size + r.size

def BinTree.height : BinTree -> Nat
  | .empty => 0
  | .node l r => 1 + max l.height r.height

/-- A binary tree of height h has fewer than 2^h vertices. -/
theorem BinTree.size_lt_pow_height (t : BinTree) : t.size < 2 ^ t.height := by
  induction t with
  | empty => simp [BinTree.size, BinTree.height]
  | node l r ihl ihr =>
      have hl : 2 ^ l.height ≤ 2 ^ max l.height r.height :=
        Nat.pow_le_pow_right (by omega) (Nat.le_max_left _ _)
      have hr : 2 ^ r.height ≤ 2 ^ max l.height r.height :=
        Nat.pow_le_pow_right (by omega) (Nat.le_max_right _ _)
      have hls : l.size < 2 ^ max l.height r.height :=
        Nat.lt_of_lt_of_le ihl hl
      have hrs : r.size < 2 ^ max l.height r.height :=
        Nat.lt_of_lt_of_le ihr hr
      change 1 + l.size + r.size < 2 ^ (1 + max l.height r.height)
      have hp : 2 ^ (1 + max l.height r.height) =
          2 ^ max l.height r.height * 2 := by
        rw [show 1 + max l.height r.height =
          Nat.succ (max l.height r.height) by omega, Nat.pow_succ]
      rw [hp]
      omega

#print axioms BinTree.size_lt_pow_height
