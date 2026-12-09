import Std

/-! Finite certificate for the explicit P5 witness. No axioms beyond Lean's
standard reduction-based decision procedure are used. The accompanying
manuscript supplies the general all-order proofs and translation to graph
notions. Vertices of a graph of order n are 0,...,n-1; a neighbourhood is
represented by its list of vertices. -/
namespace GrundyReviewAgent6

abbrev Graph := List (List Nat)

def verts (G : Graph) := List.range G.length
def closedN (G : Graph) (v : Nat) := G[v]?.getD []
def adjacent (G : Graph) (u v : Nat) : Bool := u != v && (closedN G u).contains v
def subset (xs ys : List Nat) : Bool := xs.all (fun x => ys.contains x)
def privateN (G : Graph) (D : List Nat) (x : Nat) : List Nat :=
  (verts G).filter (fun v => (D.filter (fun y => (closedN G v).contains y)) == [x])
def minDom (G : Graph) (D : List Nat) : Bool :=
  (verts G).all (fun v => D.any (fun x => (closedN G v).contains x)) &&
  D.all (fun x => !(privateN G D x).isEmpty)
def allSets : List Nat → List (List Nat)
  | [] => [[]]
  | x :: xs => let ss := allSets xs; ss ++ ss.map (fun s => x :: s)
def gamma (G : Graph) : Nat :=
  ((allSets (verts G)).filter (minDom G)).foldl (fun k d => max k d.length) 0
def gammaSets (G : Graph) : List (List Nat) :=
  ((allSets (verts G)).filter (minDom G)).filter (fun d => d.length == gamma G)
def union (xs ys : List Nat) : List Nat := xs ++ ys.filter (fun y => !xs.contains y)
def legalLength (G : Graph) : Nat → List Nat → Nat
  | 0, _ => 0
  | fuel + 1, S =>
    (verts G).foldl (fun k v =>
      if subset (closedN G v) S then k
      else max k (1 + legalLength G fuel (union S (closedN G v)))) 0
def grundy (G : Graph) := legalLength G G.length []
def containedP (G : Graph) (D : List Nat) (v : Nat) : List Nat :=
  D.filter (fun x => subset (privateN G D x) (closedN G v))
def remainder (G : Graph) (D : List Nat) :=
  (verts G).filter (fun w => !D.contains w && !(D.any (fun x => (privateN G D x).contains w)))
def induced (G : Graph) (X : List Nat) : Graph :=
  X.map (fun v => (List.range X.length).filter (fun j => (closedN G v).contains (X[j]?.getD 0)))
def condition1 (G : Graph) (D : List Nat) : Bool :=
  ((verts G).filter (fun u => !D.contains u)).all (fun u =>
    2 <= (containedP G D u).length &&
    D.all (fun x => !(privateN G D x).contains u || (containedP G D u).contains x))
def condition2 (G : Graph) (D : List Nat) : Bool :=
  D.all (fun x => (privateN G D x).all (fun v =>
    (containedP G D v).all (fun j => j == x || (containedP G D v).any (adjacent G j))))
def condition3 (G : Graph) (D : List Nat) : Bool :=
  (remainder G D).all (fun w => D.all (fun i =>
    (containedP G D w).any (adjacent G i) || adjacent G w i || !(containedP G D w).contains i))
def condition4 (G : Graph) (D : List Nat) : Bool :=
  grundy (induced G (remainder G D)) <= D.length
def passes (G : Graph) (D : List Nat) : Bool :=
  condition1 G D && condition2 G D && condition3 G D && condition4 G D

def p5 : Graph := [[0,1],[0,1,2],[1,2,3],[2,3,4],[3,4]]

theorem p5_gamma : gamma p5 = 3 := by decide
theorem p5_unique_gamma : gammaSets p5 = [[0,2,4]] := by decide
theorem p5_grundy : grundy p5 = 4 := by decide
theorem p5_all_four_tests : (gammaSets p5).all (passes p5) = true := by decide

def noClosedTwins (G : Graph) : Bool :=
  (verts G).all (fun u => (verts G).all (fun v => u == v ||
    !(subset (closedN G u) (closedN G v) && subset (closedN G v) (closedN G u))))
def noOpenTwins (G : Graph) : Bool :=
  (verts G).all (fun u => (verts G).all (fun v => u == v ||
    let nu := (closedN G u).filter (fun x => x != u)
    let nv := (closedN G v).filter (fun x => x != v)
    !(subset nu nv && subset nv nu)))
def reachable (G : Graph) : Nat → List Nat → List Nat
  | 0, S => S
  | k+1, S => reachable G k (S.foldl (fun A v => union A (closedN G v)) S)
def connected (G : Graph) : Bool := !G.isEmpty && subset (verts G) (reachable G G.length [0])

theorem p5_scope : connected p5 && noClosedTwins p5 && noOpenTwins p5 = true := by decide

/- C6 has two maximum minimal dominating sets; it is a second concrete
witness with minimum degree 2. -/
def c6 : Graph := [[0,1,5],[0,1,2],[1,2,3],[2,3,4],[3,4,5],[0,4,5]]
theorem c6_gamma : gamma c6 = 3 := by decide
theorem c6_gammaSets : gammaSets c6 = [[1,3,5], [0,2,4]] := by decide
theorem c6_grundy : grundy c6 = 4 := by decide
theorem c6_all_four_tests : (gammaSets c6).all (passes c6) = true := by decide
theorem c6_scope : connected c6 && noClosedTwins c6 && noOpenTwins c6 = true := by decide

#print axioms p5_gamma
#print axioms p5_grundy
#print axioms p5_all_four_tests
#print axioms p5_scope
#print axioms c6_gammaSets
#print axioms c6_all_four_tests

/- Enumerate all simple labelled graphs of orders 1 through 4 by subsets
of unordered distinct vertex pairs. This also certifies minimal witness order. -/
def allEdgeSets : List (Nat × Nat) → List (List (Nat × Nat))
  | [] => [[]]
  | e :: es => let ss := allEdgeSets es; ss ++ ss.map (fun s => e :: s)
def allGraphs (n : Nat) : List Graph :=
  let vs := List.range n
  let es := vs.flatMap (fun i => (vs.filter (fun j => i < j)).map (fun j => (i,j)))
  (allEdgeSets es).map (fun edges =>
    vs.map (fun i => vs.filter (fun j => i == j || edges.contains (i,j) || edges.contains (j,i))))
def counterexample (G : Graph) : Bool :=
  connected G && noClosedTwins G && gamma G < grundy G && (gammaSets G).all (passes G)

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem no_smaller : ([1,2,3,4] : List Nat).all
    (fun n => (allGraphs n).all (fun G => !(counterexample G))) = true := by decide

theorem p5_counterexample : counterexample p5 = true := by decide
#print axioms no_smaller
#print axioms p5_counterexample

end GrundyReviewAgent6
