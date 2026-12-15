import Std

namespace ThresholdSwitch51

def lowCount : List Bool → Nat
  | [] => 0
  | t :: ts => (if t then 0 else 1) + lowCount ts

def hlCount (s : Bool) : List Bool → Nat
  | [] => 0
  | t :: ts => (if s && !t then 1 else 0) + hlCount t ts

def lhCount (s : Bool) : List Bool → Nat
  | [] => 0
  | t :: ts => (if !s && t then 1 else 0) + lhCount t ts

def hlFar (s : Bool) : List Bool → Nat
  | [] => 0
  | t :: ts => (if s && !t then lowCount ts else 0) + hlFar t ts

def lhFar (s : Bool) : List Bool → Nat
  | [] => 0
  | t :: ts => (if !s && t then lowCount ts else 0) + lhFar t ts

/-- The subtracted bottom charge plus all later low charges telescope exactly. -/
theorem weighted_crossing (s : Bool) (xs : List Bool) :
    hlFar s xs + hlCount s xs = lhFar s xs + (if s then lowCount xs else 0) := by
  induction xs generalizing s with
  | nil => cases s <;> rfl
  | cons t ts ih =>
    have h := ih t
    cases s <;> cases t <;> simp [hlFar, hlCount, lhFar, lowCount] at * <;> omega

def lastHigh (s : Bool) : List Bool → Nat
  | [] => if s then 1 else 0
  | t :: ts => lastHigh t ts

def highRuns (s : Bool) (xs : List Bool) : Nat := (if s then 1 else 0) + lhCount s xs

/-- Count high runs by exits and the final indicator. -/
theorem highRuns_exits (s : Bool) (xs : List Bool) :
    highRuns s xs = hlCount s xs + lastHigh s xs := by
  induction xs generalizing s with
  | nil => cases s <;> rfl
  | cons t ts ih =>
    have h := ih t
    cases s <;> cases t <;> simp [highRuns, hlCount, lhCount, lastHigh] at * <;> omega

/-- Removing a subcount and adding the reverse crossing count is exact. -/
theorem switched_core (q removed added exits initialLow : Nat)
    (hr : removed ≤ q) (ht : removed + exits = added + initialLow) :
    q - removed + added + initialLow = q + exits := by omega

/-- Left endpoint-gap residual remains nonnegative even in its negative branch. -/
theorem left_residual (s h d : Nat) (firstLow lastLow : Bool)
    (hr : h ≤ s+1) (hend : lastLow = true → h ≤ s)
    (hd : firstLow = true → 1 ≤ d) :
    0 ≤ (s : Int) + 1 - h + (if lastLow then 0 else d : Nat) - (if firstLow then 1 else 0) := by
  cases firstLow <;> cases lastLow <;> simp_all <;> omega

/-- Weight budget for the lambda0=2 branch, both endpoint orders. -/
theorem upper_budget (m s h g d : Nat) (c : Int)
    (hs : s+1 ≤ m) (hg : g+d ≤ 2*m) (hc : c ≤ 1)
    (hh : h=0 → c ≤ 0) :
    (s : Int)+1-h+g+d+c ≤ 3*m := by
  by_cases hz : h=0
  · have := hh hz; omega
  · omega

/-- A witness has one more retained long charge than its full score. -/
theorem strict_witness (k L H mu : Nat) :
    let d := mu*H+k+L
    d+2-k-L = mu*H+2 := by omega

#print axioms weighted_crossing
#print axioms highRuns_exits
#print axioms switched_core
#print axioms left_residual
#print axioms upper_budget
#print axioms strict_witness
end ThresholdSwitch51
