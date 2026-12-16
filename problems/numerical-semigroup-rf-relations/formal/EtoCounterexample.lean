import Std

def gens : List Nat := [8,14,23,27]
def tuples (n : Nat) : List (Nat × Nat × Nat × Nat) :=
  (List.range (n/8+1)).flatMap fun a =>
  (List.range (n/14+1)).flatMap fun b =>
  (List.range (n/23+1)).flatMap fun c =>
  (List.range (n/27+1)).filterMap fun d =>
    if 8*a+14*b+23*c+27*d == n then some (a,b,c,d) else none

def coord (x : Nat × Nat × Nat × Nat) (i : Nat) : Nat :=
  match i with
  | 0 => x.1
  | 1 => x.2.1
  | 2 => x.2.2.1
  | _ => x.2.2.2

theorem gap34 : tuples 34 = [] := by decide
theorem conductor_block : (List.range 8).all (fun k => !(tuples (35+k)).isEmpty) = true := by decide
theorem atoms : (tuples 8 = [(1,0,0,0)]) ∧ (tuples 14 = [(0,1,0,0)]) ∧ (tuples 23 = [(0,0,1,0)]) ∧ (tuples 27 = [(0,0,0,1)]) := by decide
theorem rows_unique : (tuples 42).filter (fun x => coord x 0 == 0) = [(0,3,0,0)] ∧
  (tuples 48).filter (fun x => coord x 1 == 0) = [(6,0,0,0)] ∧
  (tuples 57).filter (fun x => coord x 2 == 0) = [(2,1,0,1)] ∧
  (tuples 61).filter (fun x => coord x 3 == 0) = [(3,1,1,0)] := by decide

def R : Nat → Nat → Int
  | 0,0 => -1 | 0,1 => 3 | 0,_ => 0
  | 1,0 => 6 | 1,1 => -1 | 1,_ => 0
  | 2,0 => 2 | 2,1 => 1 | 2,2 => -1 | 2,_ => 1
  | _,0 => 3 | _,1 => 1 | _,2 => 1 | _,_ => -1

theorem row_dependency : ∀ j : Fin 4, R 0 j + R 1 j = R 2 j + R 3 j := by decide
#print axioms gap34
#print axioms conductor_block
#print axioms atoms
#print axioms rows_unique
#print axioms row_dependency
