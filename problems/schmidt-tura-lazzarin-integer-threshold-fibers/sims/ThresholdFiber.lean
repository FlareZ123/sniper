import Std
set_option maxRecDepth 100000
set_option maxHeartbeats 0

/-- Exact reverse ratio recurrence, using unreduced numerator and denominator.
    The mathematical proof of completeness is in the accompanying manuscript. -/
def reverseCount (k P Q : Nat) : Nat → Nat
  | 0 => if P % Q == 0 then 1 else 0
  | fuel + 1 =>
    let base := if P % Q == 0 then 1 else 0
    let K := k * (k + 1)
    if k <= 1 || (k - 1) * P < K * Q then base
    else
      let m := ((k - 1) * P - K * Q) / ((k - 1) * Q)
      base + (List.range (m + 1)).foldl (fun acc a =>
        let v := P - a * Q
        acc + reverseCount k (K * v) (K * Q + v) fuel) 0

def count (k : Nat) : Nat := reverseCount k (k * (k + 1)) 1 (k - 1)

theorem smallFiberCounts : (List.range 6).map (fun i => count (i + 1)) = [1,2,4,5,10,11] := by
  decide +kernel

#print axioms smallFiberCounts
