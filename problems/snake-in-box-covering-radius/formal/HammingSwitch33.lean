import Std

namespace HammingSwitch33

-- Shore p, three-bit address z, port j. 0 = a, 1..3 = low
-- lifts, 4..6 = high lifts of the same three syndrome labels.
abbrev Port := Nat × Nat × Nat
abbrev Center := Nat × Nat

def labels (p z : Nat) : List Nat :=
  match z, p with
  | 0, 0 => [0,5]
  | 0, 1 => [0,2]
  | 1, 0 => [5,6]
  | 1, 1 => [3,6]
  | 2, 0 => [1,4]
  | 2, 1 => [0,4]
  | 3, 0 => [3,4]
  | 3, 1 => [2,3]
  | 4, _ => [0]
  | 5, _ => [1,5]
  | 6, 0 => [0,3]
  | 6, 1 => [0,4]
  | 7, _ => [4,5]
  | _, _ => []

def centerList : List Center := (List.range 2).flatMap fun p =>
  (List.range 8).map fun z => (p,z)

def ports : List Port := centerList.flatMap fun (p,z) => (labels p z).map fun j => (p,z,j)

def u (j : Nat) : Nat := (j-1)%3+1

def lift (j : Nat) : Bool := j >= 4

def bit (j : Nat) : Nat := 2^(j-1)

def xorb (b c : Bool) : Bool := b != c

def mask (j : Nat) (b : Bool) : Nat := if b then bit j else 0

-- Exact adjacency of ports in the two-shore gadget after removing their
-- common center edges. The outer entry a-ports and exit external ports
-- are handled by boundary conditions in the manuscript.
def portAdj (x y : Port) : Bool :=
  let (p,z,j) := x
  let (q,w,k) := y
  if j == 0 then
    k != 0 && p == q && w == (Nat.xor z (bit (u k)))
  else if k == 0 then
    p == q && w == (Nat.xor z (bit (u j)))
  else if u j == u k then
    p == q && lift j != lift k && w == (Nat.xor z (bit (u j)))
  else
    p != q && w == Nat.xor (Nat.xor (Nat.xor z (mask (u j) (lift j)))
      (mask (u k) (lift k))) (mask (Nat.xor (u j) (u k)) (xorb (lift j) (lift k)))

def owner (x : Port) : Center := (x.1,x.2.1)

def internalDegree (x : Port) : Nat := (ports.filter fun y => portAdj x y).length

def centerAdj (x y : Center) : Bool :=
  ports.any fun p => owner p == x && ports.any fun q => owner q == y && portAdj p q

def path0 : List Center := [(0,0),(1,3),(0,3),(0,2),(1,1),(0,7),(0,6),(1,5),(1,4)]
def path1 : List Center := [(1,0),(1,2),(0,1),(1,7),(1,6),(0,5),(0,4)]

def isEdge (p : List Center) (x y : Center) : Bool :=
  (p.zip (p.drop 1)).any fun (a,b) => (x == a && y == b) || (x == b && y == a)

theorem table_size : ports.length = 30 := by decide

theorem port_labels_valid : ports.all (fun (p,z,j) => p < 2 && z < 8 && j < 7) = true := by decide

theorem distinct_ports : ports.Nodup := by decide

theorem correct_center_port_counts : centerList.all (fun (p,z) =>
    (labels p z).length == (if z == 4 then 1 else 2)) = true := by decide

theorem fixed_boundaries : (List.range 2).all (fun p =>
    (labels p 0).contains 0 && labels p 4 == [0]) = true := by decide

theorem symmetric_adjacency : ports.all (fun x => ports.all (fun y =>
    portAdj x y == portAdj y x)) = true := by decide

theorem no_self_adjacency : ports.all (fun x => !(portAdj x x)) = true := by decide

theorem exact_port_degrees : ports.all (fun x =>
    internalDegree x == (if x.2.1 == 0 && x.2.2 == 0 then 0 else 1)) = true := by decide

theorem buffered_high_lifts : ports.all (fun (_,z,j) =>
    if lift j then let w := Nat.xor z (bit (u j)); w != 0 && w != 4 else true) = true := by decide

theorem crossed_paths_partition : (path0 ++ path1).Nodup ∧
    (path0 ++ path1).length = centerList.length ∧
    centerList.all (fun x => (path0 ++ path1).contains x) = true := by decide

theorem crossed_paths_boundaries : path0.head? = some (0,0) ∧ path0.getLast? = some (1,4) ∧
    path1.head? = some (1,0) ∧ path1.getLast? = some (0,4) := by decide

theorem exact_center_edges : centerList.all (fun x => centerList.all (fun y =>
    centerAdj x y == (isEdge path0 x y || isEdge path1 x y))) = true := by decide

#print axioms table_size
#print axioms distinct_ports
#print axioms exact_port_degrees
#print axioms buffered_high_lifts
#print axioms crossed_paths_partition
#print axioms crossed_paths_boundaries
#print axioms exact_center_edges

end HammingSwitch33
