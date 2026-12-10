import Std
namespace YuDet15List53
set_option warningAsError true
set_option maxHeartbeats 0
set_option maxRecDepth 20000

def partitions : Nat → Nat → Nat → List (List Nat)
| 0, t, _ => if t=0 then [[]] else []
| n+1, t, u => (List.range (min u t + 1)).flatMap fun a =>
    if t-a ≤ n*a then (partitions n (t-a) a).map (fun r => a::r) else []

def elementary (xs : List Nat) : List Int :=
  xs.foldl (fun e x => List.zipWith (fun a b => a + Int.ofNat x*b) e (0::e)) [1,0,0,0,0,0,0]

def pairs : List Nat := (List.range 64).filter (fun a => (List.range 6).countP (fun i => a.testBit i) == 2)

def matrix (xs : List Nat) : List (List Int) :=
  pairs.map fun p => pairs.map fun q =>
    if p &&& q != 0 then 0 else
      ((List.range 6).filter (fun i => !(p ||| q).testBit i)).foldl (fun r i => r+Int.ofNat (xs[i]?.getD 0)) 0

-- Find the first nonzero entry in column 0. Return row, other rows, and
-- parity sign of moving the selected row to the top by adjacent swaps.
def pivotRow : List (List Int) → Option (List Int × List (List Int) × Int)
| [] => none
| r::rs => if r.headD 0 != 0 then some (r,rs,1) else
    match pivotRow rs with
    | none => none
    | some (p,others,s) => some (p,r::others,-s)

def nextRows (p : List Int) (prev : Int) (rs : List (List Int)) : Option (List (List Int)) :=
  rs.mapM fun r =>
    (List.zipWith (fun a b => p.headD 0*a - r.headD 0*b) r.tail p.tail).mapM fun x =>
      if prev != 0 && x % prev == 0 then some (x / prev) else none

def bareiss : Nat → Int → List (List Int) → Option Int
| 0, _, _ => none
| fuel+1, prev, a => match a with
    | [] => some 1
    | [r] => some (r.headD 0)
    | _ => match pivotRow a with
      | none => some 0
      | some (p,rs,sign) => do
        let b ← nextRows p prev rs
        let d ← bareiss fuel (p.headD 0) b
        pure (sign*d)

def det (a : List (List Int)) : Option Int := bareiss (a.length+1) 1 a

def formula (xs : List Nat) : Int :=
  let e := elementary xs
  let s := e[1]?.getD 0
  let p := e[2]?.getD 0
  let t := e[3]?.getD 0
  let r := e[4]?.getD 0
  let u := e[5]?.getD 0
  let v := e[6]?.getD 0
  (-9216) * (12*s^3*v^2 - 4*s^2*p*u*v + s^2*t*u^2 - 4*s*r*u^2 + 12*u^3)

def check (xs : List Nat) : Bool := det (matrix xs) == some (formula xs)

theorem partition_count : (partitions 6 15 15).length = 110 := by decide
theorem matrix_size : pairs.length = 15 := by decide
#eval (partitions 6 15 15).all check

theorem check_batch_0 : ((partitions 6 15 15).drop 0 |>.take 10).all check = true := by decide +kernel
theorem check_batch_1 : ((partitions 6 15 15).drop 10 |>.take 10).all check = true := by decide +kernel
theorem check_batch_2 : ((partitions 6 15 15).drop 20 |>.take 10).all check = true := by decide +kernel
theorem check_batch_3 : ((partitions 6 15 15).drop 30 |>.take 10).all check = true := by decide +kernel
theorem check_batch_4 : ((partitions 6 15 15).drop 40 |>.take 10).all check = true := by decide +kernel
theorem check_batch_5 : ((partitions 6 15 15).drop 50 |>.take 10).all check = true := by decide +kernel
theorem check_batch_6 : ((partitions 6 15 15).drop 60 |>.take 10).all check = true := by decide +kernel
theorem check_batch_7 : ((partitions 6 15 15).drop 70 |>.take 10).all check = true := by decide +kernel
theorem check_batch_8 : ((partitions 6 15 15).drop 80 |>.take 10).all check = true := by decide +kernel
theorem check_batch_9 : ((partitions 6 15 15).drop 90 |>.take 10).all check = true := by decide +kernel
theorem check_batch_10 : ((partitions 6 15 15).drop 100 |>.take 10).all check = true := by decide +kernel
#print axioms check_batch_0
#print axioms check_batch_1
#print axioms check_batch_2
#print axioms check_batch_3
#print axioms check_batch_4
#print axioms check_batch_5
#print axioms check_batch_6
#print axioms check_batch_7
#print axioms check_batch_8
#print axioms check_batch_9
#print axioms check_batch_10
#print axioms partition_count
#print axioms matrix_size
end YuDet15List53
