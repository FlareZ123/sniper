import Std

namespace TwoMarkedCactus40

abbrev Color := Fin 3

def count (xs : List Color) (c : Color) : Nat := (xs.filter (· == c)).length

def diff (xs ys : List Color) (c : Color) : Nat :=
  (count xs c - count ys c) + (count ys c - count xs c)

def primitive (xs ys : List Color) : Prop :=
  Nat.gcd (diff xs ys 0) (Nat.gcd (diff xs ys 1) (diff xs ys 2)) = 1

instance (xs ys : List Color) : Decidable (primitive xs ys) :=
  inferInstanceAs (Decidable (_ = _))

-- Vertices 0,1,2 form a triangle; 1,3,4,5 form a square.
-- Edges a=01,b=12,c=20,d=13,e=34,f=45,g=51.
-- Chosen root 0.  Marks are 0 and 2 on triangle; 1 and 4 on square.
def marks (a b c d e f g : Color) : Prop :=
  a ≠ c ∧ b ≠ c ∧ d ≠ g ∧ e ≠ f

instance (a b c d e f g : Color) : Decidable (marks a b c d e f g) :=
  inferInstanceAs (Decidable (_ ∧ _))

def robust (a b c d e f g : Color) : Prop :=
  primitive [a,c] [a,b,d,g] ∧
  primitive [a,b,d,g] [b,c] ∧
  primitive [b,c] [a,c] ∧
  primitive [a,b,d,g] [d,e] ∧
  primitive [d,e] [e,f] ∧
  primitive [e,f] [f,g] ∧
  primitive [f,g] [a,b,d,g]

instance (a b c d e f g : Color) : Decidable (robust a b c d e f g) :=
  inferInstanceAs (Decidable (_ ∧ _))

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem no_two_mark_partition :
    ∀ a b c d e f g : Color, ¬ (marks a b c d e f g ∧ robust a b c d e f g) := by
  decide

#print axioms no_two_mark_partition

-- C5, consecutive prescribed mixed vertices 0,1,2.  Edges
-- a=01,b=12,c=23,d=34,e=40.  The unmarked vertices 3,4 are adjacent.
def fiveMarks (a b c d e : Color) : Prop := e ≠ a ∧ a ≠ b ∧ b ≠ c
instance (a b c d e : Color) : Decidable (fiveMarks a b c d e) :=
  inferInstanceAs (Decidable (_ ∧ _))

def fiveRobust (a b c d e : Color) : Prop :=
  primitive [e,a] [a,b] ∧ primitive [a,b] [b,c] ∧
  primitive [b,c] [c,d] ∧ primitive [c,d] [d,e] ∧
  primitive [d,e] [e,a]
instance (a b c d e : Color) : Decidable (fiveRobust a b c d e) :=
  inferInstanceAs (Decidable (_ ∧ _))

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem no_three_marks_c5 :
    ∀ a b c d e : Color, ¬ (fiveMarks a b c d e ∧ fiveRobust a b c d e) := by
  decide

#print axioms no_three_marks_c5

end TwoMarkedCactus40
