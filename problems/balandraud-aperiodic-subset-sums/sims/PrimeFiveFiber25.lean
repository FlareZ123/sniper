import Std

/- Exact finite certificate for the zero-bin case of the order-5p bound.
   No native_decide, external solver, or sorry is used. -/
namespace PrimeFiveFiber25

def F (a : Nat) : Nat := 1 + (a+1)^2/4

def inf : Nat := 1000

def initial : List Nat := [0, inf, inf, inf, inf]

def advance (E : List Nat) (j n : Nat) : List Nat :=
  (List.range 5).map fun r =>
    (List.range (n+1)).foldl (fun best k =>
      min best (E[(r+5-(j*k)%5)%5]! + n*n/4-k*(n-k))) inf

def losses (b c d : Nat) : List Nat :=
  advance (advance (advance initial 1 b) 2 c) 3 d

def check (a b c d : Nat) : Bool :=
  let E := losses b c d
  if E.any (fun e => e == inf) then true else
    let H := F a + b*b/4 + c*c/4 + d*d/4
    let p := max 3 (H-(E.foldl max 0)+1)
    decide (F (a+b+c+d) <= (E.map (fun e => min p (H-e))).foldl (·+·) 0)

def batch (a b : Nat) : Bool :=
  (List.range 7).all fun c => (List.range 7).all fun d => check a b c d

set_option maxRecDepth 10000
set_option maxHeartbeats 0
theorem batch_0_0 : batch 0 0 = true := by decide
theorem batch_0_1 : batch 0 1 = true := by decide
theorem batch_0_2 : batch 0 2 = true := by decide
theorem batch_0_3 : batch 0 3 = true := by decide
theorem batch_0_4 : batch 0 4 = true := by decide
theorem batch_0_5 : batch 0 5 = true := by decide
theorem batch_0_6 : batch 0 6 = true := by decide
theorem batch_1_0 : batch 1 0 = true := by decide
theorem batch_1_1 : batch 1 1 = true := by decide
theorem batch_1_2 : batch 1 2 = true := by decide
theorem batch_1_3 : batch 1 3 = true := by decide
theorem batch_1_4 : batch 1 4 = true := by decide
theorem batch_1_5 : batch 1 5 = true := by decide
theorem batch_1_6 : batch 1 6 = true := by decide
theorem batch_2_0 : batch 2 0 = true := by decide
theorem batch_2_1 : batch 2 1 = true := by decide
theorem batch_2_2 : batch 2 2 = true := by decide
theorem batch_2_3 : batch 2 3 = true := by decide
theorem batch_2_4 : batch 2 4 = true := by decide
theorem batch_2_5 : batch 2 5 = true := by decide
theorem batch_2_6 : batch 2 6 = true := by decide
theorem batch_3_0 : batch 3 0 = true := by decide
theorem batch_3_1 : batch 3 1 = true := by decide
theorem batch_3_2 : batch 3 2 = true := by decide
theorem batch_3_3 : batch 3 3 = true := by decide
theorem batch_3_4 : batch 3 4 = true := by decide
theorem batch_3_5 : batch 3 5 = true := by decide
theorem batch_3_6 : batch 3 6 = true := by decide
theorem batch_4_0 : batch 4 0 = true := by decide
theorem batch_4_1 : batch 4 1 = true := by decide
theorem batch_4_2 : batch 4 2 = true := by decide
theorem batch_4_3 : batch 4 3 = true := by decide
theorem batch_4_4 : batch 4 4 = true := by decide
theorem batch_4_5 : batch 4 5 = true := by decide
theorem batch_4_6 : batch 4 6 = true := by decide
theorem batch_5_0 : batch 5 0 = true := by decide
theorem batch_5_1 : batch 5 1 = true := by decide
theorem batch_5_2 : batch 5 2 = true := by decide
theorem batch_5_3 : batch 5 3 = true := by decide
theorem batch_5_4 : batch 5 4 = true := by decide
theorem batch_5_5 : batch 5 5 = true := by decide
theorem batch_5_6 : batch 5 6 = true := by decide

end PrimeFiveFiber25
