import Std

/-! Finite integral chain certificate for the seven cyclic missing triples.
All masks use vertices 0 through 6. The paper explains the homology bridge. -/
namespace TightSeven108

def vertices : List Nat := List.range 7
def masks : List Nat := List.range 128
def missing : List Nat := [7,14,28,56,112,97,67]
def has (m i : Nat) : Bool := ((m >>> i) &&& 1) == 1
def size (m : Nat) : Nat := (vertices.filter (has m)).length
def face (m : Nat) : Bool := missing.all (fun e => (m &&& e) != e)
def chain : List (Nat × Int) :=
  [(27,1),(43,-1),(51,1),(45,1),(77,-1),(53,-1),(85,1),
   (89,-1),(54,1),(86,-1),(102,1),(90,1),(106,-1),(108,1)]
def coefficient (f : Nat) : Int :=
  (chain.map fun (m,c) =>
    if f &&& m == f then
      let deleted := vertices.filter (fun i => has m i && !has f i)
      match deleted with
      | [i] => if ((vertices.filter fun j => j < i && has m j).length % 2) == 0 then c else -c
      | _ => 0
    else 0).sum

set_option maxRecDepth 10000 in
set_option maxHeartbeats 1000000 in
theorem support_tetrahedra : chain.all (fun p => size p.1 == 4 && face p.1) = true := by decide

set_option maxRecDepth 10000 in
set_option maxHeartbeats 1000000 in
theorem no_larger_faces : masks.all (fun m => !(decide (5 <= size m) && face m)) = true := by decide

set_option maxRecDepth 10000 in
set_option maxHeartbeats 1000000 in
theorem zero_boundary : masks.all (fun m => size m != 3 || coefficient m == 0) = true := by decide

theorem nonzero_unit_coefficient : chain.head? = some (27,1) ∧
    (chain.filter fun p => p.1 == 27).length = 1 := by decide

#print axioms support_tetrahedra
#print axioms no_larger_faces
#print axioms zero_boundary
#print axioms nonzero_unit_coefficient
end TightSeven108
