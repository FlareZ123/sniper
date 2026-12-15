import Lean

namespace RomanTwoConnected149

-- All matrices are on consecutive cliques; entries outside the two layers
-- are false.  The 2x4 and 4x2 pair is the one exceptional even start.
def cross (a b i j : Nat) : Bool :=
  if i >= a || j >= b then false else
  match a, b with
  | 2, 4 => i == 0 || j == 1 || j == 2
  | 4, 2 => i == 0 || ((i == 1 || i == 2) && j == 0)
  | 2, 3 => i == 0 || j == 0
  | 3, 2 => i == 0 || j == 0
  | 1, 2 | 2, 2 | 2, 1 => true
  | _, _ => false

def rowDegree (a b i : Nat) : Nat :=
  ((List.range b).filter (cross a b i)).length

def colDegree (a b j : Nat) : Nat :=
  ((List.range a).filter (fun i => cross a b i j)).length

def degree (a b c i : Nat) : Nat :=
  (b-1) + colDegree a b i + rowDegree b c i

def patterns : List (Nat × Nat × Nat) :=
  [(0,1,2), (1,2,4), (2,4,2), (4,2,2),
   (1,2,2), (3,2,2), (2,2,3), (2,3,2),
   (2,2,1), (2,1,0)]

def pairs : List (Nat × Nat) := [(1,2), (2,2), (2,1), (2,3), (3,2), (2,4), (4,2)]

def nested (a b : Nat) : Bool :=
  (List.range a).all fun i => (List.range a).all fun j =>
    ((List.range b).all fun k => !cross a b i k || cross a b j k) ||
    ((List.range b).all fun k => !cross a b j k || cross a b i k)

def matchingTwo (a b : Nat) : Bool :=
  (List.range a).any fun i => (List.range a).any fun j =>
    (List.range b).any fun k => (List.range b).any fun l =>
      i != j && k != l && cross a b i k && cross a b j l

theorem exactLayerParity :
  patterns.all (fun (a,b,c) => (List.range b).all fun i => degree a b c i % 2 == 0) = true := by decide

theorem exactNestedRows : pairs.all (fun (a,b) => nested a b) = true := by decide

theorem exactPredecessorReach :
  pairs.all (fun (a,b) => (List.range b).all fun j => colDegree a b j > 0) = true := by decide

theorem exactTwoMatching :
  [(2,2),(2,3),(3,2),(2,4),(4,2)].all (fun (a,b) => matchingTwo a b) = true := by decide

theorem exactMarkedCenters :
  [(1,2,4),(2,2,3),(2,2,1)].all (fun (a,b,c) =>
    colDegree a b 0 == a && rowDegree b c 0 == c) = true := by decide

-- Arithmetic after the graph-theoretic layer/group decomposition.
theorem interiorTriple (a b c : Nat) (ha : 2 ≤ a) (hb : 2 ≤ b) (hc : 2 ≤ c)
    (hodd : (a+b+c) % 2 = 1) : 7 ≤ a+b+c := by omega

theorem endTriple (a b c : Nat) (ha : 1 ≤ a) (hb : 2 ≤ b) (hc : 2 ≤ c) : 5 ≤ a+b+c := by omega

theorem minInteriorWithFirstLarge (a b c : Nat) (ha : 3 ≤ a) (hb : 2 ≤ b) (hc : 2 ≤ c)
    (hmin : a+b+c = 7) : a = 3 ∧ b = 2 ∧ c = 2 := by omega

theorem minEndWithLastSingleton (a b c : Nat) (ha : 2 ≤ a) (hb : 2 ≤ b) (hc : 1 ≤ c)
    (hmin : a+b+c = 5) : a = 2 ∧ b = 2 ∧ c = 1 := by omega

theorem parityRaisesLowerBound (t n : Nat) (ht : 2 ≤ t) (hlo : 7*t-4 ≤ n)
    (hne : n ≠ 7*t-4) (hpar : n % 2 = t % 2) : 7*t-2 ≤ n := by omega

theorem evenConstructionSize (t : Nat) (ht : 2 ≤ t) : 7 + 7*(t-2) + 5 = 7*t-2 := by omega

theorem oddConstructionSize (t : Nat) (ht : 1 ≤ t) : 1 + 7*(t-1) + 5 = 7*t-1 := by omega

-- For r>=6 and d>r a 2-connected graph has at least 2d>=14 vertices.
theorem noLargerRSmallCounterexample (r d n : Nat) (hr : 6 ≤ r) (hd : r < d)
    (hn : 2*d ≤ n) : 14 ≤ n := by omega

#print axioms exactLayerParity
#print axioms exactNestedRows
#print axioms exactPredecessorReach
#print axioms exactTwoMatching
#print axioms exactMarkedCenters
#print axioms interiorTriple
#print axioms endTriple
#print axioms minInteriorWithFirstLarge
#print axioms minEndWithLastSingleton
#print axioms parityRaisesLowerBound
#print axioms evenConstructionSize
#print axioms oddConstructionSize
#print axioms noLargerRSmallCounterexample

end RomanTwoConnected149
