import Std
namespace UnicyclicWitnessAgent3
-- Cycle 0-1-2-3-4-0, pendant path 0-5-6.
def adj : Nat → List Nat
| 0 => [1,4,5]
| 1 => [0,2]
| 2 => [1,3]
| 3 => [2,4]
| 4 => [3,0]
| 5 => [0,6]
| 6 => [5]
| _ => []
def verts := List.range 7
def blue (m v : Nat) : Bool := m.testBit v
def step (m : Nat) : Nat := verts.foldl (fun acc v =>
  if blue m v then match (adj v).filter (fun u => !(blue m u)) with
    | [u] => acc ||| (1 <<< u)
    | _ => acc
  else acc) m
def close (m : Nat) : Nat := (List.range 7).foldl (fun a _ => step a) m
def reach (m a : Nat) : Nat := verts.foldl (fun acc v =>
  if blue a v then (adj v).foldl (fun acc u => if blue m u then acc ||| (1 <<< u) else acc) acc
  else acc) a
def conn (m : Nat) : Bool := match verts.find? (blue m) with
  | none => false
  | some v => (List.range 7).foldl (fun a _ => reach m a) (1 <<< v) == m
def whiteCount (m : Nat) := (verts.filter fun v => !(blue m v)).length
def count (j : Nat) := ((List.range 128).filter fun m =>
  conn m && (close m == 127) && (whiteCount m == j)).length
set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem counts : (List.range 8).map count = [1,5,8,10,7,5,0,0] := by decide
theorem violates : 7*7 < 10*5 := by decide
#print axioms counts
#print axioms violates
end UnicyclicWitnessAgent3
