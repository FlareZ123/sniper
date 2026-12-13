import Std

namespace PrimeSevenFiber25

def F (a : Nat) : Nat := 1 + (a+1)^2/4

def inf : Nat := 10000

def initial : List Nat := [0, inf, inf, inf, inf, inf, inf]

def advance (E : List Nat) (j n : Nat) : List Nat :=
  (List.range 7).map fun r =>
    (List.range (n+1)).foldl (fun best k =>
      min best (E[(r+7-(j*k)%7)%7]! + n*n/4-k*(n-k))) inf

def losses (ns : List Nat) : List Nat :=
  (ns.zipIdx).foldl (fun E nk => advance E (nk.2+1) nk.1) initial

def check (ns : List Nat) (E : List Nat) (a : Nat) : Bool :=
  if E.any (fun e => e == inf) then true else
    let H := F a + (ns.map (fun n => n*n/4)).foldl (·+·) 0
    let mx := E.foldl max 0
    let L := (E.map (fun e => max e (mx-1))).foldl (·+·) 0
    let m := a + ns.foldl (·+·) 0
    let p := max 3 (max (H-mx+1) (max (F a+1) (ns.foldl max 0)))
    decide (F m + L <= 7*H+4) &&
       decide (F m <= (E.map (fun e => min p (H-e))).foldl (·+·) 0)

def profile (ns : List Nat) : Bool :=
  if (ns.filter (· > 0)).length > 3 then true else
    let E := losses ns
    (List.range 7).all (check ns E)

def batch (b c d : Nat) : Bool :=
  (List.range 8).all fun e => (List.range 8).all fun f => profile [b,c,d,e,f]

set_option maxRecDepth 10000
set_option maxHeartbeats 0

def dense (ns : List Nat) : Bool :=
  let s := (ns.filter (· > 0)).length
  let o := (ns.filter (· == 1)).length
  if s < 4 then true else
    let E := losses ns
    let mx := E.foldl max 0
    let L := (E.map (fun e => max e (mx-1))).foldl (·+·) 0
    let bound := (if s == 4 then [9,8,4,2,0] else [6,5,4,2,0,0])[o]!
    !(E.any (· == inf)) && decide (L <= bound)

def denseBatch (b : Nat) : Bool :=
  (List.range 3).all fun c => (List.range 3).all fun d =>
  (List.range 3).all fun e => (List.range 3).all fun f => dense [b,c,d,e,f]

theorem dense_0 : denseBatch 0 = true := by decide
theorem dense_1 : denseBatch 1 = true := by decide
theorem dense_2 : denseBatch 2 = true := by decide
theorem sparse_2_0_0 : batch 2 0 0 = true := by decide
theorem sparse_2_0_1 : batch 2 0 1 = true := by decide
theorem sparse_2_0_2 : batch 2 0 2 = true := by decide
theorem sparse_2_0_3 : batch 2 0 3 = true := by decide
theorem sparse_2_0_4 : batch 2 0 4 = true := by decide
theorem sparse_2_0_5 : batch 2 0 5 = true := by decide
theorem sparse_2_0_6 : batch 2 0 6 = true := by decide
theorem sparse_2_0_7 : batch 2 0 7 = true := by decide
theorem sparse_2_1_0 : batch 2 1 0 = true := by decide
theorem sparse_2_1_1 : batch 2 1 1 = true := by decide
theorem sparse_2_1_2 : batch 2 1 2 = true := by decide
theorem sparse_2_1_3 : batch 2 1 3 = true := by decide
theorem sparse_2_1_4 : batch 2 1 4 = true := by decide
theorem sparse_2_1_5 : batch 2 1 5 = true := by decide
theorem sparse_2_1_6 : batch 2 1 6 = true := by decide
theorem sparse_2_1_7 : batch 2 1 7 = true := by decide
theorem sparse_2_2_0 : batch 2 2 0 = true := by decide
theorem sparse_2_2_1 : batch 2 2 1 = true := by decide
theorem sparse_2_2_2 : batch 2 2 2 = true := by decide
theorem sparse_2_2_3 : batch 2 2 3 = true := by decide
theorem sparse_2_2_4 : batch 2 2 4 = true := by decide
theorem sparse_2_2_5 : batch 2 2 5 = true := by decide
theorem sparse_2_2_6 : batch 2 2 6 = true := by decide
theorem sparse_2_2_7 : batch 2 2 7 = true := by decide
theorem sparse_2_3_0 : batch 2 3 0 = true := by decide
theorem sparse_2_3_1 : batch 2 3 1 = true := by decide
theorem sparse_2_3_2 : batch 2 3 2 = true := by decide
theorem sparse_2_3_3 : batch 2 3 3 = true := by decide
theorem sparse_2_3_4 : batch 2 3 4 = true := by decide
theorem sparse_2_3_5 : batch 2 3 5 = true := by decide
theorem sparse_2_3_6 : batch 2 3 6 = true := by decide
theorem sparse_2_3_7 : batch 2 3 7 = true := by decide
theorem sparse_2_4_0 : batch 2 4 0 = true := by decide
theorem sparse_2_4_1 : batch 2 4 1 = true := by decide
theorem sparse_2_4_2 : batch 2 4 2 = true := by decide
theorem sparse_2_4_3 : batch 2 4 3 = true := by decide
theorem sparse_2_4_4 : batch 2 4 4 = true := by decide
theorem sparse_2_4_5 : batch 2 4 5 = true := by decide
theorem sparse_2_4_6 : batch 2 4 6 = true := by decide
theorem sparse_2_4_7 : batch 2 4 7 = true := by decide
theorem sparse_2_5_0 : batch 2 5 0 = true := by decide
theorem sparse_2_5_1 : batch 2 5 1 = true := by decide
theorem sparse_2_5_2 : batch 2 5 2 = true := by decide
theorem sparse_2_5_3 : batch 2 5 3 = true := by decide
theorem sparse_2_5_4 : batch 2 5 4 = true := by decide
theorem sparse_2_5_5 : batch 2 5 5 = true := by decide
theorem sparse_2_5_6 : batch 2 5 6 = true := by decide
theorem sparse_2_5_7 : batch 2 5 7 = true := by decide
theorem sparse_2_6_0 : batch 2 6 0 = true := by decide
theorem sparse_2_6_1 : batch 2 6 1 = true := by decide
theorem sparse_2_6_2 : batch 2 6 2 = true := by decide
theorem sparse_2_6_3 : batch 2 6 3 = true := by decide
theorem sparse_2_6_4 : batch 2 6 4 = true := by decide
theorem sparse_2_6_5 : batch 2 6 5 = true := by decide
theorem sparse_2_6_6 : batch 2 6 6 = true := by decide
theorem sparse_2_6_7 : batch 2 6 7 = true := by decide
theorem sparse_2_7_0 : batch 2 7 0 = true := by decide
theorem sparse_2_7_1 : batch 2 7 1 = true := by decide
theorem sparse_2_7_2 : batch 2 7 2 = true := by decide
theorem sparse_2_7_3 : batch 2 7 3 = true := by decide
theorem sparse_2_7_4 : batch 2 7 4 = true := by decide
theorem sparse_2_7_5 : batch 2 7 5 = true := by decide
theorem sparse_2_7_6 : batch 2 7 6 = true := by decide
theorem sparse_2_7_7 : batch 2 7 7 = true := by decide
end PrimeSevenFiber25
