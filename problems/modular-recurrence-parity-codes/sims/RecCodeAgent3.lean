import Std

def parityWord (m a b : Nat) : Nat → List Nat
  | 0 => []
  | n+1 => a % 2 :: parityWord m b ((a + m - (b*b)%m)%m) n

def row (bits : List Nat) (i : Nat) : Nat :=
  (List.range 5).foldl (fun s j => s + bits[5*i+j]! * 2^j) 0

def parityRows (m a b : Nat) : Array Nat :=
  let bits := parityWord m a b 20
  #[row bits 0, row bits 1, row bits 2, row bits 3]

def wt (n k : Nat) : Nat :=
  ((List.range k).filter (fun i => n.testBit i)).length

def minDist (rs : Array Nat) : Nat :=
  (List.range 15).foldl (fun d j =>
    let mask := j+1
    let v := (List.range 4).foldl (fun s i => if mask.testBit i then s ^^^ rs[i]! else s) 0
    min d (wt mask 4 + wt v 5)) 9

def maxDist (m : Nat) : Nat :=
  (List.range m).foldl (fun best a =>
    (List.range m).foldl (fun best b => max best (minDist (parityRows m a b))) best) 0

def goodCount : Nat :=
  let rows := (List.range 32).filter (fun r => wt r 5 >= 3)
  (rows.foldl (fun s a => rows.foldl (fun s b => rows.foldl (fun s c => rows.foldl (fun s d =>
    s + if minDist #[a,b,c,d] >= 4 then 1 else 0) s) s) s) 0)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem exactExceptions : ([(1,1),(3,2),(5,3),(7,3),(9,3),(15,3),(17,3),(25,3)] : List (Nat × Nat)).all
  (fun p => maxDist p.1 == p.2) = true := by native_decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem exactGoodCount : goodCount = 9960 := by native_decide

#print axioms exactExceptions
#print axioms exactGoodCount
