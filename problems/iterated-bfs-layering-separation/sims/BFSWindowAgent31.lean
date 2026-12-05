import Std

/-! Concrete finite breadth-first windows for the small exceptional cap
cases. No external graph package, no `native_decide`, no admitted facts.
The Reach inductive relation uses exactly one edge or a wait at each step;
thus Reach at t means existence of an ordinary walk of length <= t.
-/
namespace BFSWindowAgent31

abbrev Adj := Nat → Nat → Bool

inductive Reach (V : List Nat) (adj : Adj) (r : Nat) : Nat → Nat → Prop where
  | zero : r ∈ V → Reach V adj r 0 r
  | step {n u v : Nat} : Reach V adj r n u → v ∈ V →
      (u = v ∨ adj u v = true) → Reach V adj r (n+1) v

def ball (V : List Nat) (adj : Adj) (r : Nat) : Nat → List Nat
  | 0 => V.filter (fun v => v == r)
  | n+1 => V.filter (fun v => (ball V adj r n).any (fun u => u == v || adj u v))

theorem ball_correct (V : List Nat) (adj : Adj) (r n v : Nat) :
    v ∈ ball V adj r n ↔ Reach V adj r n v := by
  induction n generalizing v with
  | zero =>
    simp only [ball, List.mem_filter, beq_iff_eq]
    constructor
    · rintro ⟨hv, rfl⟩
      exact Reach.zero hv
    · intro h
      cases h with
      | zero hr => exact ⟨hr, rfl⟩
  | succ n ih =>
    simp only [ball, List.mem_filter, List.any_eq_true, Bool.or_eq_true, beq_iff_eq]
    constructor
    · rintro ⟨hv, u, hu, he⟩
      exact Reach.step ((ih u).mp hu) hv he
    · intro h
      cases h with
      | step hu hv he => exact ⟨hv, _, (ih _).mpr hu, he⟩

/-- The window of distance layers j and j+1 (the lower cut is empty at j=0). -/
def window (V : List Nat) (adj : Adj) (r j : Nat) : List Nat :=
  (ball V adj r (j+1)).filter (fun v => j == 0 || !(ball V adj r (j-1)).contains v)

/-- Exact correspondence to the path-defined two-distance-layer window. -/
theorem window_correct (V : List Nat) (adj : Adj) (r j v : Nat) :
    v ∈ window V adj r j ↔ Reach V adj r (j+1) v ∧
      (j = 0 ∨ ¬ Reach V adj r (j-1) v) := by
  simp [window, List.mem_filter, ball_correct]

/-- A direct star-forest test for a finite induced bipartite graph: no edge
joins two vertices whose degrees in the window are both at least two.
For a finite simple graph, this predicate implies every nonisolated component
is a star: a vertex of degree >=2 has only degree-one neighbors; otherwise
all vertices in the component have degree <=1. -/
def degree (V : List Nat) (adj : Adj) (u : Nat) : Nat :=
  (V.filter (adj u)).length

def starForest (V : List Nat) (adj : Adj) : Bool :=
  V.all (fun u => V.all (fun v => !(adj u v) || degree V adj u <= 1 || degree V adj v <= 1))

def K23 : Adj := fun u v => ((u < 2) != (v < 2)) && u < 5 && v < 5

def k4Edges : List (Nat × Nat) := [(0,1),(0,2),(0,3),(1,2),(1,3),(2,3)]

/-- Subdivision of the simple K4: original vertices 0..3, midpoints 4..9. -/
def subK4 : Adj := fun u v =>
  if u < 4 ∧ 4 ≤ v then
    match k4Edges[v-4]? with
    | some (a,b) => u == a || u == b
    | none => false
  else if v < 4 ∧ 4 ≤ u then
    match k4Edges[u-4]? with
    | some (a,b) => v == a || v == b
    | none => false
  else false

/-- The exact legal root at an A vertex of K_{2,3}. -/
theorem k23_root_windows :
    (List.range 5).all (fun j => starForest (window (List.range 5) K23 0 j) K23) = true := by decide

theorem k23_proper : (ball (List.range 5) K23 0 1).length < 5 := by decide

/-- The exact legal root at the midpoint of edge 0--1 in S(K4). -/
theorem subK4_root_windows :
    (List.range 10).all (fun j => starForest (window (List.range 10) subK4 4 j) subK4) = true := by decide

theorem subK4_proper : (ball (List.range 10) subK4 4 1).length < 10 := by decide

end BFSWindowAgent31

#print axioms BFSWindowAgent31.ball_correct
#print axioms BFSWindowAgent31.window_correct
#print axioms BFSWindowAgent31.k23_root_windows
#print axioms BFSWindowAgent31.k23_proper
#print axioms BFSWindowAgent31.subK4_root_windows
#print axioms BFSWindowAgent31.subK4_proper
