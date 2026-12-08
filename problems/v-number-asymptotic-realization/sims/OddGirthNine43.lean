import Std

/-! Finite cycle arithmetic in the analytic odd-girth-nine proof.
    No native_decide, external solver, or sorry is used. -/
namespace OddGirthNine43

set_option maxRecDepth 100000
set_option maxHeartbeats 0

def mod9 (i : Nat) : Nat := i % 9
def bit (m i : Nat) : Bool := m.testBit (mod9 i)
def dist (i j : Nat) : Nat := min ((i+9-j)%9) ((j+9-i)%9)
def gap (i : Nat) : List Nat := [mod9 (i+8), mod9 (i+2), mod9 (i+4), mod9 (i+6)]
def markCovers (m : Nat) : Bool := (List.range 9).all (fun i => bit m i || bit m (i+1))
def markedFour (m : Nat) : Bool := (List.range 9).any (fun i => (gap i).all (bit m))
def periodic (m : Nat) : Bool :=
  (List.range 3).any (fun r => (List.range 9).all (fun i => bit m i == (i%3 != r)))

-- All nine adjacent pairs meet M, but no four cycle-isolator indices lie in M.
theorem mark_pattern : ∀ m : Fin 512,
    markCovers m.val = true → markedFour m.val = false → periodic m.val = true := by
  decide

-- All gap sets have distinct pairwise nonadjacent positions.
def independent (xs : List Nat) : Bool :=
  xs.all (fun a => xs.all (fun b => a == b || dist a b != 1))
theorem gap_independent : ∀ i : Fin 9,
    (gap i.val).length = 4 ∧ (gap i.val).Nodup ∧ independent (gap i.val) = true := by
  decide

inductive Ty where | B | U deriving DecidableEq, BEq

def hits (s : List Nat) (t : Ty) (i : Nat) : Bool :=
  match t with
  | .B => s.contains (mod9 (i+8)) || s.contains (mod9 (i+1))
  | .U => s.contains i

def typeAllowed (t t' : Ty) (i j : Nat) : Bool :=
  if t == t' then dist i j == 1 else dist i j == 0 || dist i j == 2

def blocker (i : Nat) (t t' : Ty) (j k : Nat) : Bool :=
  let a := i; let b := mod9 (i+1)
  let p := mod9 (i+2); let q := mod9 (i+8)
  ((t == .U && t' == .U) && ((j == a && k == b) || (j == b && k == a))) ||
  ((t == .U && t' == .B) && ((j == a && k == p) || (j == b && k == q))) ||
  ((t == .B && t' == .U) && ((k == a && j == p) || (k == b && j == q)))

-- A hypothetical uncovered edge is exactly one of the three blocker types.
theorem uncovered_types (t t' : Ty) : ∀ (i j k : Fin 9),
    typeAllowed t t' j.val k.val = true →
    hits (gap i.val) t j.val = false → hits (gap i.val) t' k.val = false →
    blocker i.val t t' j.val k.val = true := by
  cases t <;> cases t' <;> decide

-- Fixed representatives for c0,u0,c2,x3,c5,p3,c7,u7.
-- Cycle vertices are also B types, so typeAllowed covers all cross pairs;
-- exact cycle-neighbour masks are used when either endpoint is on C.
def witnessTy (a : Fin 8) : Ty := if a.val == 1 || a.val == 7 then .U else .B
def witnessIdx (a : Fin 8) : Nat := [0,0,2,3,5,4,7,7][a.val]!
def onC (a : Fin 8) : Bool := a.val%2 == 0

def witnessAllowed (a b : Fin 8) : Bool :=
  if a == b then false else
  if onC a then hits [witnessIdx a] (witnessTy b) (witnessIdx b)
  else if onC b then hits [witnessIdx b] (witnessTy a) (witnessIdx a)
  else if (a.val == 3 && b.val == 5) || (a.val == 5 && b.val == 3) then false
  else typeAllowed (witnessTy a) (witnessTy b) (witnessIdx a) (witnessIdx b)

def paired (a b : Fin 8) : Bool := a != b && a.val/2 == b.val/2

-- The only possible edges on the eight witnesses are the four asserted edges.
theorem witness_mask : ∀ a b : Fin 8, witnessAllowed a b = paired a b := by decide

-- Transfer the finite mask to an arbitrary actual symmetric adjacency relation.
theorem witness_induced (E : Fin 8 → Fin 8 → Prop)
    (allowed : ∀ a b, E a b → witnessAllowed a b = true)
    (present : ∀ a b, paired a b = true → E a b) :
    ∀ a b, E a b ↔ paired a b = true := by
  intro a b
  constructor
  · intro h; rw [← witness_mask]; exact allowed a b h
  · exact present a b

#print axioms mark_pattern
#print axioms gap_independent
#print axioms uncovered_types
#print axioms witness_mask
#print axioms witness_induced
end OddGirthNine43
