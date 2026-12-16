import Std

/- An independently checkable finite edge-domination lower bound for the
   40-vertex counterexample. No Mathlib or external SAT oracle. -/
namespace AchourCounterexample124

abbrev Edge := Nat × Nat

def touches (e f : Edge) : Bool :=
  e.1 == f.1 || e.1 == f.2 || e.2 == f.1 || e.2 == f.2

-- Labels 0..8 are private leaves, 9..11 the centers. Index 17 is
-- a virtual bridge meeting the branch only at vertex 3.
def localEdge (i : Fin 18) : Edge :=
  match i.val with
  | 0 => (1,3)
  | 1 => (0,7)
  | 2 => (7,5)
  | 3 => (2,4)
  | 4 => (8,5)
  | 5 => (1,6)
  | 6 => (6,2)
  | 7 => (8,0)
  | 8 => (0,9)
  | 9 => (1,9)
  | 10 => (2,9)
  | 11 => (3,10)
  | 12 => (4,10)
  | 13 => (5,10)
  | 14 => (6,11)
  | 15 => (7,11)
  | 16 => (8,11)
  | _ => (3,12)

def internal (i : Fin 17) : Fin 18 := ⟨i.val, by omega⟩

def allLocal : List (Fin 18) := List.ofFn id

def obligations : List (Fin 17) := List.ofFn id

-- All sublists of length at most k; the recursion is on the input list.
def smallSubsets {α : Type} (k : Nat) (xs : List α) : List (List α) :=
  match xs with
  | [] => [[]]
  | x :: tl =>
    match k with
    | 0 => [[]]
    | k+1 => smallSubsets (k+1) tl ++ (smallSubsets k tl).map (x :: ·)

theorem sublist_mem_smallSubsets {α : Type} {xs ys : List α}
    (h : ys.Sublist xs) (k : Nat) (hk : ys.length ≤ k) :
    ys ∈ smallSubsets k xs := by
  induction h generalizing k with
  | slnil => simp [smallSubsets]
  | @cons l₁ l₂ a h ih =>
    cases k with
    | zero =>
      have hz : l₁ = [] := List.length_eq_zero_iff.mp (by omega)
      simp [smallSubsets, hz]
    | succ k =>
      simp only [smallSubsets, List.mem_append]
      exact Or.inl (ih (k+1) hk)
  | @cons_cons l₁ l₂ a h ih =>
    cases k with
    | zero => simp at hk
    | succ k =>
      simp only [smallSubsets, List.mem_append, List.mem_map]
      exact Or.inr ⟨l₁, ih k (by simp at hk; omega), rfl⟩

def localCovered (js : List (Fin 18)) : Bool :=
  obligations.all fun i => js.any fun j => touches (localEdge (internal i)) (localEdge j)

-- The exact certificate has sum_{j=0}^4 binom(18,j)=4048 leaves.
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem localCertificate :
    (smallSubsets 4 allLocal).all (fun js => !localCovered js) = true := by
  decide

theorem localLower (s : Fin 18 → Bool)
    (h : ∀ i : Fin 17, ∃ j : Fin 18, s j = true ∧
      touches (localEdge (internal i)) (localEdge j) = true) :
    5 ≤ (allLocal.filter s).length := by
  let js := allLocal.filter s
  have hc : localCovered js = true := by
    apply List.all_eq_true.mpr
    intro i hi
    obtain ⟨j,hj,ht⟩ := h i
    apply List.any_eq_true.mpr
    refine ⟨j, ?_, ht⟩
    exact List.mem_filter.mpr ⟨List.mem_ofFn.mpr ⟨j,rfl⟩,hj⟩
  change 5 ≤ js.length
  by_cases hn : 5 ≤ js.length
  · exact hn
  · have hk : js.length ≤ 4 := by omega
    have hs : js.Sublist allLocal := List.filter_sublist
    have hm := sublist_mem_smallSubsets hs 4 hk
    have hf := List.all_eq_true.mp localCertificate js hm
    simp [hc] at hf

inductive EdgeIndex where
  | branch : Fin 3 → Fin 18 → EdgeIndex
  | central : Fin 3 → EdgeIndex
  deriving DecidableEq

def edge : EdgeIndex → Edge
  | .branch b i =>
    if i.val = 17 then (12*b.val+3, if b.val < 2 then 37 else 38)
    else (12*b.val+(localEdge i).1,12*b.val+(localEdge i).2)
  | .central i => (36,37+i.val)

-- All possible edges touching an internal obligation of branch b belong
-- to branch b, and the touch relation is exactly the local relation.
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem branchTouches : ∀ b c : Fin 3, ∀ i : Fin 17, ∀ j : Fin 18,
    touches (edge (.branch b (internal i))) (edge (.branch c j)) = true →
      b = c ∧ touches (localEdge (internal i)) (localEdge j) = true := by
  decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem branchNoCentral : ∀ b : Fin 3, ∀ i : Fin 17, ∀ j : Fin 3,
    touches (edge (.branch b (internal i))) (edge (.central j)) = false := by
  decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem centralObligation : ∀ b : Fin 3, ∀ j : Fin 18,
    touches (edge (.central 2)) (edge (.branch b j)) = false := by
  decide

def branchCount (s : EdgeIndex → Bool) (b : Fin 3) : Nat :=
  (allLocal.filter fun i => s (.branch b i)).length

def centralCount (s : EdgeIndex → Bool) : Nat :=
  ((List.ofFn (fun i : Fin 3 => i)).filter fun i => s (.central i)).length

def edgeCount (s : EdgeIndex → Bool) : Nat :=
  branchCount s 0 + branchCount s 1 + branchCount s 2 + centralCount s

def Dominating (s : EdgeIndex → Bool) : Prop :=
  ∀ q : EdgeIndex, ∃ p : EdgeIndex, s p = true ∧ touches (edge q) (edge p) = true

theorem branchLower (s : EdgeIndex → Bool) (h : Dominating s) (b : Fin 3) :
    5 ≤ branchCount s b := by
  apply localLower
  intro i
  obtain ⟨p,hp,ht⟩ := h (.branch b (internal i))
  cases p with
  | branch c j =>
    obtain ⟨hbc,hl⟩ := branchTouches b c i j ht
    subst c
    exact ⟨j,hp,hl⟩
  | central j =>
    rw [branchNoCentral b i j] at ht
    contradiction

theorem centralLower (s : EdgeIndex → Bool) (h : Dominating s) :
    1 ≤ centralCount s := by
  obtain ⟨p,hp,ht⟩ := h (.central 2)
  cases p with
  | branch b j =>
    rw [centralObligation b j] at ht
    contradiction
  | central j =>
    have hm : j ∈ (List.ofFn (fun i : Fin 3 => i)).filter (fun i => s (.central i)) :=
      List.mem_filter.mpr ⟨List.mem_ofFn.mpr ⟨j,rfl⟩,hp⟩
    have hn := List.length_pos_of_mem hm
    exact hn

-- Stronger than required: every edge-dominating set, even nonmatching,
-- has at least 16 edges in the explicit 40-vertex graph.
theorem fullLower (s : EdgeIndex → Bool) (h : Dominating s) :
    16 ≤ edgeCount s := by
  have h0 := branchLower s h 0
  have h1 := branchLower s h 1
  have h2 := branchLower s h 2
  have hc := centralLower s h
  unfold edgeCount
  omega

-- Explicit 16-edge matching (one 5-edge matching per branch and the
-- central pendant spoke). Branch local indices 0,3,1,4,14.
def witness : EdgeIndex → Bool
  | .branch _ j => j.val == 0 || j.val == 3 || j.val == 1 || j.val == 4 || j.val == 14
  | .central j => j.val == 2

theorem witnessCount : edgeCount witness = 16 := by decide

-- Universal quantification over the small explicit edge domains.
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem witnessDominates : Dominating witness := by
  intro q
  cases q with
  | branch b i =>
    have h : ∀ b : Fin 3, ∀ i : Fin 18, ∃ j : Fin 18,
      witness (.branch b j) = true ∧ touches (edge (.branch b i)) (edge (.branch b j)) = true := by decide
    obtain ⟨j,hj,ht⟩ := h b i
    exact ⟨.branch b j,hj,ht⟩
  | central i =>
    exact ⟨.central 2, by decide, by
      have h : ∀ i : Fin 3, touches (edge (.central i)) (edge (.central 2)) = true := by decide
      exact h i⟩

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem witnessDisjointBranches : ∀ b c : Fin 3, ∀ i j : Fin 18,
    witness (.branch b i) = true → witness (.branch c j) = true →
    (b ≠ c ∨ i ≠ j) → touches (edge (.branch b i)) (edge (.branch c j)) = false := by
  decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem witnessDisjointCentral : ∀ b : Fin 3, ∀ i : Fin 18, ∀ j : Fin 3,
    witness (.branch b i) = true → witness (.central j) = true →
    touches (edge (.branch b i)) (edge (.central j)) = false := by
  decide

-- Full graph structure and independent domination.
def branches : List (Fin 3) := List.ofFn id

def allEdges : List EdgeIndex :=
  (branches.flatMap fun b => allLocal.map (EdgeIndex.branch b)) ++ branches.map EdgeIndex.central

def normalizedEdge (e : Edge) : Edge := (min e.1 e.2, max e.1 e.2)

theorem edgeListNodup : (allEdges.map (fun q => normalizedEdge (edge q))).Nodup := by decide

theorem edgeListSize : allEdges.length = 57 := by decide

theorem edgeEndpoints : allEdges.all (fun q => (edge q).1 < 40 && (edge q).2 < 40 && (edge q).1 != (edge q).2) = true := by decide

def vtx (n : Nat) : Fin 40 := Fin.ofNat 40 n

def groups : List (Fin 10) := List.ofFn id

def groupVertices (g : Fin 10) : List (Fin 40) :=
  if g.val < 9 then
    let b := g.val / 3
    let j := g.val % 3
    [vtx (12*b+3*j), vtx (12*b+3*j+1), vtx (12*b+3*j+2), vtx (12*b+9+j)]
  else [36,37,38,39]

def center (g : Fin 10) : Fin 40 :=
  if g.val < 9 then vtx (12*(g.val/3)+9+g.val%3) else 36

def allVertices : List (Fin 40) := groups.flatMap groupVertices

theorem allVerticesNodup : allVertices.Nodup := by decide

theorem allVerticesSize : allVertices.length = 40 := by decide

theorem allVerticesComplete : ∀ v : Fin 40, v ∈ allVertices := by decide

def adjacent (u v : Fin 40) : Bool := allEdges.any fun q =>
  let e := edge q
  (u.val == e.1 && v.val == e.2) || (u.val == e.2 && v.val == e.1)

def closedNeighbor (u v : Fin 40) : Bool := u == v || adjacent u v

def degree (v : Fin 40) : Nat := (allVertices.filter (adjacent v)).length

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem maxDegree : (∀ v : Fin 40, degree v ≤ 3) ∧ degree 36 = 3 := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem groupIsClosedNeighborhood : ∀ g : Fin 10, ∀ v : Fin 40,
    closedNeighbor (center g) v = true ↔ v ∈ groupVertices g := by decide

def VertexDominating (s : Fin 40 → Bool) : Prop :=
  ∀ v : Fin 40, ∃ w : Fin 40, s w = true ∧ closedNeighbor v w = true

def vertexCount (s : Fin 40 → Bool) : Nat := (allVertices.filter s).length

theorem count_groups_lower (s : Fin 40 → Bool) (h : VertexDominating s) :
    ∀ gs : List (Fin 10), gs.length ≤ ((gs.flatMap groupVertices).filter s).length := by
  intro gs
  induction gs with
  | nil => simp
  | cons g gs ih =>
    obtain ⟨w, hw, hcw⟩ := h (center g)
    have hm : w ∈ (groupVertices g).filter s := List.mem_filter.mpr ⟨(groupIsClosedNeighborhood g w).mp hcw,hw⟩
    have hp := List.length_pos_of_mem hm
    simp only [List.flatMap_cons, List.filter_append, List.length_append, List.length_cons]
    omega

theorem dominatingLower (s : Fin 40 → Bool) (h : VertexDominating s) : 10 ≤ vertexCount s := by
  have hg := count_groups_lower s h groups
  change 10 ≤ ((groups.flatMap groupVertices).filter s).length
  simpa only [groups, List.length_ofFn] using hg

def centerSelection (v : Fin 40) : Bool := (groups.map center).contains v

theorem centerCount : vertexCount centerSelection = 10 := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem centersDominate : VertexDominating centerSelection := by
  unfold VertexDominating
  decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem centersIndependent : ∀ u v : Fin 40,
    centerSelection u = true → centerSelection v = true → adjacent u v = false := by decide

-- A finite rooted spanning-tree certificate establishes connectedness.
def parent (v : Fin 40) : Fin 40 := vtx ([9,3,6,37,10,10,1,5,5,1,3,6,
  21,15,18,37,22,22,13,17,17,13,15,18,
  33,27,30,38,34,34,25,29,29,25,27,30,36,36,36,36].getD v.val 36)

def depth (v : Fin 40) : Nat := [5,3,5,2,4,4,4,5,5,4,3,5,
  5,3,5,2,4,4,4,5,5,4,3,5,
  5,3,5,2,4,4,4,5,5,4,3,5,0,1,1,1].getD v.val 0

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem treeCertificate : ∀ v : Fin 40, v = 36 ∨
    (depth (parent v) < depth v ∧ adjacent (parent v) v = true) := by decide

inductive Reachable : Fin 40 → Prop where
  | root : Reachable 36
  | step {u v : Fin 40} : Reachable u → adjacent u v = true → Reachable v

theorem reachableBound (n : Nat) : ∀ v : Fin 40, depth v ≤ n → Reachable v := by
  induction n with
  | zero =>
    intro v hv
    rcases treeCertificate v with hr | ⟨hd,ha⟩
    · rw [hr]; exact Reachable.root
    · omega
  | succ n ih =>
    intro v hv
    rcases treeCertificate v with hr | ⟨hd,ha⟩
    · rw [hr]; exact Reachable.root
    · exact Reachable.step (ih (parent v) (by omega)) ha

theorem connected : ∀ v : Fin 40, Reachable v := by
  intro v
  exact reachableBound (depth v) v (by omega)

-- The indexed count really is the cardinality of the selected edge list.
theorem allEdgesCount (s : EdgeIndex → Bool) : (allEdges.filter s).length = edgeCount s := by
  unfold allEdges branches edgeCount branchCount centralCount
  simp [List.ofFn_succ, List.ofFn_zero, List.flatMap_cons, List.filter_append, List.filter_map,
    List.length_append, Function.comp_def, Nat.add_assoc]
  cases h0 : s (.central 0) <;> cases h1 : s (.central 1) <;>
    cases h2 : s (.central 2) <;> simp [h0,h1,h2]

def IsMatching (s : EdgeIndex → Bool) : Prop :=
  ∀ p q : EdgeIndex, s p = true → s q = true → p ≠ q → touches (edge p) (edge q) = false

theorem witnessMatching : IsMatching witness := by
  intro p q hp hq hne
  cases p with
  | branch b i =>
    cases q with
    | branch c j =>
      apply witnessDisjointBranches b c i j hp hq
      by_cases hbc : b = c
      · right
        intro hij
        exact hne (by rw [hbc,hij])
      · exact Or.inl hbc
    | central j => exact witnessDisjointCentral b i j hp hq
  | central i =>
    cases q with
    | branch b j =>
      have h := witnessDisjointCentral b j i hq hp
      have hs : ∀ e f : Edge, touches e f = touches f e := by
        intro e f
        unfold touches
        simp [BEq.comm, Bool.or_comm, Bool.or_left_comm]
      rw [hs]
      exact h
    | central j =>
      have hi : i.val = 2 := by simpa [witness] using hp
      have hj : j.val = 2 := by simpa [witness] using hq
      have hij : i = j := Fin.ext (hi.trans hj.symm)
      exact False.elim (hne (by rw [hij]))

-- In the usual graph-theoretic definition, a matching is maximal iff it
-- dominates all edges. The following packages the complete numerical facts.
theorem numericalCounterexample :
    (∀ s : EdgeIndex → Bool, IsMatching s → Dominating s → 16 ≤ edgeCount s) ∧
    (IsMatching witness ∧ Dominating witness ∧ edgeCount witness = 16) ∧
    (∀ s : Fin 40 → Bool, VertexDominating s → 10 ≤ vertexCount s) ∧
    (VertexDominating centerSelection ∧ vertexCount centerSelection = 10) ∧
    ((3 * 10 + 1) / 2 < 16) := by
  exact ⟨fun s _ h => fullLower s h, ⟨witnessMatching,witnessDominates,witnessCount⟩,
    dominatingLower, ⟨centersDominate,centerCount⟩, by decide⟩

#print axioms localCertificate
#print axioms localLower
#print axioms branchTouches
#print axioms fullLower
#print axioms witnessCount
#print axioms witnessDominates
#print axioms witnessDisjointBranches
#print axioms witnessDisjointCentral
#print axioms maxDegree
#print axioms dominatingLower
#print axioms centersIndependent
#print axioms connected
#print axioms allEdgesCount
#print axioms numericalCounterexample
end AchourCounterexample124
