import Std
set_option maxRecDepth 10000
set_option maxHeartbeats 0
namespace HodgeBall56
def sphere : List (List Nat) := [[0,1,2],[0,1,3],[0,3,4],[2,3,4],[1,2,5],[2,3,5],
  [0,2,6],[0,4,6],[2,4,6],[1,3,7],[1,5,7],[3,5,7]]
def disk : List (List Nat) := sphere.drop 1
def patch (side : Bool) : List (List Nat) := disk ++ [[0,1,8], if side then [1,8,9] else [0,8,9]]
def swap (v : Nat) : Nat := if v < 8 then v ^^^ 1 else v
def adj (F : List (List Nat)) (u v : Nat) : Bool :=
  u != v && F.any (fun t => t.contains u && t.contains v)
def degree (F : List (List Nat)) (v : Nat) : Nat :=
  ((List.range 11).filter (adj F v)).length
def common (s t : List Nat) : Nat := (s.filter t.contains).length
def dual (F : List (List Nat)) (i j : Nat) : Bool :=
  i != j && common F[i]! F[j]! == 2
def boundaryEdge (u v : Nat) : Bool := u != v &&
  (disk.filter (fun t => t.contains u && t.contains v)).length == 1
def cone (F : List (List Nat)) : List (List Nat) := F.map (· ++ [10])
theorem swap_primal : ∀ u v : Fin 10, adj (patch false) u.val v.val =
  adj (patch true) (swap u.val) (swap v.val) := by decide
theorem dual_same : ∀ i j : Fin 13, dual (patch false) i.val j.val =
  dual (patch true) i.val j.val := by decide
theorem unique_ear : ∀ (side : Bool) (v : Fin 10),
    degree (patch side) v.val = 2 ↔ v.val = 9 := by decide
theorem ear_neighbors : ∀ (side : Bool) (v : Fin 10),
    adj (patch side) 9 v.val = true ↔ v.val = 8 ∨ v.val = (if side then 1 else 0) := by decide
theorem ear_degrees : ∀ side : Bool, degree (patch side) 8 = 3 ∧
  degree (patch side) (if side then 1 else 0) = 7 := by decide
theorem disk_boundary : ∀ u v : Fin 8, boundaryEdge u.val v.val = true ↔
    u.val ≠ v.val ∧ u.val < 3 ∧ v.val < 3 := by decide
theorem distinguishing_neighbor : degree disk 6 = 3 ∧ adj disk 0 6 = true ∧
    adj disk 2 6 = true ∧ (∀ v : Fin 8, degree disk v.val = 3 →
      adj disk 1 v.val = true → adj disk 2 v.val = false) := by decide
theorem unique_cone_apex : ∀ (side : Bool) (v : Fin 11),
    degree (cone (patch side)) v.val = 10 ↔ v.val = 10 := by decide
#print axioms swap_primal
#print axioms dual_same
#print axioms unique_ear
#print axioms ear_neighbors
#print axioms ear_degrees
#print axioms disk_boundary
#print axioms distinguishing_neighbor
#print axioms unique_cone_apex
end HodgeBall56
