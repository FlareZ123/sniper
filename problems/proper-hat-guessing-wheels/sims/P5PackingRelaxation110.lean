import Std
namespace P5PackingRelaxation110
abbrev C := Fin 10
abbrev Edge := Nat × Nat
-- Four edge classes; endpoints stored in increasing order.
def E : Fin 4 → List Edge
  | 0 => [(0,1),(0,2),(0,3),(1,7),(2,6),(4,6),(4,7),(4,8),(5,7),(5,8),(6,9),(8,9)]
  | 1 => [(0,4),(0,5),(0,6),(1,2),(2,8),(3,4),(3,6),(4,9),(5,9),(6,8),(7,8),(7,9)]
  | 2 => [(0,7),(0,8),(0,9),(1,3),(1,4),(1,6),(2,3),(2,4),(3,9),(4,5),(5,6),(6,7)]
  | _ => [(1,5),(1,8),(1,9),(2,5),(2,7),(2,9),(3,5),(3,7),(3,8)]
def V : List Nat := List.range 10
def colors : List (Fin 4) := [0,1,2,3]
def adj (i : Fin 4) (a b : Nat) : Bool := (E i).contains (min a b,max a b)
def nbr (i : Fin 4) (a : Nat) : List Nat := V.filter (adj i a)
def second (i : Fin 4) (a : Nat) : List Nat := V.filter fun b => a != b && (nbr i a).any (adj i b)
def partitionCheck : Bool := V.all fun a => V.all fun b =>
  if a < b then (colors.filter fun i => adj i a b).length == 1 else true
def classCheck (i : Fin 4) : Bool :=
  (E i).length <= 12 && V.all (fun a =>
    let n := nbr i a
    let s := second i a
    n.length <= 3 && s.length <= 4 && !(s.any fun b => n.contains b) &&
      s.all (fun b => s.all (fun c => !adj i b c)) &&
      V.all (fun b => if a != b then (n.filter (adj i b)).length <= 2 else true))
set_option maxRecDepth 10000 in
set_option maxHeartbeats 4000000 in
theorem exact_partition : partitionCheck = true := by decide
set_option maxRecDepth 10000 in
set_option maxHeartbeats 4000000 in
theorem all_graph_restrictions : colors.all classCheck = true := by decide
theorem sizes : colors.map (fun i => (E i).length) = [12,12,12,9] := by decide
#print axioms exact_partition
#print axioms all_graph_restrictions
#print axioms sizes
end P5PackingRelaxation110
