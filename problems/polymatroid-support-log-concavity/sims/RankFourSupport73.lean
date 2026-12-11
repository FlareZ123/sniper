import Std
set_option warningAsError true
set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace RankFourSupport73

/-- Necessary and sufficient conditions on a normalized submodular rank
function on three nonloop coordinates, with total rank four and feasible
full support. The arguments are the three singleton ranks and the three
pair ranks (12,13,23). -/
def valid (a b c ab ac bc : Nat) : Bool :=
  decide (1 ≤ a ∧ a ≤ 4 ∧ 1 ≤ b ∧ b ≤ 4 ∧ 1 ≤ c ∧ c ≤ 4 ∧
    max 2 (max a b) ≤ ab ∧ ab ≤ min 4 (a+b) ∧
    max 2 (max a c) ≤ ac ∧ ac ≤ min 4 (a+c) ∧
    max 2 (max b c) ≤ bc ∧ bc ≤ min 4 (b+c) ∧
    a+bc ≥ 4 ∧ b+ac ≥ 4 ∧ c+ab ≥ 4 ∧
    ab+ac ≥ 4+a ∧ ab+bc ≥ 4+b ∧ ac+bc ≥ 4+c)

def pairCount (a b ab : Nat) : Nat :=
  ((List.range a).flatMap fun i => (List.range b).map fun j =>
    if i+j+2 ≤ ab then 1 else 0).sum

def topCount (a b c ab ac bc : Nat) : Nat :=
  1 + (if a ≥ 2 ∧ ab ≥ 3 ∧ ac ≥ 3 then 1 else 0) +
      (if b ≥ 2 ∧ ab ≥ 3 ∧ bc ≥ 3 then 1 else 0) +
      (if c ≥ 2 ∧ ac ≥ 3 ∧ bc ≥ 3 then 1 else 0)

/-- The arrowhead Hessian condition after multiplying out the
three positive singleton ranks. -/
def gapOK (a b c ab ac bc : Nat) : Bool :=
  let q1 := a * pairCount b c bc
  let q2 := b * pairCount a c ac
  let q3 := c * pairCount a b ab
  let t := topCount a b c ab ac bc
  decide (2*(q1*q2+q1*q3+q2*q3) ≥ q1*q1+q2*q2+q3*q3+3*t*a*b*c)

def vals : List Nat := [1,2,3,4]

def rank4Check : Bool :=
  vals.all fun a => vals.all fun b => vals.all fun c =>
    vals.all fun ab => vals.all fun ac => vals.all fun bc =>
      !valid a b c ab ac bc || gapOK a b c ab ac bc

/-- This is kernel reduction of a finite 4^6-case check; no native_decide. -/
theorem rank4_check : rank4Check = true := by decide

#print axioms rank4_check
#eval rank4Check
end RankFourSupport73
