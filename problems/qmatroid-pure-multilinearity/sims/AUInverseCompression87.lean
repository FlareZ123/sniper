import Std
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace AUInverseCompression87

def mulStep (a : Nat) : Nat :=
  let t := a <<< 1
  if t.testBit 9 then t ^^^ 529 else t

def mulAux : Nat → Nat → Nat → Nat → Nat
  | 0, _, _, c => c
  | n+1, a, b, c =>
      mulAux n (mulStep a) (b >>> 1) (if b.testBit 0 then c ^^^ a else c)

def mul (a b : Nat) : Nat := mulAux 9 a b 0

theorem witness_inverses :
    mul 9 301 = 1 ∧ mul 139 168 = 1 ∧ mul 187 145 = 1 ∧
    mul 314 15 = 1 ∧ mul 392 283 = 1 := by decide

theorem witness_odd_sum : 301 ^^^ 168 ^^^ 145 ^^^ 15 ^^^ 283 = 0 := by decide

def span4 (x : Nat) : Nat :=
  (if x.testBit 0 then 9 else 0) ^^^
  (if x.testBit 1 then 48 else 0) ^^^
  (if x.testBit 2 then 130 else 0) ^^^
  (if x.testBit 3 then 259 else 0)

theorem witness_membership :
    span4 1 = 9 ∧ span4 5 = 139 ∧ span4 7 = 187 ∧
    span4 11 = 314 ∧ span4 12 = 385 ∧ span4 13 = 392 := by decide

def dot3 (a b c : Nat) : Nat := mul 314 a ^^^ mul 392 b ^^^ mul 9 c

theorem witness_rows :
  dot3 1 0 0 = 314 ∧ dot3 0 1 0 = 392 ∧ dot3 0 0 1 = 9 ∧
  dot3 27 79 28 = 130 ∧ dot3 450 35 37 = 314 ∧
  dot3 493 91 321 = 139 ∧ dot3 4 372 142 = 259 := by decide

def edges : List (Nat × Nat) :=
  [(0,1),(0,2),(0,3),(0,4),(1,2),(1,3),(1,4),(2,3),(2,4),(3,4)]

def row (mask i : Nat) : Nat :=
  (edges.zipIdx).foldl (fun r ((a,b),j) =>
    if mask.testBit j then
      if a == i then r ^^^ (1 <<< b)
      else if b == i then r ^^^ (1 <<< a) else r
    else r) 0

def rankAux : Nat → List Nat → Nat
  | 0, _ => 0
  | n+1, rows =>
      match rows.find? (fun r => r.testBit n) with
      | none => rankAux n rows
      | some p => 1 + rankAux n ((rows.erase p).map (fun r => if r.testBit n then r ^^^ p else r))

def singular (mask : Nat) : Bool :=
  rankAux 5 ((List.range 5).map (row mask)) < 5

theorem alternating5_singular : (List.range 1024).all singular = true := by decide

#print axioms witness_inverses
#print axioms witness_odd_sum
#print axioms witness_membership
#print axioms witness_rows
#print axioms alternating5_singular
end AUInverseCompression87
