import Std

/-! Independent finite checks for the terminal-merge proof of Agent 136.
The graph-theoretic hypotheses, clause construction and elimination of
metric collisions remain in the independent prose review.  These lemmas
formalize the height arithmetic, path-step identities, and finite
endpoint-cover allocation without additional axioms. -/
namespace TernaryCollision123

/-- Equality of normalized codes d(v,s)-h(v) without natural subtraction. -/
def sameCode (dx dy hx hy : Nat) : Prop := dx + hy = dy + hx

/-- A rising-descendant mark of the higher vertex contradicts equal code. -/
theorem rising_mark_separates (hx hy hs dx dy : Nat)
    (lt : hy < hx) (rise : hx + dx = hs) (bound : hs ≤ hy + dy) :
    ¬ sameCode dx dy hx hy := by
  unfold sameCode
  omega

/-- An unmarked higher sink with two distinct marked parents cannot tie
at a lower height: either parent forces zero distance and a unit gap. -/
theorem higher_sink_parent (hx hy d : Nat) (lt : hy < hx)
    (tie : sameCode 1 d hx hy) : hx = hy + 1 ∧ d = 0 := by
  unfold sameCode at tie
  omega

/-- Tightness of the lower vertex when the upper vertex has excess two. -/
theorem higher_pure_forces_tight (hx hy k dx dy : Nat)
    (lt : hy < hx) (excess : hx + dx = k + 2)
    (lower : k ≤ hy + dy) (tie : sameCode dx dy hx hy) :
    hx = hy + 1 ∧ hy + dy = k := by
  unfold sameCode at tie
  omega

/-- Actual height lists: an edge changes height by exactly one. -/
def stepPath : Nat → List Nat → Prop
  | _, [] => True
  | h, k :: ks => (k = h + 1 ∨ h = k + 1) ∧ stepPath k ks

def ups : Nat → List Nat → Nat
  | _, [] => 0
  | h, k :: ks => (if h < k then 1 else 0) + ups k ks

def downs : Nat → List Nat → Nat
  | _, [] => 0
  | h, k :: ks => (if k < h then 1 else 0) + downs k ks

def endHeight : Nat → List Nat → Nat
  | h, [] => h
  | _, k :: ks => endHeight k ks

/-- Count up and down steps and balance the displacement on the path. -/
theorem step_balance (h : Nat) (ks : List Nat) (valid : stepPath h ks) :
    ups h ks + downs h ks = ks.length ∧
    h + ups h ks = endHeight h ks + downs h ks := by
  induction ks generalizing h with
  | nil => simp [ups, downs, endHeight]
  | cons k ks ih =>
    simp only [stepPath] at valid
    obtain ⟨len, bal⟩ := ih k valid.2
    simp only [ups, downs, endHeight, List.length_cons]
    rcases valid.1 with h1 | h2
    · have hlt : h < k := by omega
      have hn : ¬ k < h := by omega
      simp [hlt, hn]
      omega
    · have hlt : k < h := by omega
      have hn : ¬ h < k := by omega
      simp [hlt, hn]
      omega

/-- A tight walk ending at a higher height has no downward edge. -/
theorem tight_is_rising (h : Nat) (ks : List Nat)
    (valid : stepPath h ks) (tight : h + ks.length = endHeight h ks) :
    downs h ks = 0 := by
  have ⟨len, bal⟩ := step_balance h ks valid
  omega

/-- In a bipartite height graph, a walk with excess two has exactly one
falling edge. This applies to the actual shortest walks in the review. -/
theorem excess_two_one_down (h : Nat) (ks : List Nat)
    (valid : stepPath h ks) (excess : h + ks.length = endHeight h ks + 2) :
    downs h ks = 1 := by
  have ⟨len, bal⟩ := step_balance h ks valid
  omega

/-- A finite family of already allocated edge endpoints covers every
vertex of a rooted forest other than its designated roots. In the actual
construction each edge to a child is selected at that child. -/
def orientedEndpoints (parentEdges : List (Nat × Nat)) : List Nat :=
  parentEdges.map Prod.snd

theorem cover_from_parent_edges (verts roots : List Nat)
    (edges : List (Nat × Nat))
    (parent : ∀ v ∈ verts, v ∈ roots ∨ ∃ u, (u,v) ∈ edges) :
    ∀ v ∈ verts, v ∈ roots ++ orientedEndpoints edges := by
  intro v hv
  rcases parent v hv with hr | ⟨u,he⟩
  · exact List.mem_append_left _ hr
  · apply List.mem_append_right
    exact List.mem_map.mpr ⟨(u,v),he,rfl⟩

/-- The selected endpoints use at most one mark per ordinary edge, plus
at most two prescribed gates (duplicates can only reduce the set). -/
theorem endpoint_list_budget (r b : Nat) (edges : List (Nat × Nat)) :
    (r :: b :: orientedEndpoints edges).length = edges.length + 2 := by
  simp [orientedEndpoints]

/-! A concrete certificate for the twelve-vertex unanchored example.
`walkLayer` constructs reachable vertices in at most one more edge.
All checks are finite Boolean computations using kernel `decide`. -/
def exampleEdges : List (Nat × Nat) :=
  [(0,1),(0,2),(0,3),(0,4),(1,5),(1,6),(2,7),(3,8),(4,9),
   (5,10),(7,10),(8,10),(6,11),(9,11)]

def adjacent (u v : Nat) : Bool :=
  exampleEdges.contains (u,v) || exampleEdges.contains (v,u)

def vertices : List Nat := List.range 12

def walkLayer (removed : Nat) (old : List Nat) : List Nat :=
  vertices.filter (fun v => v != removed &&
    (old.contains v || old.any (fun u => adjacent u v)))

def layers (removed u : Nat) : Nat → List Nat
  | 0 => if u == removed then [] else [u]
  | n+1 => walkLayer removed (layers removed u n)

def connectedAfter (removed : Nat) : Bool :=
  let rem := vertices.filter (fun v => v != removed)
  match rem with
  | [] => true
  | u :: _ => rem.all (fun v => (layers removed u 11).contains v)

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem example_two_connected_check : vertices.all connectedAfter = true := by
  decide

/-- The first index in the sequence of reachable layers that contains v. -/
def distAux (u v : Nat) : Nat :=
  ((List.range 12).find? (fun n => (layers 12 u n).contains v)).getD 12

/-- Cache the five vectors to make the finite kernel check efficient. -/
def marked : List Nat := [0,8,9,10,11]

def distanceTable : List (List Nat) :=
  vertices.map (fun v => marked.map (fun s => distAux v s))

def normalized (row : List Nat) : List Int :=
  row.map (fun (d : Nat) => (d : Int) - (row.headD 0 : Int))

def codes : List (List Int) := distanceTable.map normalized

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem example_drs_check : codes.Nodup := by
  decide

#print axioms example_two_connected_check
#print axioms example_drs_check

#print axioms rising_mark_separates
#print axioms higher_sink_parent
#print axioms higher_pure_forces_tight
#print axioms step_balance
#print axioms tight_is_rising
#print axioms excess_two_one_down
#print axioms cover_from_parent_edges
#print axioms endpoint_list_budget
end TernaryCollision123
