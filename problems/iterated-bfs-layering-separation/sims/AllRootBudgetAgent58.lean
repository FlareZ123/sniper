import Std

set_option maxRecDepth 10000
set_option maxHeartbeats 0

namespace AllRootBudgetAgent58

def choose : Nat → Nat → Nat
  | _, 0 => 1
  | 0, _ + 1 => 0
  | n+1, k+1 => choose n k + choose n (k+1)

def L : Rat := 497 / 250

def coeff (j : Nat) : Rat :=
  match j with
  | 2 => 3*L
  | 3 => -2+L/6+3*L*L/4
  | 4 => -(1/6:Rat)-3*L/2
  | 5 => 3/4
  | _ => 0

def taylorCoeff (i k : Nat) : Rat :=
  let lo := L*(i:Rat)/32
  let h := L/32
  (List.range 6).foldl (fun s j =>
    if k ≤ j then s + coeff j * (choose j k : Rat) * lo^(j-k) * h^k else s) 0

def bernCoeff (i j : Nat) : Rat :=
  (List.range (j+1)).foldl (fun s k =>
    s + taylorCoeff i k * (choose j k : Rat) / (choose 5 k : Rat)) 0

def coeffList : List Rat := (List.range 32).flatMap (fun i => (List.range 6).map (bernCoeff i))

-- All exact rational Bernstein coefficients are below eight.
-- `decide` reduces the finite calculation in the kernel; no native_decide.
theorem certificate : coeffList.all (fun r => decide (r < 8)) = true := by decide +kernel

-- Purely arithmetic companion for the graph-side budget.
theorem budget_add (v m prev slack : Nat)
    (h : m = prev + (v-1) + slack) (hv : 1 ≤ v) :
    m + 1 = prev + v + slack := by omega

#print axioms certificate
#print axioms budget_add
end AllRootBudgetAgent58
