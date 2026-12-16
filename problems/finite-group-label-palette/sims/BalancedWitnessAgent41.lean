import Std

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace BalancedWitnessAgent41

def edges : List (Nat × Nat) := [
  (0,10),(10,1),(0,11),(11,1),(0,2),(0,3),(1,4),(1,5),
  (4,12),(12,5),(4,13),(13,5),(4,14),(14,2),(5,15),(15,3),
  (2,6),(2,7),(3,8),(3,9),(6,16),(16,7),(6,17),(17,8),
  (6,18),(18,9),(7,19),(19,8),(7,20),(20,9),(8,21),(21,9)
]

def negLoop (v : Nat) : Nat :=
  if v == 2 || v == 3 || v == 10 || v == 11 || v == 16 || v == 17 then 1 else 0

def color (v : Nat) : Nat :=
  if v == 0 || v == 1 || v == 6 || v == 7 || v == 8 || v == 9 || v == 12 || v == 13 || v == 14 || v == 15 then 0 else 1

def deg (v : Nat) : Nat :=
  edges.foldl (fun n e => if e.1 == v || e.2 == v then n + 1 else n) 0

def bit (mask i : Nat) : Nat := if Nat.testBit mask i then 1 else 0

def redAt (mask v : Nat) : Nat :=
  (List.range edges.length).foldl
    (fun n i => let e := edges[i]!; if e.1 == v || e.2 == v then n + bit mask i else n) 0

def residue (mask mixedL v : Nat) : Nat :=
  (deg v / 2 + redAt mask v + (if v == 16 then mixedL else 2 * negLoop v)) % 4

def vertices : List Nat := List.range 22

def sumColors : Nat := vertices.foldl (fun n v => n + color v) 0
def sumNeg : Nat := vertices.foldl (fun n v => n + negLoop v) 0
def sumFlex : Nat := 1

theorem compatibility_equations :
    (sumColors + sumNeg) % 2 = 0 ∧
    (edges.length + sumColors + sumFlex) % 2 = 1 := by decide

theorem physical_degrees :
    (List.range 10).all (fun v => decide (deg v = 4)) = true ∧
    (List.range 12).all (fun i => decide (deg (i + 10) = 2)) = true := by decide

theorem genuine_graph_is_bipartite :
    edges.all (fun e => decide (color e.1 != color e.2)) = true := by decide

def coreEdges : List (Nat × Nat) := [
  (0,1),(0,1),(0,2),(0,3),(1,4),(1,5),(4,5),(4,5),
  (4,2),(5,3),(2,6),(2,7),(3,8),(3,9),
  (6,7),(6,8),(6,9),(7,8),(7,9),(8,9)
]

def cutSize (mask : Nat) : Nat :=
  coreEdges.foldl (fun n e =>
    if Nat.testBit mask e.1 != Nat.testBit mask e.2 then n + 1 else n) 0

theorem compressed_core_has_min_cut_four :
    ∀ mask : Fin 1024, mask.val != 0 → mask.val != 1023 → cutSize mask.val ≥ 4 := by decide

def component0 : List Nat := [0,1,4,5,10,11,12,13,14,15]
def component1 : List Nat := [6,7,8,9,16,17,18,19,20,21]

def signature (mask : Nat) (component : List Nat) : Nat :=
  (component.foldl (fun n v => n + redAt mask v) 0 + 4) % 2

def proper (mask mixedL : Nat) : Bool :=
  edges.all (fun e => decide (residue mask mixedL e.1 != residue mask mixedL e.2))

def maskZero : Nat := 4292810495
def maskOne : Nat := 4292687615

theorem equal_zero_signature_witness :
    signature maskZero component0 = 0 ∧ signature maskZero component1 = 0 ∧
    proper maskZero 1 = true := by decide

theorem equal_one_signature_witness :
    signature maskOne component0 = 1 ∧ signature maskOne component1 = 1 ∧
    proper maskOne 1 = true ∧ proper maskOne 3 = true := by decide

theorem original_mask_is_unequal :
    signature 4292818687 component0 = 1 ∧ signature 4292818687 component1 = 0 := by decide

#print axioms compatibility_equations
#print axioms physical_degrees
#print axioms genuine_graph_is_bipartite
#print axioms compressed_core_has_min_cut_four
#print axioms equal_zero_signature_witness
#print axioms equal_one_signature_witness
#print axioms original_mask_is_unequal

end BalancedWitnessAgent41
