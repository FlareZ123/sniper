import Std.Tactic

namespace GoldenCoverMerge2

def bit (b : Bool) : Nat := if b then 1 else 0

def free (selected : Bool) : Nat := if selected then 0 else 1

/-- The selected endpoints of a cover edge cannot both be selected. -/
theorem privatePairExponent (u v : Bool) (h : ¬ (u = true ∧ v = true)) :
    free u + free v = 1 + free (u || v) := by
  cases u <;> cases v <;> simp [free] at *

/-- Equality of contributions for a pair of private leaves and their merged vertex. -/
theorem privatePairFactor (y : Int) (u v : Bool) (h : ¬ (u = true ∧ v = true)) :
    y ^ free u * y ^ free v = y * y ^ free (u || v) := by
  cases u <;> cases v <;> simp [free, Int.pow_succ] at *

def countL (xs : List (Bool × Bool)) : Nat :=
  (xs.map (fun p => bit p.1)).sum

def countR (xs : List (Bool × Bool)) : Nat :=
  (xs.map (fun p => bit p.2)).sum

def countU (xs : List (Bool × Bool)) : Nat :=
  (xs.map (fun p => bit (p.1 && p.2))).sum

/-- Exact local union conditions on the uncovered counts of any category. -/
theorem unionBudget (xs : List (Bool × Bool)) :
    countU xs ≤ countL xs ∧ countU xs ≤ countR xs ∧
      countL xs + countR xs ≤ xs.length + countU xs := by
  induction xs with
  | nil => simp [countL, countR, countU]
  | cons p xs ih =>
    obtain ⟨hl, hr, hsum⟩ := ih
    rcases p with ⟨a,b⟩
    cases a <;> cases b <;>
      simp [countL, countR, countU, bit] at * <;> omega

/-- Each child meeting the loss threshold consumes at least that threshold. -/
theorem lossThreshold (xs : List Nat) (d : Nat) :
    (xs.filter (fun x => d ≤ x)).length * d ≤ xs.sum := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    by_cases h : d ≤ x
    · simp [h, Nat.add_mul]
      omega
    · simp [h]
      omega

/-- A budget and the threshold counting inequality give the exact floor bound. -/
theorem lossFloor (xs : List Nat) (d B : Nat) (hd : 0 < d)
    (hB : xs.sum ≤ B) :
    (xs.filter (fun x => d ≤ x)).length ≤ B / d := by
  have h := Nat.le_trans (lossThreshold xs d) hB
  exact (Nat.le_div_iff_mul_le hd).2 h

/-- Multiplication by X in Z[X]/(X^4+3X^2+1). -/
def mx (a : Int × Int × Int × Int) : Int × Int × Int × Int :=
  (-a.2.2.2, a.1, a.2.1 - 3*a.2.2.2, a.2.2.1)

/-- X is a unit; the inverse follows from X^4+3X^2+1=0. -/
def ix (a : Int × Int × Int × Int) : Int × Int × Int × Int :=
  (a.2.1, a.2.2.1 - 3*a.1, a.2.2.2, -a.1)

theorem ix_mx (a : Int × Int × Int × Int) : ix (mx a) = a := by
  rcases a with ⟨a,b,c,d⟩
  simp [ix,mx]
  omega

theorem mx_ix (a : Int × Int × Int × Int) : mx (ix a) = a := by
  rcases a with ⟨a,b,c,d⟩
  simp [ix,mx]
  omega

end GoldenCoverMerge2
