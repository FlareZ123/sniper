import Std

namespace CLZDiagonal55

-- A monotone path through a degree class can be represented by a sequence
-- of component labels, with `none` denoting a cut vertex. A label change
-- requires a cut vertex in between. We count maximal runs of some labels.
def admissible : List (Option Nat) -> Prop
  | [] => True
  | [_] => True
  | x :: y :: xs => (x.isSome -> y.isSome -> x = y) /\ admissible (y :: xs)

def separators : List (Option Nat) -> Nat
  | [] => 0
  | none :: xs => separators xs + 1
  | some _ :: xs => separators xs

def runs : List (Option Nat) -> Nat
  | [] => 0
  | none :: xs => runs xs
  | some _ :: [] => 1
  | some _ :: none :: xs => 1 + runs (none :: xs)
  | some x :: some y :: xs => (if x = y then 0 else 1) + runs (some y :: xs)

-- A component run can only begin at the start or immediately after a cut.
theorem runs_le_separators_aux (xs : List (Option Nat)) (h : admissible xs) :
    runs xs <= separators xs + (if xs.head?.join.isSome then 1 else 0) := by
  match xs with
  | [] => simp [runs,separators]
  | [none] => simp [runs,separators]
  | [some x] => simp [runs,separators]
  | none :: y :: ys =>
    have ih := runs_le_separators_aux (y :: ys) (by exact h.2)
    cases y <;> simp [runs,separators] at ih ⊢ <;> omega
  | some x :: none :: ys =>
    have ih := runs_le_separators_aux (none :: ys) (by exact h.2)
    simp [runs,separators] at ih ⊢; omega
  | some x :: some y :: ys =>
    have heq : x = y := by simpa using h.1 (by simp) (by simp)
    subst y
    have ih := runs_le_separators_aux (some x :: ys) (by exact h.2)
    simp [runs,separators] at ih ⊢; omega

theorem runs_le_separators (xs : List (Option Nat)) (h : admissible xs) :
    runs xs <= separators xs + 1 := by
  have ih := runs_le_separators_aux xs h
  by_cases e : xs.head?.join.isSome <;> simp_all <;> omega

-- If the separator itself contains one endpoint of the inserted edge,
-- the obstruction cannot improve under any of the possible degree changes.
-- q = number of lost separator vertices, p = number of added vertices
-- put into the new separator, l = number of old components lost by deletion.
theorem separator_obstruction_persists (c s r q p l : Nat)
    (hc : c >= s + r + 2) (hq : q <= s) (hl : l <= c)
    (loss : l + p <= q) :
    c-l >= (s-q+p) + r + 2 := by omega

-- At most one nontrivial component, and enough singleton witnesses,
-- yield the two-class degree budget used in the analytic density bound.
theorem degree_budget (a b d r : Nat)
    (ha : a <= (r+2)*d) (hb : b <= d+r+3) :
    a+b <= (r+3)*(d+1) := by
  have h1 : (r+3)*(d+1) = (r+2)*d + d+r+3 := by
    simp [Nat.add_mul, Nat.mul_add]; omega
  omega

#print axioms runs_le_separators
#print axioms separator_obstruction_persists
#print axioms degree_budget
end CLZDiagonal55
