import Std

abbrev Edge := Nat × Nat

/-- K_{3,3} with the edge (2,5) deleted, joined by a bridge to C4. -/
def witnessEdges : List Edge :=
  [(0,1),(0,3),(0,5),(1,2),(1,4),(2,3),(3,4),(4,5),
   (0,6),(6,7),(7,8),(8,9),(9,6)]

def subsets : List α → List (List α)
  | [] => [[]]
  | x :: xs =>
      let ss := subsets xs
      ss ++ ss.map (fun s => x :: s)

def covered (M : List Edge) (v : Nat) : Bool :=
  M.any (fun e => e.1 == v || e.2 == v)

def disjointEdges (e f : Edge) : Bool :=
  e.1 != f.1 && e.1 != f.2 && e.2 != f.1 && e.2 != f.2

def isMatching (M : List Edge) : Bool :=
  M.all (fun e =>
    (M.filter (fun f => f != e)).all (fun f => disjointEdges e f))

/-- A matching is maximal iff no graph edge has both endpoints uncovered. -/
def isMaximal (M : List Edge) : Bool :=
  witnessEdges.all (fun e => covered M e.1 || covered M e.2)

def maximalMatchings : List (List Edge) :=
  (subsets witnessEdges).filter (fun M => isMatching M && isMaximal M)

def countOfSize (k : Nat) : Nat :=
  (maximalMatchings.filter (fun M => M.length == k)).length

def totalSize : Nat :=
  (maximalMatchings.map List.length).foldl (fun a b => a + b) 0

theorem witness_edge_count : witnessEdges.length = 13 := by native_decide

theorem witness_cyclomatic_number : 13 - 10 + 1 = 4 := by decide

theorem witness_maximal_matching_list_nodup : maximalMatchings.Nodup := by
  native_decide

theorem witness_maximal_matching_count : maximalMatchings.length = 20 := by
  native_decide

theorem witness_size4_count : countOfSize 4 = 12 := by native_decide

theorem witness_perfect_matching_count : countOfSize 5 = 8 := by native_decide

theorem witness_all_maximal_matchings_have_size_4_or_5 :
    maximalMatchings.all (fun M => M.length == 4 || M.length == 5) = true := by
  native_decide

theorem witness_sum_of_maximal_matching_sizes : totalSize = 88 := by
  native_decide
