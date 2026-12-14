import Std

namespace KEExtrema33

-- A free strongly connected component has positive integral weight 1+a.
-- Concentrating all excess weights maximizes the sum of their squares.
def sqsum : List Nat → Nat
  | [] => 0
  | a :: xs => a*a + sqsum xs

theorem sqsum_le (xs : List Nat) : sqsum xs ≤ xs.sum * xs.sum := by
  induction xs with
  | nil => simp [sqsum]
  | cons a xs ih =>
    simp only [sqsum, List.sum_cons]
    calc
      a*a + sqsum xs ≤ a*a + xs.sum*xs.sum := Nat.add_le_add_left ih _
      _ ≤ (a+xs.sum)*(a+xs.sum) := by
        simp only [Nat.add_mul, Nat.mul_add]
        omega

-- The count of permissible free-pair edges is at most one per
-- unordered pair of vertices of distinct components, excluding each
-- compatible incomparable component pair. The displayed capacity is
-- the resulting square-sum term, after dropping its nonnegative slack.
theorem compressed_capacity (r s : Nat) (hs : s + 3 ≤ 2*r) :
    s*s + 3*s ≤ 2*s*r := by
  have h := Nat.mul_le_mul_left s hs
  simpa only [Nat.mul_add, Nat.mul_comm, Nat.mul_left_comm, Nat.mul_assoc] using h

theorem component_capacity (r f k s squareSum : Nat)
    (hs : s+3 ≤ 2*r)
    (hq : squareSum ≤ k+2*s+s*s) :
    2*f*r + squareSum + k+s ≤ 2*(f+s)*r + 2*k := by
  have h := compressed_capacity r s hs
  simp only [Nat.add_mul, Nat.mul_add] at *
  omega

-- One matched pair is selected at every free position in a maximum
-- independent set. An edge not in the fixed matching excludes one
-- pair of Boolean choices (or a unary choice if an unmatched endpoint
-- is present). The all-zero choice corresponds to the fixed maximum set.
inductive Constraint (n : Nat)
  | impl (i j : Fin n)
  | conflict (i j : Fin n)
  | forceZero (i : Fin n)

def selected (x : Fin n → Bool) (i : Fin n) : Prop := x i = true

def holds (x : Fin n → Bool) : Constraint n → Prop
  | .impl i j => selected x i → selected x j
  | .conflict i j => ¬ (selected x i ∧ selected x j)
  | .forceZero i => ¬ selected x i

def join (x y : Fin n → Bool) : Fin n → Bool := fun i => x i || y i

def meet (x y : Fin n → Bool) : Fin n → Bool := fun i => x i && y i

theorem holds_meet (x y : Fin n → Bool) (c : Constraint n)
    (hx : holds x c) (hy : holds y c) : holds (meet x y) c := by
  cases c <;> simp [holds, meet, selected] at * <;> grind

-- The union of two implication-closed feasible choices cannot fail an
-- implication or a terminal restriction; only a cross-conflict can fail.
theorem join_violation_conflict (x y : Fin n → Bool) (c : Constraint n)
    (hx : holds x c) (hy : holds y c) (h : ¬ holds (join x y) c) :
    ∃ i j, c = .conflict i j ∧
      ((selected x i ∧ selected y j) ∨ (selected y i ∧ selected x j)) := by
  cases c <;> simp [holds, join, selected] at * <;> grind

-- In the unequal-shore case, fix the E endpoint of each nonmatching
-- edge to zero. Every other variable can be chosen independently.
def killed : Constraint n → Fin n
  | .impl i _ => i
  | .conflict i _ => i
  | .forceZero i => i

theorem holds_killed_zero (x : Fin n → Bool) (c : Constraint n)
    (h : x (killed c) = false) : holds x c := by
  cases c <;> simp [holds, killed, selected] at * <;> grind

-- At least two Boolean solutions unless all free coordinates are forced.
-- If a variable has no outgoing implication/terminal restriction, the
-- singleton choice is a feasible solution (distinct endpoints assumed).
def one (i : Fin n) : Fin n → Bool := fun j => decide (i = j)

theorem singleton_feasible (i : Fin n) (c : Constraint n)
    (h : match c with
      | .impl a b => a ≠ i ∨ a = b
      | .conflict a b => a ≠ b
      | .forceZero a => a ≠ i) : holds (one i) c := by
  cases c <;> simp [holds, one, selected] at * <;> grind

end KEExtrema33

#print axioms KEExtrema33.sqsum_le
#print axioms KEExtrema33.compressed_capacity
#print axioms KEExtrema33.component_capacity
#print axioms KEExtrema33.holds_meet
#print axioms KEExtrema33.join_violation_conflict
#print axioms KEExtrema33.holds_killed_zero
#print axioms KEExtrema33.singleton_feasible
