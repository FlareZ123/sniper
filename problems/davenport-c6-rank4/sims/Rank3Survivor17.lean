import Std
set_option maxRecDepth 10000
set_option maxHeartbeats 0

abbrev F := Fin 5

def q (x y z : F) : F := x*x*x + 2*x*x*y + 3*x*z*z + y*y*y + y

def point (n : Nat) : F × F × F :=
  (Fin.ofNat 5 n, Fin.ofNat 5 (n/5), Fin.ofNat 5 (n/25))

def value (n : Nat) : F := let (x,y,z) := point n; q x y z

def support : List Nat := (List.range 125).filter (fun n => value n ≠ 0)

def ys : Array Nat := #[17,17,23,23,55,55,80,80,68,68,93,93]

def add3 (a b : Nat) : Nat :=
  let (x,y,z) := point a
  let (u,v,w) := point b
  (x+u).val + 5*(y+v).val + 25*(z+w).val

def neg3 (a : Nat) : Nat :=
  let (x,y,z) := point a
  (0-x).val + 5*(0-y).val + 25*(0-z).val

def codeType (mask : Nat) : Nat :=
  (List.range 12).foldl (fun s i => if mask.testBit i then s ^^^ (i+4) else s) 0

def codeSum (mask : Nat) : Nat :=
  (List.range 12).foldl (fun s i => if mask.testBit i then add3 s ys[i]! else s) 0

def completeMask (n : Nat) : Nat :=
  let m := (n % 2)*8 + (n/2)*32
  let r := codeType m
  m + (if r.testBit 0 then 2 else 0) + (if r.testBit 1 then 4 else 0) +
    (if (r.testBit 2 != r.testBit 0) != r.testBit 1 then 1 else 0) +
    (if r.testBit 3 then 16 else 0)

def proper : List Nat := ((List.range 256).map completeMask).filter (fun n => n ≠ 0 && n ≠ 4095)

def forb : List Nat := ((proper.map fun n => neg3 (codeSum n)).eraseDups)

theorem support_count : support.length = 94 := by decide

theorem target : neg3 (codeSum 4095) = 3 := by decide

theorem forb_count : forb.length = 24 := by decide

theorem endpoints : (0 ∉ forb) ∧ (3 ∉ forb) := by decide

theorem witnesses : codeType 15 = 0 ∧ codeType 60 = 0 ∧
  add3 (neg3 (codeSum 15)) 1 = 6 ∧ add3 (neg3 (codeSum 60)) 1 = 25 := by decide

#print axioms support_count
#print axioms target
#print axioms forb_count
#print axioms endpoints
#print axioms witnesses
