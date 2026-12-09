import Std
set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace SixDirectCertificate

def V : List Nat := List.range 10
def tree : List (Nat × Nat) :=
  [(0,1),(1,4),(1,5),(2,9),(3,4),(3,6),(3,8),(4,7),(6,9)]
def direct : List (Nat × Nat) :=
  [(2,8),(5,0),(6,5),(8,7),(0,9),(2,7)]
def kernel : List (Nat × Nat) := tree ++ direct

def degree (v : Nat) (es : List (Nat × Nat)) : Nat :=
  (es.filter fun e => e.1 == v || e.2 == v).length
def cubicBool : Bool := V.all fun v => degree v kernel == 3
def cutSize (mask : Nat) : Nat :=
  kernel.foldl (fun n e =>
    if mask.testBit e.1 != mask.testBit e.2 then n + 1 else n) 0

def minCutThreeBool : Bool :=
  (List.range 1024).all fun m =>
    if m == 0 || m == 1023 then true else cutSize m >= 3

def popcount6 (m : Nat) : Nat :=
  ((List.range 6).filter fun i => m.testBit i).length

def pairRows : List Nat := [6,9,18,20,33,40]
def treeCutMasks : List Nat := [18,20,6,33,60,53,9,40,49]

def hitsAllRows (chosen : Nat) : Bool :=
  pairRows.all fun row => Nat.land chosen row != 0
def hitsAllTreeRows (chosen : Nat) : Bool :=
  treeCutMasks.all fun row => Nat.land chosen row != 0

def integerCover : Nat :=
  ((List.range 64).filter hitsAllRows).map popcount6 |>.foldl Nat.min 7
def integerCoverAllTreeRows : Nat :=
  ((List.range 64).filter hitsAllTreeRows).map popcount6 |>.foldl Nat.min 7

def rowSizeTwo : Bool := pairRows.all fun row => popcount6 row == 2
def everyTreeRowDominated : Bool := treeCutMasks.all fun m =>
  pairRows.any fun r => Nat.land r m == r
def allMinimalRowsPresent : Bool := pairRows.all fun r => treeCutMasks.contains r

def columnDegree (j : Nat) : Nat :=
  (pairRows.filter fun row => row.testBit j).length
def columnsTwice : Bool := (List.range 6).all fun j => columnDegree j == 2

def pairOfTreeEdges : List (Nat × Nat) :=
  (List.range 9).flatMap fun i =>
    (List.range 9).filterMap fun j =>
      if i < j then some (i,j) else none

def endpointsCoverBranches (i j : Nat) : Bool :=
  [1,3,4].all fun v =>
    let a := tree.getD i (0,0)
    let b := tree.getD j (0,0)
    a.1 == v || a.2 == v || b.1 == v || b.2 == v

def actualCoveringPairs : List (Nat × Nat) :=
  pairOfTreeEdges.filter fun p => endpointsCoverBranches p.1 p.2
def expectedCoveringPairs : List (Nat × Nat) :=
  [(0,4),(1,4),(1,5),(1,6),(2,4)]

def pathEdges : List Nat → List (Nat × Nat)
  | [] => []
  | [_] => []
  | x :: y :: xs => (x,y) :: pathEdges (y :: xs)
def pathLast : List Nat → Nat
  | [] => 99
  | [x] => x
  | _ :: xs => pathLast xs
def pathEndpoints (p : List Nat) : Nat × Nat :=
  (p.headD 99, pathLast p)

structure TreeSplitCase where
  i : Nat
  j : Nat
  a : List Nat
  b : List Nat
  c : List Nat
  deriving Repr

def splitCases : List TreeSplitCase :=
  [ ⟨0,4,[0],[5,1,4,7],[8,3,6,9,2]⟩
  , ⟨1,4,[0,1,5],[8,3,6,9,2],[4,7]⟩
  , ⟨1,5,[0,1,5],[2,9,6],[8,3,4,7]⟩
  , ⟨1,6,[0,1,5],[2,9,6,3,4,7],[8]⟩
  , ⟨2,4,[0,1,4,7],[8,3,6,9,2],[5]⟩ ]

def caseVertices (p : TreeSplitCase) : List Nat := p.a ++ p.b ++ p.c
def caseEdges (p : TreeSplitCase) : List (Nat × Nat) :=
  pathEdges p.a ++ pathEdges p.b ++ pathEdges p.c
def edgeInTree (e : Nat × Nat) : Bool :=
  tree.contains e || tree.contains (e.2,e.1)
def edgeInList (e : Nat × Nat) (es : List (Nat × Nat)) : Bool :=
  es.contains e || es.contains (e.2,e.1)
def validSplitCase (p : TreeSplitCase) : Bool :=
  (caseVertices p).Nodup && (caseVertices p).length == 10 &&
  V.all (fun v => (caseVertices p).contains v) &&
  (caseEdges p).all edgeInTree &&
  (tree.filter fun e => !(edgeInList e (caseEdges p))) ==
    [tree.getD p.i (0,0), tree.getD p.j (0,0)]
def allSplitCasesValid : Bool := splitCases.all validSplitCase

def endpointA : List (Nat × Nat) := splitCases.map fun p => pathEndpoints p.a
def endpointB : List (Nat × Nat) := splitCases.map fun p => pathEndpoints p.b
def endpointC : List (Nat × Nat) := splitCases.map fun p => pathEndpoints p.c

def directEdge (u v : Nat) : Bool :=
  direct.contains (u,v) || direct.contains (v,u)
def witnessVertices : List Nat := [0,1,5,6,3,4,7,8,2,9]
def witnessEdges : List (Nat × Nat) :=
  [(0,1),(1,5),(5,6),(6,3),(3,4),(4,7),(7,8),(8,2),(2,9),(9,0)]
def edgeInKernel (e : Nat × Nat) : Bool :=
  kernel.contains e || kernel.contains (e.2,e.1)
def pathLastCycle : List Nat → Nat
  | [] => 99
  | [x] => x
  | _ :: xs => pathLastCycle xs
def cycleEdgesFromVertices (vs : List Nat) : List (Nat × Nat) :=
  match vs with
  | [] => []
  | x :: _ => pathEdges vs ++ [(pathLastCycle vs, x)]
def witnessValid : Bool :=
  witnessVertices.length == 10 && witnessVertices.Nodup &&
  witnessEdges.all edgeInKernel &&
  (witnessEdges.filter fun e => directEdge e.1 e.2).length == 4

def joinsEndpoints (x y : Nat × Nat) : Bool :=
  directEdge x.1 y.1 || directEdge x.1 y.2 ||
  directEdge x.2 y.1 || directEdge x.2 y.2
def componentPairCode (a b c : Nat × Nat) : Nat :=
  (if joinsEndpoints a b then 1 else 0) +
  (if joinsEndpoints a c then 2 else 0) +
  (if joinsEndpoints b c then 4 else 0)
def endpointPairCodes : List Nat :=
  (List.range 5).map fun i =>
    componentPairCode
      (endpointA.getD i (0,0))
      (endpointB.getD i (0,0))
      (endpointC.getD i (0,0))

theorem kernel_is_cubic : cubicBool = true := by decide
theorem kernel_is_three_edge_connected : minCutThreeBool = true := by decide
theorem six_link_integer_cover_is_four : integerCover = 4 := by decide
theorem full_nine_cut_integer_cover_is_four : integerCoverAllTreeRows = 4 := by decide
theorem six_pair_rows_have_size_two : rowSizeTwo = true := by decide
theorem all_tree_rows_redundant_over_six_pairs : everyTreeRowDominated = true := by decide
theorem all_six_minimal_pairs_occur : allMinimalRowsPresent = true := by decide
theorem each_link_occurs_twice_in_dual : columnsTwice = true := by decide
theorem only_five_omitted_tree_edge_pairs_cover_branch_vertices :
    actualCoveringPairs = expectedCoveringPairs := by decide
theorem five_tree_split_cases_are_exact : allSplitCasesValid = true := by decide
theorem endpoint_joining_pairs_match_tour_case_table :
    endpointPairCodes = [5,4,5,4,3] := by decide
theorem witness_order_matches_edges :
    cycleEdgesFromVertices witnessVertices = witnessEdges := by decide
theorem explicit_four_direct_hamiltonian_cycle : witnessValid = true := by decide

end SixDirectCertificate

#print axioms SixDirectCertificate.kernel_is_cubic
#print axioms SixDirectCertificate.kernel_is_three_edge_connected
#print axioms SixDirectCertificate.six_link_integer_cover_is_four
#print axioms SixDirectCertificate.full_nine_cut_integer_cover_is_four
#print axioms SixDirectCertificate.five_tree_split_cases_are_exact
#print axioms SixDirectCertificate.endpoint_joining_pairs_match_tour_case_table
#print axioms SixDirectCertificate.witness_order_matches_edges
#print axioms SixDirectCertificate.explicit_four_direct_hamiltonian_cycle
