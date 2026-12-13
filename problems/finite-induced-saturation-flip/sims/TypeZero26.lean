import Std

namespace TypeZero26

-- The actual labels of a 5-set are 0,...,4. A mask uses lexicographic
-- triangular edge positions: 01,02,12,03,13,23,04,14,24,34.
def pos (i j : Nat) : Nat :=
  let a := min i j
  let b := max i j
  b * (b-1) / 2 + a

def pairs : List (Nat × Nat) := [(0,1),(0,2),(1,2),(0,3),(1,3),(2,3),(0,4),(1,4),(2,4),(3,4)]
def bullEdges : List (Nat × Nat) := [(0,1),(0,2),(1,2),(0,3),(1,4)]
def perms (xs : List Nat) : List (List Nat) :=
  xs.flatMap fun a => (xs.erase a).flatMap fun b =>
    ((xs.erase a).erase b).flatMap fun c =>
      (((xs.erase a).erase b).erase c).flatMap fun d =>
        ((((xs.erase a).erase b).erase c).erase d).map fun e => [a,b,c,d,e]
def bullMasks : List Nat := (perms [0,1,2,3,4]).map fun p =>
  bullEdges.foldl (fun s (i,j) => s + 2^(pos (p[i]!) (p[j]!))) 0

def mkMask (adj : Nat → Nat → Bool) : Nat :=
  pairs.foldl (fun s (i,j) => if adj i j then s+2^(pos i j) else s) 0

-- type 0=C,1=E,2=F. side false=A, true=B.
def sees (side : Bool) (t : Fin 3) : Bool :=
  if side then t.val == 1 else t.val != 2

def tripleMask (side b : Bool) (c d : Fin 3) (outEdge : Bool) : Nat :=
  mkMask fun i j =>
    if i == 0 && j == 1 then side
    else if i == 0 && j == 2 then b
    else if i == 1 && j == 2 then !b
    else if i == 3 && j == 4 then outEdge
    else if j == 3 then sees (if i == 2 then !side else side) c
    else if j == 4 then sees (if i == 2 then !side else side) d
    else false

-- Three gadget vertices (two on the same side, with different cross bits)
-- and two outside vertices never form a bull when D is empty.
set_option maxHeartbeats 0 in
theorem three_internal : ∀ (s b : Bool) (c d : Fin 3) (e : Bool),
    bullMasks.contains (tripleMask s b c d e) = false := by decide

-- Four internal gadget vertices (A1,A2,B1,B2), and an outside vertex.
def fourMask (t : Fin 3) : Nat := mkMask fun i j =>
  if j == 4 then sees (i >= 2) t
  else (i == 0 && j == 2) || (i == 1 && j == 3) || (i == 2 && j == 3)

set_option maxHeartbeats 0 in
theorem four_internal : ∀ (t : Fin 3), bullMasks.contains (fourMask t) = false := by decide

#print axioms three_internal
#print axioms four_internal
end TypeZero26
