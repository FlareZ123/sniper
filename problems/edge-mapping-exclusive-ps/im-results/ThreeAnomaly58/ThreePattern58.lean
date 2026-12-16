import Std

namespace ThreePattern58

def edges : List (Nat × Nat) := [(0,1),(0,2),(1,0),(1,2),(2,0),(2,1)]
def perms : List (List Nat) := [[0,1,2],[0,2,1],[1,0,2],[1,2,0],[2,0,1],[2,1,0]]
def bit (m k : Nat) : Bool := (m / 2^k) % 2 == 1
def idx (a b : Nat) : Nat := if a == 0 then if b == 1 then 0 else 1
  else if a == 1 then if b == 0 then 2 else 3
  else if b == 0 then 4 else 5

def relabel (m : Nat) (p : List Nat) : Nat :=
  ((edges.zipIdx).map fun ((a,b),k) => if bit m k then 2^(idx p[a]! p[b]!) else 0).sum

def reps : List Nat := [1,3,5,6,7,10,11,15,21,23,25,27,30,31,63]

def canonical (m : Nat) : Nat := (perms.map (relabel m)).foldl min 64

theorem nonemptyCoverage : (List.range 64 |>.drop 1).all (fun m => reps.contains (canonical m)) = true := by decide

theorem representativesExact : (List.range 64 |>.drop 1 |>.filter (fun m => canonical m == m)) = reps := by decide

theorem boundedProjection (e residual outside : Nat) (h : residual + e ≤ 12)
    (ho : 2*outside ≤ 6) : 3 + residual + outside + e ≤ 18 := by omega

theorem oddParityCompletion (k o : Nat) (hk : k = 3) (hp : o % 2 = k % 2)
    (h : o < 5) : o ≤ k := by omega

-- Capacity multisets at a saturated center with at most three holes.
-- Each positive size below 5 must have a matching size, and sizes <=2
-- cannot belong to any cycle (all contributions are >=3).
def coverSmall (xs : List Nat) : Bool :=
  xs.all (fun a => a >= 3 && a <= 5 && (xs.filter (· == a)).length % 2 == 0)

theorem threeHolesNoCover : ([[2],[3,4],[4,4,4]] : List (List Nat)).all (fun a => !coverSmall a) = true := by decide

theorem siteHoleShapes : ([[4],[4,4,4],[4,3],[3],[3,4],[2]] : List (List Nat)).all (fun a => !coverSmall a) = true := by decide

#print axioms nonemptyCoverage
#print axioms representativesExact
#print axioms boundedProjection
#print axioms oddParityCompletion
#print axioms threeHolesNoCover
#print axioms siteHoleShapes
end ThreePattern58
