import Std

namespace LLTSeven90
set_option maxRecDepth 100000
set_option maxHeartbeats 0

/-- The seven-vertex DAG, in topological vertex order. -/
def edges : List (Nat × Nat) := [(0,1),(0,2),(0,4),(1,4),(2,4),(3,4),(1,5),(1,6)]
def vertices : List Nat := List.range 7

def member (mask v : Nat) : Bool := mask.testBit v

def color (a b v : Nat) : Nat := if member a v then 0 else if v = b then 1 else 2

def blockMasks : List (Nat × Nat) :=
  ((List.range 128).filter (fun a => (vertices.filter (member a)).length == 2)).flatMap
    (fun a => (vertices.filter (fun b => !(member a b))).map (fun b => (a,b)))

def indeg (e : List (Nat × Nat)) (a b v : Nat) : Nat :=
  (e.filter (fun x => x.2 == v && color a b x.1 == color a b v)).length

def rooted (e : List (Nat × Nat)) (a b : Nat) : Bool :=
  (List.range 3).all (fun i => (vertices.filter (fun v => color a b v == i && indeg e a b v == 0)).length == 1)

def allowed (e : List (Nat × Nat)) (a b : Nat) : Bool :=
  e.all (fun x => color a b x.1 <= color a b x.2)

def chosen (s : Nat) : List (Nat × Nat) :=
  (edges.zipIdx).filterMap (fun x => if member s x.2 then some x.1 else none)

def legalBlocks : List (Nat × Nat) := blockMasks.filter (fun ab => rooted edges ab.1 ab.2)

def profiles : List (List Nat × Nat) := legalBlocks.map (fun ab =>
  (vertices.map (indeg edges ab.1 ab.2),
    (edges.filter (fun x => color ab.1 ab.2 x.1 < color ab.1 ab.2 x.2)).length))

def goodMasks (ab : Nat × Nat) : List Nat :=
  (List.range 256).filter (fun s => allowed (chosen s) ab.1 ab.2 && rooted (chosen s) ab.1 ab.2)

def histogram (bs : List (Nat × Nat)) : List Nat :=
  (List.range 9).map (fun d => ((bs.flatMap goodMasks).filter (fun s => (chosen s).length == d)).length)

theorem graph_check : edges.length = 8 ∧ edges.Nodup ∧
    edges.all (fun x => x.1 < x.2 && x.2 < 7) = true := by decide

theorem block_count : blockMasks.length = 105 := by decide

theorem full_graph_blocks : legalBlocks = [(5,3),(20,3),(24,2),(24,5),(24,6)] := by decide

theorem profile_check : profiles = [
    ([0,0,1,0,1,1,1],4), ([0,1,0,0,1,1,1],0),
    ([0,1,0,0,1,1,1],0), ([0,1,1,0,1,0,1],0), ([0,1,1,0,1,1,0],0)] := by decide

/-- Literal selected-edge computation, restricted to the five possible block
partitions identified by the full-graph zero-indegree criterion. -/
theorem coefficient_check : histogram legalBlocks = [0,0,0,0,5,4,6,4,1] := by decide

def Unimodal (a : List Nat) : Prop :=
  ∃ k : Nat, ∀ i j : Nat, i ≤ j → j < a.length →
    (j ≤ k → a[i]! ≤ a[j]!) ∧ (k ≤ i → a[j]! ≤ a[i]!)

theorem not_unimodal : ¬ Unimodal (histogram legalBlocks) := by
  rw [coefficient_check]
  rintro ⟨k,h⟩
  by_cases hk : 5 ≤ k
  · have hh := (h 4 5 (by omega) (by decide)).1 hk
    simp at hh
  · have hh := (h 5 6 (by omega) (by decide)).2 (by omega)
    simp at hh

#print axioms graph_check
#print axioms block_count
#print axioms full_graph_blocks
#print axioms profile_check
#print axioms coefficient_check
#print axioms not_unimodal
end LLTSeven90
