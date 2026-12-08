import Std
namespace PointedCatalanBasis5
def inv (p : List Nat) (i j : Nat) : Bool :=
  (i < j && p.getD j 0 < p.getD i 0) || (j < i && p.getD i 0 < p.getD j 0)
def degree (p : List Nat) (i : Nat) : Nat :=
  ((List.range 5).filter (inv p i)).length
def pathSignature (p : List Nat) : Bool :=
  let ds := (List.range 5).map (degree p)
  ds.count 1 == 2 && ds.count 2 == 3 &&
    !(List.range 5).any (fun i => (List.range 5).any (fun j =>
      (List.range 5).any (fun k => i < j && j < k &&
        inv p i j && inv p j k && inv p i k)))
set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem pathFiveClassification : ∀ a b c d e : Fin 5,
    ([a.val,b.val,c.val,d.val,e.val].Nodup) →
    pathSignature [a.val,b.val,c.val,d.val,e.val] = true →
    [a.val,b.val,c.val,d.val,e.val] = [1,3,0,4,2] ∨
    [a.val,b.val,c.val,d.val,e.val] = [2,0,4,1,3] := by decide
def has231 (p : List Nat) : Bool :=
  (List.range 4).any fun i => (List.range 4).any fun j =>
    (List.range 4).any fun k => i < j && j < k &&
      p.getD k 0 < p.getD i 0 && p.getD i 0 < p.getD j 0
def has213 (p : List Nat) : Bool :=
  (List.range 4).any fun i => (List.range 4).any fun j =>
    (List.range 4).any fun k => i < j && j < k &&
      p.getD j 0 < p.getD i 0 && p.getD i 0 < p.getD k 0
theorem bothForbidden :
    (has231 [1,3,0,4] && has213 [1,3,0,4]) = true ∧
    (has231 [2,0,4,1] && has213 [2,0,4,1]) = true := by decide
#print axioms pathFiveClassification
#print axioms bothForbidden
end PointedCatalanBasis5
