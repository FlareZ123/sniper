import Std

namespace BoundaryD4Only

def masks : Array Nat := #[20510,41313,10401,34081,10817,16910,5266,17220,6282,38064,27208,34068,9025,5142,33953,18954]
def adj (u v : Fin 16) : Bool := (masks[u.val]!).testBit v.val

def weight (v : Fin 16) : Nat :=
  (#[2,2,2,1,1,1,1,2,2,2,2,2,1,1,1,1] : Array Nat)[v.val]!

def dual (v : Fin 16) : Int :=
  (#[11,-5,-1,3,7,-5,-1,-1,-1,-5,-5,-1,4,-4,8,0] : Array Int)[v.val]!

def wDegree (v : Fin 16) : Nat :=
  ((List.finRange 16).map (fun u => if adj v u then weight u else 0)).sum

def dualDegree (v : Fin 16) : Int :=
  ((List.finRange 16).map (fun u => if adj v u then dual u else 0)).sum

def witnessCount (v : Fin 16) : Nat :=
  (List.finRange 16).countP (fun u => u.val < 12 && adj v u)

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem certificate :
  (∀ v : Fin 16, adj v v = false) ∧
  (∀ u v : Fin 16, adj u v = adj v u) ∧
  (∀ u v w : Fin 16, ¬ (adj u v = true ∧ adj v w = true ∧ adj w u = true)) ∧
  (∀ u v : Fin 16, u ≠ v → adj u v = false →
    ∃ w : Fin 16, adj u w = true ∧ adj v w = true) ∧
  (∀ v : Fin 16, 0 < weight v) ∧
  ((List.finRange 16).map weight).sum = 24 ∧
  (∀ v : Fin 16, wDegree v = 8) ∧
  (∀ v : Fin 16, witnessCount v = 4) ∧
  ((List.finRange 16).map dual).sum = 4 ∧
  (∀ v : Fin 16, dualDegree v = if v.val == 0 then 16 else 0) := by
  decide

#print axioms certificate

end BoundaryD4Only
