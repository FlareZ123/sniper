import Std
set_option maxRecDepth 10000
set_option maxHeartbeats 0
namespace HodgeBallCritic

def sphere : List (List Nat) := [[0,1,2],[0,1,3],[0,2,3],
  [1,2,6],[1,3,4],[1,4,5],[1,5,6],[2,3,5],[2,5,6],[3,4,5]]
def disk (side : Bool) : List (List Nat) :=
  sphere.filter (fun t => t != (if side then [0,2,3] else [0,1,2]))
def adj (F : List (List Nat)) (u v : Nat) : Bool :=
  u != v && F.any (fun t => t.contains u && t.contains v)
def degree (F : List (List Nat)) (v : Nat) : Nat :=
  ((List.range 7).filter (adj F v)).length
def edgeCount (F : List (List Nat)) (u v : Nat) : Nat :=
  (F.filter (fun t => t.contains u && t.contains v)).length
def onBoundary (F : List (List Nat)) (v : Nat) : Bool :=
  (List.range 7).any (fun u => u != v && edgeCount F u v == 1)
def cone (F : List (List Nat)) : List (List Nat) := F.map (· ++ [7])

theorem faceCounts : ∀ b : Bool, (disk b).length = 9 := by decide
theorem samePrimal : ∀ u v : Fin 7, adj (disk false) u.val v.val =
  adj (disk true) u.val v.val := by decide
theorem boundaryDistinguishes :
  (List.range 7).any (fun v => onBoundary (disk false) v && degree (disk false) v == 6) = true ∧
  (List.range 7).any (fun v => onBoundary (disk true) v && degree (disk true) v == 6) = false := by decide
theorem uniqueFacetApex : ∀ (b : Bool) (v : Fin 8),
  (cone (disk b)).all (fun t => t.contains v.val) = true ↔ v.val = 7 := by decide

abbrev Mat := Array (Array Nat)
def get (m : Mat) (i j : Nat) : Nat := m[i]![j]!
def mkMat (n : Nat) (f : Nat → Nat → Nat) : Mat :=
  (List.range n |>.map (fun i => (List.range n |>.map (f i)).toArray)).toArray
def dualMat (F : List (List Nat)) : Mat := mkMat F.length (fun i j =>
  if i != j && (F[i]!.filter F[j]!.contains).length == 2 then 1 else 0)
def mul (n : Nat) (a b : Mat) : Mat := mkMat n (fun i j =>
  (List.range n).foldl (fun s k => s + get a i k * get b k j) 0)
def trace (n : Nat) (a : Mat) : Nat := (List.range n).foldl (fun s i => s + get a i i) 0
def tracePowers (n : Nat) (a : Mat) : List Nat :=
  let (_, ts) := (List.range n).foldl (fun (p, ts) _ => (mul n p a, ts ++ [trace n p])) (a, [])
  ts

def expected : List Nat := [0,24,12,108,130,618,1134,4068,9210]
theorem traceA : tracePowers 9 (dualMat (disk false)) = expected := by decide
theorem traceB : tracePowers 9 (dualMat (disk true)) = expected := by decide

#print axioms faceCounts
#print axioms samePrimal
#print axioms boundaryDistinguishes
#print axioms uniqueFacetApex
#print axioms traceA
#print axioms traceB

end HodgeBallCritic
