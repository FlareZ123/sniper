import Std

/-! Concrete, kernel-checkable counts for the diameter-11 counterexample.
Vertices are natural numbers; graphs are literal lists of undirected edges.
The recursive function lists all matchings by excluding or including each edge.
A matching is maximal exactly when every graph edge touches a selected edge.
-/

abbrev Edge := Nat × Nat

def touches (e f : Edge) : Bool :=
  e.1 == f.1 || e.1 == f.2 || e.2 == f.1 || e.2 == f.2

def matchings : List Edge → List (List Edge)
  | [] => [[]]
  | e :: es =>
    let ms := matchings es
    ms ++ ((ms.filter fun m => !(m.any (touches e))).map (e :: ·))

def maximal (es : List Edge) (m : List Edge) : Bool :=
  es.all fun e => m.any (touches e)

def maximalMatchings (es : List Edge) : List (List Edge) :=
  (matchings es).filter (maximal es)

def hist (es : List Edge) (k : Nat) : Nat :=
  ((maximalMatchings es).filter fun m => m.length == k).length

def statistics (es : List Edge) : Nat × Nat :=
  let ms := maximalMatchings es
  (ms.length, (ms.map List.length).sum)

def conjecturedBase : List Edge :=
  [(0,1),(1,2),(2,3),(3,4),(4,5),(5,6),(6,7),(7,8),(8,9),(7,10)]

def challengerBase : List Edge :=
  [(0,1),(1,2),(1,3),(3,4),(4,5),(5,6),(6,7),(7,8),(8,9),(9,10)]

def removeRoot (es : List Edge) : List Edge :=
  es.filter fun e => e.1 != 0 && e.2 != 0

def attachTwoArms (es : List Edge) : List Edge :=
  es ++ [(0,11),(11,12),(0,13),(13,14)]

def conjectured : List Edge := attachTwoArms conjecturedBase

def challenger : List Edge := attachTwoArms challengerBase

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem baseCounts :
  statistics conjecturedBase = (14,60) ∧
  statistics (removeRoot conjecturedBase) = (11,42) ∧
  statistics challengerBase = (19,77) ∧
  statistics (removeRoot challengerBase) = (12,48) := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem concreteCounts :
  statistics conjectured = (36,216) ∧ statistics challenger = (43,259) := by decide

theorem strictAverage :
  (statistics conjectured).2 * (statistics challenger).1 <
  (statistics challenger).2 * (statistics conjectured).1 := by
  rw [concreteCounts.1, concreteCounts.2]
  decide

#print axioms baseCounts
#print axioms concreteCounts
#print axioms strictAverage
