import Std

namespace CircularVerticalStrip71

-- The exact weighted closed-walk transfer calculation, without using the formula.
def step (n : Nat) (d : Array Nat) : Array Nat := Id.run do
  let mut e := Array.replicate (n * (n + 1)) 0
  for i in [:n] do
    for j in [:n] do
      if i ≤ j + 1 then
        let c := if i < n - 1 && i ≤ j then 1 else 0
        for k in [:n+1-c] do
          let idx := j * (n+1) + k + c
          e := e.set! idx (e[idx]! + d[i*(n+1)+k]!)
  return e

def transfer (n : Nat) : Array Nat := Id.run do
  let mut out := Array.replicate (n+1) 0
  for s in [:n] do
    let mut d := (Array.replicate (n*(n+1)) 0).set! (s*(n+1)) 1
    for _ in [:n] do
      d := step n d
    for k in [:n+1] do
      out := out.set! k (out[k]! + d[s*(n+1)+k]!)
  return out

def binom : Nat → Nat → Nat
  | _, 0 => 1
  | 0, _+1 => 0
  | n+1, k+1 => binom n k + binom n (k+1)

def closed (n k : Nat) : Int :=
  (k : Int) * (binom n k : Int)^2 + 2 * (binom n k : Int) * (binom (n-1) k : Int) - (binom (2*n) (2*k) : Int)

def diagCount (n : Nat) : Nat :=
  (transfer n).toList.zipIdx.foldl (fun s (a,k) => s + a*2^k) 0

def agrees (n : Nat) : Bool :=
  (List.range (n+1)).all fun k => ((transfer n)[k]! : Int) == closed n k

-- Independent finite checks; the infinite theorem is the formal-series proof.
set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem transfer_closed_small : (List.range 7 |>.drop 1).all agrees = true := by native_decide

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem source_six : ([1,2,3,4,5,6].map diagCount) = [1,9,65,449,3009,19721] := by native_decide

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem next_four : ([7,8,9,10].map diagCount) = [127105,808705,5093249,31815433] := by native_decide

#print axioms transfer_closed_small
#print axioms source_six
#print axioms next_four
end CircularVerticalStrip71
