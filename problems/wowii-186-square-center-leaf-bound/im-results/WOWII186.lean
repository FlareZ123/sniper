import Std

/-! Independent finite certificate for the eight-vertex WOWII 186 witness.
    Only Lean core/Std. No native_decide, no imported graph axioms. -/
namespace WOWII186

def vertices : List Nat := List.range 8
def edges : List (Nat × Nat) := [(0,1),(0,2),(1,6),(2,5),(2,7),(3,4),(3,5),(4,5),(4,6),(4,7),(6,7)]
def adj (u v : Nat) : Bool := edges.contains (min u v, max u v)
def members (m : Nat) : List Nat := vertices.filter (fun v => (m / (2^v)) % 2 == 1)
def masks : List Nat := List.range (2^8)

def independent (xs : List Nat) : Bool :=
  xs.all (fun u => xs.all (fun v => !adj u v))
def dominates (xs : List Nat) : Bool :=
  vertices.all (fun v => xs.contains v || xs.any (fun u => adj u v))
def step (allowed reached : List Nat) : List Nat :=
  allowed.filter (fun v => reached.contains v || reached.any (fun u => adj u v))
def reach (allowed : List Nat) (u : Nat) : Nat → List Nat
  | 0 => [u]
  | k+1 => step allowed (reach allowed u k)
def connected (xs : List Nat) : Bool :=
  match xs.head? with
  | none => false
  | some u => (reach xs u 7).length == xs.length

def alpha : Nat := masks.foldl (fun best m =>
  let xs := members m
  if independent xs then max best xs.length else best) 0

def gamma : Nat := masks.foldl (fun best m =>
  let xs := members m
  if connected xs && dominates xs then min best xs.length else best) 8

-- All walks may be shortened to at most seven edges in a connected graph of order eight.
def dist (u v : Nat) : Nat :=
  (List.range 8).foldl (fun best k => if (reach vertices u k).contains v then min best k else best) 8

def squareEcc (u : Nat) : Nat := vertices.foldl (fun best v => max best ((dist u v + 1)/2)) 0

def sqRadius : Nat := vertices.foldl (fun best u => min best (squareEcc u)) 8

def centers : List Nat := vertices.filter (fun u => squareEcc u == sqRadius)
def neighborhood : List Nat := vertices.filter (fun v => centers.any (fun u => adj u v))
def setEcc : Nat := vertices.foldl (fun best v =>
  max best (centers.foldl (fun m u => min m (dist u v)) 8)) 0

set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem witness : connected vertices = true ∧ alpha = 3 ∧ gamma = 4 ∧
    centers = [2,6,7] ∧ neighborhood.length = 7 ∧ setEcc = 2 := by
  decide

-- The two independent color classes of a six-vertex induced path.
theorem bipartite_lower : independent [1,7,5] = true ∧ independent [6,2,3] = true := by decide

-- L_s = n - gamma_c and b <= 2 alpha; these elementary general graph lemmas
-- are proved in the accompanying manuscript, not assumed as axioms here.
theorem violates : 8 - gamma + 2 * alpha < neighborhood.length + 2 * setEcc := by
  rw [witness.2.1, witness.2.2.1, witness.2.2.2.2.1, witness.2.2.2.2.2]
  decide

#print axioms witness
#print axioms violates
end WOWII186
