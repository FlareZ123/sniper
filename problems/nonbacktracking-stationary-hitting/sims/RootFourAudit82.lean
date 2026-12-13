import Std
namespace RootFourAudit82

def V : List Nat := List.range 9

def adj (u v : Nat) : Bool :=
  if u == v then false
  else if u == 0 then v >= 1 && v <= 4
  else if v == 0 then u >= 1 && u <= 4
  else !((u == 5 && v == 6) || (u == 6 && v == 5) ||
         (u == 7 && v == 8) || (u == 8 && v == 7))

def treeAdj (u v : Nat) : Bool :=
  (u == 0 && (v == 1 || v == 2)) ||
  (v == 0 && (u == 1 || u == 2)) ||
  (u == 1 && v >= 3 && v <= 8) ||
  (v == 1 && u >= 3 && u <= 8)

def deg (a : Nat → Nat → Bool) (u : Nat) : Nat :=
  (V.filter (a u)).length

def cut (a : Nat → Nat → Bool) (S : Nat) : Nat :=
  (V.filter (fun u => S.testBit u)).foldl
    (fun n u => n + (V.filter (fun v => !S.testBit v && a u v)).length) 0

def shores : List Nat := [5,4,8,16,32,64,128,256]

theorem graph_degrees : V.map (deg adj) = [4,8,8,8,8,6,6,6,6] := by decide +kernel

theorem graph_internal_cuts :
    (List.range 512).all (fun s =>
      if s != 0 && s != 510 && !s.testBit 0 then cut adj s >= 6 else true) = true := by
  decide +kernel

theorem tree_is_subgraph :
    V.all (fun u => V.all (fun v => !treeAdj u v || adj u v)) = true := by decide +kernel

theorem tree_degree_and_size :
    deg treeAdj 0 = 2 ∧ (V.map (deg treeAdj)).foldl (· + ·) 0 = 16 := by decide +kernel

theorem fundamental_shores :
    shores.map (cut treeAdj) = [1,1,1,1,1,1,1,1] ∧
    shores.map (cut adj) = [10,8,8,8,6,6,6,6] := by decide +kernel

theorem root_deleted_count_fails :
    (shores.filter (fun s => cut adj s <= 10)).length > (V.length - 1) - 1 := by
  decide +kernel

def w0 : Rat := 2/15
def cutFloor (K : Nat) : Rat := 168 / (26 * ((K : Rat)/2) * (14-(K : Rat)/2)-14)
def e (K : Nat) : Rat := cutFloor K - w0
def W4 : Rat := 1/2 - 1/3

theorem four_cut_penalty : e 6 = 208/3165 ∧ e 4 = 26/183 ∧
    e 6 + W4 = 1471/6330 ∧ W4 <= 3*(e 4-e 6) := by decide +kernel

#print axioms graph_degrees
#print axioms graph_internal_cuts
#print axioms tree_is_subgraph
#print axioms tree_degree_and_size
#print axioms fundamental_shores
#print axioms root_deleted_count_fails
#print axioms four_cut_penalty
end RootFourAudit82
