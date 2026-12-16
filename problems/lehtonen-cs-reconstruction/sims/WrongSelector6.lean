import Std

/-! Twenty nonpure pair-replacement profiles exclude all twelve low-shape
selector roles at n = 15, k = 7, by literal equalities. -/
namespace WrongSelector6
abbrev Profile := List (Nat × Nat)
abbrev Word := List Nat
abbrev Role := Nat × Nat × Nat

def roles : List Role := [0,1].flatMap fun a => [0,1,2].flatMap fun b => [0,1].map fun c => (a,b,c)

def counts (v : Profile) (w : Word) (right : Bool) : List Nat :=
  let ww := v ++ List.replicate (w.length - v.length) (1,1)
  (List.range 7).map fun a => ((w.zip ww).map fun (b,p) => if a == b then (if right then p.2 else p.1) else 0).sum

def atCount (m : List Nat) (c : Nat) : List Nat :=
  (List.range 7).filter fun a => m[a]! == c

def choices (m : List Nat) (r : Role) : List (Option Nat) :=
  let s := atCount m 1
  if s.length == 2 then s.map some
  else if s.isEmpty then
    if r.1 == 0 then [none] else (atCount m 3).map some
  else if m.contains 4 then
    if r.2.1 == 0 then [none] else if r.2.1 == 1 then s.map some else (atCount m 4).map some
  else if r.2.2 == 0 then [none] else s.map some

def valid (v : Profile) (w : Word) : Bool :=
  v.length <= w.length && w.all (· < 7) &&
    let l := counts v w false
    let r := counts v w true
    l.all (· > 0) && r.all (· > 0) && l.sum == 15 && r.sum == 15 &&
      (atCount l 1).length <= 2 && (atCount r 1).length <= 2

def excludes (v : Profile) (w : Word) (r : Role) : Bool :=
  (choices (counts v w false) r).all fun a => !(choices (counts v w true) r).contains a

def cert (v : Profile) (ws : List Word) : Bool :=
  ws.all (valid v) && roles.all (fun r => ws.any (fun w => excludes v w r))

theorem row0 : cert [(1,2), (1,2), (1,3), (2,1), (2,1), (3,1)] [[0,0,1,2,3,4,4,5,5,6,6]] = true := by decide
theorem row1 : cert [(1,2), (1,2), (2,1), (2,1), (3,3)] [[0,0,1,2,3,4,4,5,5,6,6]] = true := by decide
theorem row2 : cert [(1,2), (1,2), (2,1), (2,3), (3,1)] [[0,1,2,0,3,4,4,5,5,6,6]] = true := by decide
theorem row3 : cert [(1,2), (1,3), (2,1), (2,1), (3,2)] [[0,0,1,2,3,4,4,5,5,6,6]] = true := by decide
theorem row4 : cert [(1,2), (1,3), (2,1), (2,2), (3,1)] [[0,1,2,0,3,4,4,5,5,6,6]] = true := by decide
theorem row5 : cert [(1,2), (1,4), (2,1), (2,1), (3,1)] [[0,1,0,2,3,4,4,5,5,6,6]] = true := by decide
theorem row6 : cert [(1,2), (2,1), (2,1), (3,4)] [[0,1,2,3,4,4,4,5,5,6,6]] = true := by decide
theorem row7 : cert [(1,2), (2,1), (2,2), (3,3)] [[0,1,2,3,4,4,4,5,5,6,6], [0,1,0,2,3,4,4,5,5,6,6]] = true := by decide
theorem row8 : cert [(1,2), (2,1), (2,3), (3,2)] [[0,1,2,3,4,4,4,5,5,6,6], [0,1,0,2,3,4,4,5,5,6,6]] = true := by decide
theorem row9 : cert [(1,2), (2,2), (2,3), (3,1)] [[0,1,2,3,4,4,4,5,5,6,6], [0,0,1,2,3,4,4,5,5,6,6]] = true := by decide
theorem row10 : cert [(1,3), (1,3), (2,1), (2,1), (3,1)] [[0,1,0,2,3,4,4,5,5,6,6]] = true := by decide
theorem row11 : cert [(1,3), (2,1), (2,1), (3,3)] [[0,1,2,3,4,4,4,5,5,6,6]] = true := by decide
theorem row12 : cert [(1,3), (2,1), (2,2), (3,2)] [[0,1,2,3,4,4,4,5,5,6,6], [0,1,0,2,3,4,4,5,5,6,6]] = true := by decide
theorem row13 : cert [(1,3), (2,1), (2,3), (3,1)] [[0,1,2,3,4,4,4,5,5,6,6]] = true := by decide
theorem row14 : cert [(1,4), (2,1), (2,1), (3,2)] [[0,1,2,3,4,4,4,5,5,6,6]] = true := by decide
theorem row15 : cert [(1,4), (2,1), (2,2), (3,1)] [[0,1,2,3,4,4,4,5,5,6,6]] = true := by decide
theorem row16 : cert [(1,5), (2,1), (2,1), (3,1)] [[0,1,2,3,3,4,4,5,5,6,6]] = true := by decide
theorem row17 : cert [(2,1), (2,1), (3,5)] [[0,1,2,3,3,4,4,5,5,6,6]] = true := by decide
theorem row18 : cert [(2,1), (2,2), (3,4)] [[0,1,2,2,3,4,4,5,5,6,6], [0,1,2,3,3,4,4,5,5,6,6]] = true := by decide
theorem row19 : cert [(2,1), (2,3), (3,3)] [[0,1,2,3,4,4,4,5,5,6,6], [0,1,2,3,3,4,4,5,5,6,6]] = true := by decide
#print axioms row0
#print axioms row1
#print axioms row2
#print axioms row3
#print axioms row4
#print axioms row5
#print axioms row6
#print axioms row7
#print axioms row8
#print axioms row9
#print axioms row10
#print axioms row11
#print axioms row12
#print axioms row13
#print axioms row14
#print axioms row15
#print axioms row16
#print axioms row17
#print axioms row18
#print axioms row19
end WrongSelector6
