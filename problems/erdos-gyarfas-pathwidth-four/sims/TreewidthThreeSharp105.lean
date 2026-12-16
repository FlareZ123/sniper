import Std

namespace TreewidthThreeSharp105

def gadget : List (List Nat) :=
  [[1,2,3], [0,2,4], [0,1,6], [0,7,27], [1,14,15], [6,7,8],
   [2,5,7], [3,5,6], [5,11,30], [13,16,22], [11,12,13], [8,10,12],
   [10,11,14], [9,10,15], [4,12,15], [4,13,14], [9,17,18], [16,18,19],
   [16,17,21], [17,28,29], [21,22,23], [18,20,22], [9,20,21], [20,25,30],
   [25,26,27], [23,24,26], [24,25,28], [3,24,29], [19,26,29], [19,27,28], [8,23]]

def graph : List (List Nat) :=
  gadget.take 30 ++ [gadget[30]! ++ [61]] ++
  ((gadget.take 30).map (fun a => a.map (· + 31))) ++
  [(gadget[30]!.map (· + 31)) ++ [30]]

def order : List Nat :=
  [0,6,10,14,16,21,24,28,1,7,11,15,17,22,25,29,2,12,18,26,5,13,20,27,4,19,23,3,8,9]

def eliminationOrder : List Nat := order ++ order.map (· + 31) ++ [30,61]

def nbr (g : List (List Nat)) (v : Nat) : List Nat := (g[v]?).getD []

def Walk (g : List (List Nat)) (v : Nat) : List Nat → Prop
  | [] => True
  | w :: ws => w ∈ nbr g v ∧ Walk g w ws

/-- A simple cycle of length L, listed from a designated starting vertex. -/
def Cycle (g : List (List Nat)) (L s : Nat) (tail : List Nat) : Prop :=
  s < g.length ∧ tail.length + 1 = L ∧ (s :: tail).Nodup ∧
  Walk g s (tail ++ [s])

def search (g : List (List Nat)) (s v : Nat) : Nat → List Nat → Bool
  | 0, _ => (nbr g v).contains s
  | k+1, used => (nbr g v).any fun w =>
      !(used.contains w) && search g s w k (w :: used)

/-- Every distinct path completing a cycle is explored by the bounded search. -/
theorem search_complete (g : List (List Nat)) (s : Nat) (tail : List Nat)
    (v : Nat) (used : List Nat) (hn : tail.Nodup)
    (hu : ∀ w ∈ tail, w ∉ used) (hw : Walk g v (tail ++ [s])) :
    search g s v tail.length used = true := by
  induction tail generalizing v used with
  | nil => simpa [search, Walk] using hw
  | cons w ws ih =>
    simp only [List.cons_append, Walk] at hw
    simp only [List.nodup_cons] at hn
    have hwu : w ∉ used := hu w (by simp)
    have hdis : ∀ a ∈ ws, a ∉ w :: used := by
      intro a ha
      simp only [List.mem_cons, not_or]
      constructor
      · intro h; subst a; exact hn.1 ha
      · exact hu a (by simp [ha])
    have hr := ih w (w :: used) hn.2 hdis hw.2
    simp only [List.length_cons, search, List.any_eq_true]
    exact ⟨w, hw.1, by simp [hwu, hr]⟩

def hasCycle (g : List (List Nat)) (L : Nat) : Bool :=
  (List.range g.length).any fun s => search g s s (L-1) [s]

theorem cycle_detected (g : List (List Nat)) (L s : Nat) (tail : List Nat)
    (h : Cycle g L s tail) : hasCycle g L = true := by
  rcases h with ⟨hs, hl, hn, hw⟩
  simp only [List.nodup_cons] at hn
  have hd : ∀ w ∈ tail, w ∉ [s] := by
    intro w hw'
    simp only [List.mem_singleton]
    intro he; subst w; exact hn.1 hw'
  have he : tail.length = L-1 := by omega
  unfold hasCycle
  apply List.any_eq_true.mpr
  refine ⟨s, List.mem_range.mpr hs, ?_⟩
  rw [← he]
  exact search_complete g s tail s [s] hn.2 hd hw

-- Boolean checks of a literal adjacency list, not an abstract generator profile.
def graphOK (g : List (List Nat)) : Bool :=
  (List.range g.length).all fun v =>
    let a := nbr g v
    a.length == 3 && a.Nodup && !(a.contains v) &&
      a.all (fun w => w < g.length && (nbr g w).contains v)

-- Eliminate a vertex by adding every edge of the clique on its current neighbors.
def elim (g : List (List Nat)) (v : Nat) : List (List Nat) :=
  let ns := nbr g v
  (List.range g.length).map fun w =>
    if w == v then []
    else if ns.contains w then ((nbr g w ++ ns).eraseDups).filter (fun a => a != v && a != w)
    else (nbr g w).filter (· != v)

def widthOK : List (List Nat) → List Nat → Bool
  | _, [] => true
  | g, v :: vs => (nbr g v).length <= 3 && widthOK (elim g v) vs

def connectedFrom (g : List (List Nat)) (seen : List Nat) : Nat → List Nat
  | 0 => seen
  | k+1 => connectedFrom g ((seen ++ seen.flatMap (nbr g)).eraseDups) k

def connectedOK (g : List (List Nat)) : Bool :=
  (connectedFrom g [0] g.length).length == g.length

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem graph_cubic : graph.length = 62 ∧ graphOK graph = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem no_four_computation : hasCycle graph 4 = false := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem no_eight_computation : hasCycle graph 8 = false := by decide

theorem no_four (s : Nat) (tail : List Nat) : ¬ Cycle graph 4 s tail := by
  intro h; have h' := cycle_detected graph 4 s tail h
  rw [no_four_computation] at h'; contradiction

theorem no_eight (s : Nat) (tail : List Nat) : ¬ Cycle graph 8 s tail := by
  intro h; have h' := cycle_detected graph 8 s tail h
  rw [no_eight_computation] at h'; contradiction

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem has_sixteen : Cycle graph 16 39 [42,43,45,46,44,40,47,49,48,50,59,57,56,54,61] := by simp [Cycle, Walk, nbr, graph, gadget, List.nodup_cons]

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem checked_order : eliminationOrder.Nodup ∧ eliminationOrder.length = graph.length ∧
    (∀ v ∈ eliminationOrder, v < graph.length) ∧ widthOK graph eliminationOrder = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem checked_connected : connectedOK graph = true := by decide

#print axioms search_complete
#print axioms cycle_detected
#print axioms graph_cubic
#print axioms no_four
#print axioms no_eight
#print axioms has_sixteen
#print axioms checked_order
#print axioms checked_connected

end TreewidthThreeSharp105
