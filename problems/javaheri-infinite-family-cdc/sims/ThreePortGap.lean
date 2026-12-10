import Std
namespace ThreePortGap

-- Factor edge IDs, two triangular caps and one 14-cycle.
def F : List (Nat × Nat) := [(0,1),(0,2),(1,2),(3,4),(3,5),(4,5),
  (6,7),(6,19),(7,8),(8,9),(9,10),(10,11),(11,12),(12,13),
  (13,14),(14,15),(15,16),(16,17),(17,18),(18,19)]
def M : List (Nat × Nat) := [(0,10),(1,11),(2,18),(3,12),(4,15),(5,17),
  (6,16),(7,14),(8,13),(9,19)]
def canon (a b : Nat) : Nat × Nat := (min a b,max a b)
def fneigh (v : Nat) : List Nat := F.flatMap fun (a,b) =>
  if a==v then [b] else if b==v then [a] else []
def mate (v : Nat) : Nat := ((M.find? fun (a,b) => a==v || b==v).map fun (a,b) =>
  if a==v then b else a).getD 20

-- Start with a directed factor edge followed by its forced matching edge.
-- At each step choose an unused factor neighbor and its forced mate.
-- Closing via the initial vertex is accepted; other repeats are rejected.
def search (forbid : List (Nat × Nat)) (s : Nat) : Nat → List Nat → List (List Nat)
  | 0, _ => []
  | fuel+1, path => (fneigh path.getLast!).flatMap fun u =>
    if path.contains u || forbid.contains (canon path.getLast! u) then [] else
      let v := mate u
      if v==s then [path++[u]] else
        if path.contains v then [] else search forbid s fuel (path++[u,v])

def bad : List Nat := [1,2,18,19,9,8,13,14,7,6,16,15,4,3,12,11]
def badFactor : List (Nat × Nat) := [(1,2),(18,19),(8,9),(13,14),
  (6,7),(15,16),(3,4),(11,12)]

-- All simple alternating circuits through inner cap edge 12, oriented 1->2.
theorem exhaustive_inner : search [] 1 10 [1,2,18] =
  [[1,2,18,17,5,3,12,11],bad,
    [1,2,18,19,9,8,13,14,7,6,16,17,5,3,12,11]] := by decide

-- If the exceptional middle circuit is used, no simple alternating circuit
-- can cover the outer cap edge 35 without reusing its factor edges.
theorem bad_cannot_extend : search badFactor 5 10 [5,3,12] = [] := by decide

-- Explicit fractional certificate: numerator 2 for the first circuit,
-- numerator 1 for each of the eight others, common denominator 2.
def witness : List (Nat × List Nat) := [
  (2,[10,0,1,11]),
  (1,[13,8,7,14]),
  (1,[14,7,8,13,12,3,4,15]),
  (1,[16,6,19,9,8,13,12,3,5,17]),
  (1,[16,6,7,14,15,4,5,17]),
  (1,[17,5,3,12,11,1,2,18]),
  (1,[17,5,4,15,16,6,19,9,10,0,2,18]),
  (1,[18,2,0,10,9,19]),
  (1,[18,2,1,11,12,3,4,15,16,6,7,14,13,8,9,19])]
def edges (vs : List Nat) : List (Nat × Nat) := (List.range vs.length).map fun i =>
  canon vs[i]! vs[(i+1)%vs.length]!
def alternates (es : List (Nat × Nat)) : Bool := (List.range es.length).all fun i =>
  (F.contains es[i]! && M.contains es[(i+1)%es.length]!) ||
  (M.contains es[i]! && F.contains es[(i+1)%es.length]!)
def simple (vs : List Nat) : Bool := vs.length>=4 && vs.Nodup &&
  vs.all (· < 20) && alternates (edges vs)
def count (e : Nat × Nat) : Nat := (witness.map fun (n,vs) =>
  if (edges vs).contains e then n else 0).sum

theorem valid_fractional_cycles : witness.all (fun (_,vs) => simple vs) = true := by decide

theorem exact_fractional_counts : F.all (fun e => count e == 2) = true ∧
  M.all (fun e => count e == 4) = true := by decide

-- Cap pair ids 0=01, 1=02, 2=12; id 3 means no cap edge.
def inner (vs : List Nat) : Nat := ((List.range 3).find? fun p =>
  (edges vs).contains F[p]!).getD 3
def outer (vs : List Nat) : Nat := ((List.range 3).find? fun p =>
  (edges vs).contains F[p+3]!).getD 3
def pairCount (p q : Nat) : Nat := (witness.map fun (n,vs) =>
  if inner vs==p && outer vs==q then n else 0).sum

theorem fractional_transfer_table : (List.range 4).map (fun p =>
  (List.range 4).map (pairCount p)) =
  [[0,0,0,2],[0,0,1,1],[1,1,0,0],[1,1,1,1]] := by decide

-- Oriented facial walks give a cellular sphere embedding (Euler 20-30+12=2).
def faces : List (List Nat) := [[0,2,1],[0,10,9,19,18,2],[0,1,11,10],
  [1,2,18,17,5,3,12,11],[3,4,15,14,13,12],[3,5,4],[4,5,17,16,15],
  [6,19,9,8,7],[6,16,17,18,19],[6,7,14,15,16],[7,8,13,14],[8,9,10,11,12,13]]
def darts (vs : List Nat) : List (Nat × Nat) := (List.range vs.length).map fun i =>
  (vs[i]!,vs[(i+1)%vs.length]!)
def faceDarts : List (Nat × Nat) := faces.flatMap darts
def graphDarts : List (Nat × Nat) := (F++M).flatMap fun (a,b) => [(a,b),(b,a)]

theorem embedding_certificate : faces.length=12 ∧
  faces.all (fun vs => vs.length>=3 && vs.Nodup) = true ∧
  faceDarts.length=60 ∧ faceDarts.Nodup ∧
  graphDarts.all (fun e => faceDarts.contains e) = true := by decide

#print axioms exhaustive_inner
#print axioms bad_cannot_extend
#print axioms valid_fractional_cycles
#print axioms exact_fractional_counts
#print axioms fractional_transfer_table
#print axioms embedding_certificate
end ThreePortGap
