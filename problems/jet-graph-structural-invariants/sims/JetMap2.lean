import Std

/-! Independent finite oriented-map certificates for the constructive half of
  the jet planarity classification. No external planarity oracle is assumed.
  The mathematical bridge is the standard rotation-system theorem: a connected
  graph with one cyclic order of darts at each vertex gives an orientable
  cellular embedding, and Euler characteristic two gives the sphere.
-/
namespace JetMap2
abbrev Dart := Nat × Nat

def cyclicDarts (xs : List Nat) : List Dart :=
  xs.zip (xs.drop 1 ++ xs.take 1)

def corners (xs : List Nat) : List (Dart × Nat) :=
  (cyclicDarts xs).zip (xs.drop 2 ++ xs.take 2)

def literalAdj (n k : Nat) (base : List Dart) (marks : List Nat)
    (x y : Nat) : Bool :=
  decide (x<n*k ∧ y<n*k) &&
  (((base.contains (x/k,y/k) || base.contains (y/k,x/k)) &&
      decide (x%k+y%k<k)) ||
    (decide (x/k=y/k) && marks.contains (x/k) &&
     decide ((x%k=0 ∧ y%k=1) ∨ (x%k=1 ∧ y%k=0))))

def edgesAdj (edges : List Dart) (x y : Nat) : Bool :=
  edges.contains (x,y) || edges.contains (y,x)

def neighbors (n : Nat) (adj : Nat → Nat → Bool) (x : Nat) : List Nat :=
  (List.range n).filter (adj x)

def allDarts (n : Nat) (adj : Nat → Nat → Bool) : List Dart :=
  (List.range n).flatMap (fun x => (neighbors n adj x).map (fun y => (x,y)))

def reachStep (n : Nat) (adj : Nat → Nat → Bool) (seen : List Nat) : List Nat :=
  (List.range n).filter (fun v => seen.contains v || seen.any (fun u => adj u v))

def connectedCheck (n : Nat) (adj : Nat → Nat → Bool) : Bool :=
  decide (n>0) &&
  (((List.range n).foldl (fun seen _ => reachStep n adj seen) [0]).length == n)

/-- Each row lists exactly the distinct neighbors once, in cyclic order;
    each dart is used in exactly one facial walk; every facial turn is
    the prescribed successor in that row. Thus these are actual face orbits,
    not merely a balanced collection of closed walks. -/
def mapCert (n : Nat) (adj : Nat → Nat → Bool)
    (rot faces : List (List Nat)) : Bool :=
  let D := allDarts n adj
  let FD := faces.flatMap cyclicDarts
  connectedCheck n adj &&
  (List.range n).all (fun x => !adj x x && (List.range n).all (fun y => adj x y == adj y x)) &&
  (rot.length == n) &&
  (List.range n).all (fun x =>
    let ns := neighbors n adj x
    let row := rot[x]!
    row.length == ns.length && ns.all (fun y => row.count y == 1)) &&
  faces.all (fun f => decide (2≤f.length) && f.all (fun x => decide (x<n))) &&
  (FD.length == D.length) && D.all (fun d => FD.count d == 1) &&
  (faces.flatMap corners).all (fun c =>
    (cyclicDarts rot[c.1.2]!).contains (c.1.1,c.2)) &&
  (n+faces.length == D.length/2+2)

/-- A direct semantic certificate on the actual literal jet adjacency. -/
def jetMapCert (n k : Nat) (base : List Dart) (marks : List Nat)
    (rot faces : List (List Nat)) : Bool :=
  mapCert (n*k) (literalAdj n k base marks) rot faces

theorem markedBridge : jetMapCert 2 2 [(0,1)] [0,1]
  [[1,3,2],[0,2],[3,1,0],[0,2]]
  [[0,1,2],[0,2,3],[0,3,2,1]] = true := by decide

theorem markedTriangle : jetMapCert 3 2 [(0,1),(0,2),(1,2)] [0,1]
  [[1,4,3,5,2],[4,0,2],[5,3,4,1,0],[2,0,4],[2,3,0,1],[0,2]]
  [[0,1,2],[0,2,5],[0,3,4],[0,4,1],[0,5,2,3],[1,4,2],[2,4,3]] = true := by decide

theorem markedDiamond : jetMapCert 4 2 [(0,1),(0,2),(0,3),(1,2),(1,3)] [2,3]
  [[7,6,3,4,5,2],[4,6,2],[5,4,1,6,7,0],[0,6,4],[2,5,0,3,1],[2,0,4],[0,7,2,1,3],[0,2,6]]
  [[0,2,5],[0,3,6],[0,4,3],[0,5,4],[0,6,7],[0,7,2],[1,2,6],[1,4,2],[1,6,3,4],[2,4,5],[2,7,6]] = true := by decide

theorem unmarkedK4 : jetMapCert 4 2 [(0,1),(0,2),(0,3),(1,2),(1,3),(2,3)] []
  [[5,6,3,4,7,2],[4,6,2],[7,4,1,6,5,0],[0,6,4],[2,7,0,3,6,1],[0,2,6],[0,5,2,1,4,3],[2,0,4]]
  [[0,2,7],[0,3,6],[0,4,3],[0,5,2],[0,6,5],[0,7,4],[1,2,6],[1,4,2],[1,6,4],[2,4,7],[2,5,6],[3,4,6]] = true := by decide

theorem secondTriangle : jetMapCert 3 3 [(0,1),(0,2),(1,2)] []
  [[6,5,4,7,8,3],[7,4,6,3],[3,6],[8,7,1,2,6,0],[7,0,6,1],[0,6],[5,0,3,2,1,4],[1,3,0,4],[0,3]]
  [[0,3,8],[0,4,6,5],[0,5,6],[0,6,3],[0,7,4],[0,8,3,7],[1,3,2,6],[1,4,7],[1,6,4],[1,7,3],[2,3,6]] = true := by decide

theorem thirdEdge : jetMapCert 2 4 [(0,1)] []
  [[7,6,5,4],[5,6,4],[4,5],[4],[3,2,1,0],[2,0,1],[0,1],[0]]
  [[0,4,3,4,2,5],[0,5,1,6],[0,6,1,4,0,7],[1,5,2,4]] = true := by decide

theorem secondEdge : jetMapCert 2 3 [(0,1)] []
  [[5,4,3],[4,3],[3],[2,1,0],[0,1],[0]]
  [[0,3,2,3,1,4],[0,4,1,3,0,5]] = true := by decide

theorem pathExtensionDisk : mapCert 7 (edgesAdj [(2,0),(0,3),(3,1),(1,2),(2,4),(2,5),(3,4),(3,5),(0,6),(6,4)])
  [[2,6,3],[2,3],[0,1,5,4],[0,4,5,1],[2,3,6],[2,3],[0,4]]
  [[2,0,6,4],[0,3,4,6],[2,4,3,5],[2,5,3,1],[1,3,0,2]] = true := by decide

end JetMap2

#print axioms JetMap2.markedBridge
#print axioms JetMap2.markedTriangle
#print axioms JetMap2.markedDiamond
#print axioms JetMap2.unmarkedK4
#print axioms JetMap2.secondTriangle
#print axioms JetMap2.thirdEdge
#print axioms JetMap2.secondEdge
#print axioms JetMap2.pathExtensionDisk
