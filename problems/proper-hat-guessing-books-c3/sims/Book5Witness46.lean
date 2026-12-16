import Std
namespace Book5Witness46

def box : List (List Nat) → List (List Nat)
  | [] => [[]]
  | x::xs => x.flatMap fun a => (box xs).map fun t => a::t

def colors (i d : Nat) := (List.range d).map fun x => i*d+x

def core4 := box ((List.range 4).map fun i => (List.range 4).map fun x => i*5+x)
def core3 := box [[0,1,2],[5,6,7],[10,11,12]]
def face3 := (box [[0,1,2],[5,6,7],[10,11,12,13]]).filter fun t =>
  t.head! ≠ 0 || t.getLast! ≠ 13
-- A separate 4D face is the 256-point cube with 33-point extra layer.
def face4 := core4 ++ (face3.map fun t => t ++ [19])
def witness := box ((List.range 5).map fun i => colors i 5) ++
  (face4.map fun t => t ++ [4])

def proper (xs : List Nat) : Bool := xs.Nodup

def deleteAt (xs : List Nat) (i : Nat) := xs.take i ++ xs.drop (i+1)
def projections (d : Nat) (P : List (List Nat)) :=
  ((List.range d).map fun i => (P.map fun t => deleteAt t i).eraseDups.length).sum
def support (P : List (List Nat)) := P.flatten.eraseDups.length

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem face4_arity : face4.all (fun t => t.length == 4) = true := by decide
set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem face4_proper : face4.all proper = true := by decide
set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem face4_avoids_extra : face4.all (fun t => !(t.contains 4)) = true := by decide
set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem face4_nodup : face4.Nodup := by decide
set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem face4_exact : face4.length = 289 ∧ projections 4 face4 = 288 := by decide

#print axioms face4_arity
#print axioms face4_proper
#print axioms face4_avoids_extra
#print axioms face4_nodup
#print axioms face4_exact
end Book5Witness46
