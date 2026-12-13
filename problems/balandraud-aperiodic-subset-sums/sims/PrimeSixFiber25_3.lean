import Std
namespace PrimeSixFiber25

def F (a : Nat) : Nat := 1 + (a+1)^2/4
def inf : Nat := 10000
def initial : List Nat := [0, inf, inf, inf, inf, inf]
def advance (E : List Nat) (j n : Nat) : List Nat :=
  (List.range 6).map fun r =>
    (List.range (n+1)).foldl (fun best k =>
      min best (E[(r+6-(j*k)%6)%6]! + n*n/4-k*(n-k))) inf
def losses (ns : List Nat) : List Nat :=
  (ns.zipIdx).foldl (fun E nk => advance E (nk.2+1) nk.1) initial
def check (ns : List Nat) (E : List Nat) (a : Nat) : Bool :=
  if E.any (fun e => e == inf) then true else
    let H := F a + (ns.map (fun n => n*n/4)).foldl (·+·) 0
    let mx := E.foldl max 0
    let L := (E.map (fun e => max e (mx-1))).foldl (·+·) 0
    let m := a + ns.foldl (·+·) 0
    let p0 := max 5 (max (H-mx+1) (max (F a+1) (ns.foldl max 0)))
    let z := (ns.filter (· == 0)).length
    let expandable := (a+1 >= 5 || ns.any (· >= 5))
    decide (F m + L <= 6*H) ||
      (decide (p0 > (F m-1)/3) &&
       (!expandable || decide (F m + L <= 6*H+6*z)))
def profile (ns : List Nat) : Bool :=
  if !(ns.any (· == 0)) then true else
    let E := losses ns
    (List.range 6).all (check ns E)
def batch (b c d : Nat) : Bool :=
  (List.range 7).all fun e => (List.range 7).all fun f => profile [b,c,d,e,f]
set_option maxRecDepth 10000
set_option maxHeartbeats 0
theorem batch_3_0_0 : batch 3 0 0 = true := by decide
theorem batch_3_0_1 : batch 3 0 1 = true := by decide
theorem batch_3_0_2 : batch 3 0 2 = true := by decide
theorem batch_3_0_3 : batch 3 0 3 = true := by decide
theorem batch_3_0_4 : batch 3 0 4 = true := by decide
theorem batch_3_0_5 : batch 3 0 5 = true := by decide
theorem batch_3_0_6 : batch 3 0 6 = true := by decide
theorem batch_3_1_0 : batch 3 1 0 = true := by decide
theorem batch_3_1_1 : batch 3 1 1 = true := by decide
theorem batch_3_1_2 : batch 3 1 2 = true := by decide
theorem batch_3_1_3 : batch 3 1 3 = true := by decide
theorem batch_3_1_4 : batch 3 1 4 = true := by decide
theorem batch_3_1_5 : batch 3 1 5 = true := by decide
theorem batch_3_1_6 : batch 3 1 6 = true := by decide
theorem batch_3_2_0 : batch 3 2 0 = true := by decide
theorem batch_3_2_1 : batch 3 2 1 = true := by decide
theorem batch_3_2_2 : batch 3 2 2 = true := by decide
theorem batch_3_2_3 : batch 3 2 3 = true := by decide
theorem batch_3_2_4 : batch 3 2 4 = true := by decide
theorem batch_3_2_5 : batch 3 2 5 = true := by decide
theorem batch_3_2_6 : batch 3 2 6 = true := by decide
theorem batch_3_3_0 : batch 3 3 0 = true := by decide
theorem batch_3_3_1 : batch 3 3 1 = true := by decide
theorem batch_3_3_2 : batch 3 3 2 = true := by decide
theorem batch_3_3_3 : batch 3 3 3 = true := by decide
theorem batch_3_3_4 : batch 3 3 4 = true := by decide
theorem batch_3_3_5 : batch 3 3 5 = true := by decide
theorem batch_3_3_6 : batch 3 3 6 = true := by decide
theorem batch_3_4_0 : batch 3 4 0 = true := by decide
theorem batch_3_4_1 : batch 3 4 1 = true := by decide
theorem batch_3_4_2 : batch 3 4 2 = true := by decide
theorem batch_3_4_3 : batch 3 4 3 = true := by decide
theorem batch_3_4_4 : batch 3 4 4 = true := by decide
theorem batch_3_4_5 : batch 3 4 5 = true := by decide
theorem batch_3_4_6 : batch 3 4 6 = true := by decide
theorem batch_3_5_0 : batch 3 5 0 = true := by decide
theorem batch_3_5_1 : batch 3 5 1 = true := by decide
theorem batch_3_5_2 : batch 3 5 2 = true := by decide
theorem batch_3_5_3 : batch 3 5 3 = true := by decide
theorem batch_3_5_4 : batch 3 5 4 = true := by decide
theorem batch_3_5_5 : batch 3 5 5 = true := by decide
theorem batch_3_5_6 : batch 3 5 6 = true := by decide
theorem batch_3_6_0 : batch 3 6 0 = true := by decide
theorem batch_3_6_1 : batch 3 6 1 = true := by decide
theorem batch_3_6_2 : batch 3 6 2 = true := by decide
theorem batch_3_6_3 : batch 3 6 3 = true := by decide
theorem batch_3_6_4 : batch 3 6 4 = true := by decide
theorem batch_3_6_5 : batch 3 6 5 = true := by decide
theorem batch_3_6_6 : batch 3 6 6 = true := by decide
end PrimeSixFiber25
