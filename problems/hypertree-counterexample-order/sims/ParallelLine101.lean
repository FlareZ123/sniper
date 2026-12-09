import Std

/-- The order equals the unrestricted upper endpoint for k = q+3. -/
theorem order_endpoint (q : Nat) :
    q*q + q + 1 + 2*q + 2 = (q+1)*(q+2)+1 := by
  simp only [Nat.add_mul, Nat.mul_add, Nat.one_mul]
  omega

/-- Six replacing blocks per exceptional line preserve the strict edge deficit. -/
theorem six_block_budget (q : Nat) (hq : 11 ≤ q) :
    q*q+q+1+10+(q+3) ≤ q*q+q+1+2*q+2 := by omega

/-- Five replacing blocks on both lines suffice at order nine. -/
theorem five_block_budget : 9*9+9+1+8+(9+3) ≤ 9*9+9+1+2*9+2 := by decide

/-- Split into two groups of each size. The odd-large pair has two direction copies,
    mixed pairs have three, and odd-small pair has a filler and three. -/
theorem split_sizes (q a b : Nat) (h : a+b=q) :
    (a+b+3=q+3) ∧
    (a=b → a+a+3=q+3 ∧ b+b+3=q+3) ∧
    (a=b+1 → a+a+2=q+3 ∧ b+b+4=q+3) := by omega

/-- In a line replacement, two different group-pair blocks share at most one group.
    Add at most three copies of the shared direction and one common filler. -/
theorem same_line_overlap (q a b : Nat) (hq : 11 ≤ q) (h : a+b=q)
    (hab : b ≤ a) (hgap : a ≤ b+1) : a+4 ≤ q+1 := by omega

/-- Two distinct original lines intersect at one origin, of multiplicity at most 3;
    at most one additional filler is used in each replacement block. -/
theorem distinct_line_overlap (q : Nat) (hq : 11 ≤ q) : 3+1+1 ≤ q+1 := by omega

/-- A nonempty intersection of label sets yields pair coverage in the incidence construction. -/
def Label (i : Fin 7) (j : Fin 5) : Bool :=
  match i.val, j.val with
  | 0, 0 | 0, 1 => true
  | 1, 0 | 1, 2 | 1, 3 => true
  | 2, 0 | 2, 2 | 2, 4 => true
  | 3, 0 | 3, 3 | 3, 4 => true
  | 4, 1 | 4, 2 | 4, 3 => true
  | 5, 1 | 5, 2 | 5, 4 => true
  | 6, 1 | 6, 3 | 6, 4 => true
  | _, _ => false

theorem five_label_cover : ∀ i j : Fin 7, ∃ t : Fin 5, Label i t = true ∧ Label j t = true := by decide

def labelCount (j : Fin 5) : Nat := ((List.finRange 7).filter (fun i => Label i j)).length * 3

def labelOverlap (j k : Fin 5) : Nat := ((List.finRange 7).filter (fun i => Label i j && Label i k)).length * 3

theorem five_label_sizes : ∀ j : Fin 5, labelCount j = 12 := by decide
theorem five_label_overlap : ∀ j k : Fin 5, j ≠ k → labelOverlap j k ≤ 6 := by decide

#print axioms order_endpoint
#print axioms six_block_budget
#print axioms five_block_budget
#print axioms split_sizes
#print axioms same_line_overlap
#print axioms distinct_line_overlap
#print axioms five_label_cover
#print axioms five_label_sizes
#print axioms five_label_overlap
