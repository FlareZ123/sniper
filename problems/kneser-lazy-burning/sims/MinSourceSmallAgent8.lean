import Lean

namespace MinSourceSmallAgent8

set_option maxRecDepth 100000
set_option maxHeartbeats 0

-- All triples on nine labelled points, represented by masks.
def isTriple (x : Nat) : Bool :=
  ((List.range 9).filter (fun j => x.testBit j)).length == 3

def vertices : List Nat := (List.range 512).filter isTriple

def singleton (x : Nat) : Nat := 1 <<< x
def family (xs : List Nat) : Nat := xs.foldl (fun b x => b ||| singleton x) 0
def count (b : Nat) : Nat := (vertices.filter (fun x => b.testBit x)).length
def allVertices : Nat := family vertices

-- Each edge is a literal partition; enumerate it once.
def partitions : List (Nat × Nat × Nat) :=
  vertices.flatMap fun a => vertices.filterMap fun b =>
    let c := 511 ^^^ a ^^^ b
    if a < b && b < c && (a &&& b) == 0 then some (a,b,c) else none

def step (old : Nat) : Nat :=
  partitions.foldl (fun acc (a,b,c) =>
    let aB := old.testBit a
    let bB := old.testBit b
    let cB := old.testBit c
    let acc := if aB && bB then acc ||| singleton c else acc
    let acc := if aB && cB then acc ||| singleton b else acc
    if bB && cB then acc ||| singleton a else acc) old

def sourceRound (b x : Nat) : Nat := step b ||| singleton x

def schedule : List Nat := [28,56,388,7,224,11,400,97]
def afterSources : Nat := schedule.foldl sourceRound 0
def scheduleNine : List Nat := [134,37,324,328,292,88,35,194,224]

def three (b : Nat) : Nat := step (step (step b))

def cyclicSeven : Nat := family [7,14,28,56,112,224,193]
def closedSeven : Nat := step (three cyclicSeven)
def lastCyclic : Nat := 131
def missingCyclic : Nat := 146

theorem literal_vertex_edge_count : vertices.length = 84 ∧ partitions.length = 280 := by decide

theorem schedule_uses_eight_distinct_triples :
    schedule.length = 8 ∧ schedule.Nodup ∧ schedule.all (fun x => vertices.contains x) = true := by decide

theorem optimal_eight_source_schedule : three afterSources = allVertices := by decide

theorem nine_source_fast_schedule : scheduleNine.length = 9 ∧ scheduleNine.Nodup ∧ scheduleNine.all (fun x => vertices.contains x) = true ∧ step (scheduleNine.foldl sourceRound 0) = allVertices := by decide

theorem seven_seed_closure : count closedSeven = 45 ∧ step closedSeven = closedSeven := by decide

theorem cyclic_last_obstruction :
    (three (closedSeven ||| singleton lastCyclic)).testBit missingCyclic = false ∧
    count (three (closedSeven ||| singleton lastCyclic)) = 83 ∧
    allVertices.testBit missingCyclic = true := by decide

#print axioms literal_vertex_edge_count
#print axioms schedule_uses_eight_distinct_triples
#print axioms optimal_eight_source_schedule
#print axioms nine_source_fast_schedule
#print axioms seven_seed_closure
#print axioms cyclic_last_obstruction

end MinSourceSmallAgent8
