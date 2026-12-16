import Std

namespace GreedyWitness98

-- Vertices are indexed by their position in a topological ordering.
def arc (a : Nat → Nat → Bool) (z v : Nat) : Bool :=
  if z < v then a z v else false

def Good (a : Nat → Nat → Bool) (s u : List Nat) : Prop :=
  (∀ x ∈ u, ∃ z ∈ s, arc a z x = true) ∧
  (∀ x ∈ u, ∀ y ∈ u, x ≠ y → ∃ z ∈ s, arc a z x ≠ arc a z y)

def Bad (a : Nat → Nat → Bool) (s u : List Nat) (x : Nat) : Prop :=
  (∀ z ∈ s, arc a z x = false) ∨
    ∃ y ∈ u, y < x ∧ ∀ z ∈ s, arc a z x = arc a z y

-- Reverse-chronological selected list: each head has its original
-- certificate against the earlier selected tail and a permanent outside pool.
def Witnessed (a : Nat → Nat → Bool) (u : List Nat) : List Nat → Prop
  | [] => True
  | x :: s => Bad a s u x ∧ Witnessed a u s

def Disjoint (s u : List Nat) : Prop := ∀ x ∈ s, x ∉ u

def StateOK (a : Nat → Nat → Bool) (s u : List Nat) : Prop :=
  Good a s u ∧ Disjoint s u ∧ Witnessed a u s

theorem bad_enlarge_outside (a : Nat → Nat → Bool) (s u : List Nat) (x y : Nat)
    (h : Bad a s u x) : Bad a s (y :: u) x := by
  rcases h with h | ⟨v, hv, hlt, he⟩
  · exact Or.inl h
  · exact Or.inr ⟨v, List.mem_cons_of_mem _ hv, hlt, he⟩

theorem witnessed_enlarge_outside (a : Nat → Nat → Bool) (s u : List Nat) (y : Nat)
    (h : Witnessed a u s) : Witnessed a (y :: u) s := by
  induction s with
  | nil => trivial
  | cons x s ih =>
    exact ⟨bad_enlarge_outside a s u x y h.1, ih h.2⟩

theorem select_preserves_good (a : Nat → Nat → Bool) (s u : List Nat) (x : Nat)
    (h : Good a s u) : Good a (x :: s) u := by
  constructor
  · intro v hv
    obtain ⟨z, hz, ha⟩ := h.1 v hv
    exact ⟨z, List.mem_cons_of_mem _ hz, ha⟩
  · intro v hv w hw hne
    obtain ⟨z, hz, ha⟩ := h.2 v hv w hw hne
    exact ⟨z, List.mem_cons_of_mem _ hz, ha⟩

theorem no_bad_has_domination (a : Nat → Nat → Bool) (s u : List Nat) (x : Nat)
    (h : ¬ Bad a s u x) : ∃ z ∈ s, arc a z x = true := by
  classical
  apply Classical.byContradiction
  intro hnone
  apply h
  left
  intro z hz
  cases he : arc a z x with
  | false => rfl
  | true => exact False.elim (hnone ⟨z, hz, he⟩)

theorem no_bad_has_separation (a : Nat → Nat → Bool) (s u : List Nat) (x y : Nat)
    (hy : y ∈ u) (hlt : y < x) (h : ¬ Bad a s u x) :
    ∃ z ∈ s, arc a z x ≠ arc a z y := by
  classical
  apply Classical.byContradiction
  intro hnone
  apply h
  right
  refine ⟨y, hy, hlt, ?_⟩
  intro z hz
  apply Classical.byContradiction
  intro hne
  exact hnone ⟨z, hz, hne⟩

theorem skip_preserves_good (a : Nat → Nat → Bool) (s u : List Nat) (x : Nat)
    (hu : ∀ y ∈ u, y < x) (hgood : Good a s u) (h : ¬ Bad a s u x) :
    Good a s (x :: u) := by
  constructor
  · intro v hv
    rcases List.mem_cons.mp hv with rfl | hv
    · exact no_bad_has_domination a s u v h
    · exact hgood.1 v hv
  · intro v hv w hw hne
    rcases List.mem_cons.mp hv with he | hv'
    · subst v
      rcases List.mem_cons.mp hw with he | hw'
      · subst w
        exact False.elim (hne rfl)
      · exact no_bad_has_separation a s u x w hw' (hu w hw') h
    · rcases List.mem_cons.mp hw with he | hw'
      · subst w
        obtain ⟨z,hz,hsep⟩ := no_bad_has_separation a s u x v hv' (hu v hv') h
        exact ⟨z,hz,Ne.symm hsep⟩
      · exact hgood.2 v hv' w hw' hne

theorem initial_ok (a : Nat → Nat → Bool) : StateOK a [] [] := by
  constructor
  · constructor <;> simp
  · constructor
    · simp [Disjoint]
    · trivial

theorem select_step (a : Nat → Nat → Bool) (s u : List Nat) (x : Nat)
    (hu : ∀ y ∈ u, y < x) (h : StateOK a s u) (hb : Bad a s u x) :
    StateOK a (x :: s) u := by
  refine ⟨select_preserves_good a s u x h.1, ?_, ⟨hb, h.2.2⟩⟩
  intro y hy
  rcases List.mem_cons.mp hy with rfl | hy
  · intro hmem
    exact Nat.lt_irrefl y (hu y hmem)
  · exact h.2.1 y hy

theorem skip_step (a : Nat → Nat → Bool) (s u : List Nat) (x : Nat)
    (hs : ∀ z ∈ s, z < x) (hu : ∀ y ∈ u, y < x)
    (h : StateOK a s u) (hb : ¬ Bad a s u x) : StateOK a s (x :: u) := by
  refine ⟨skip_preserves_good a s u x hu h.1 hb, ?_,
    witnessed_enlarge_outside a s u x h.2.2⟩
  intro z hz hm
  rcases List.mem_cons.mp hm with he | hm
  · exact Nat.lt_irrefl x (he ▸ hs z hz)
  · exact h.2.1 z hz hm

-- Abstract scan over a strictly increasing sequence, selecting precisely
-- when a new vertex is undominated or duplicates an earlier outside trace.
inductive Scan (a : Nat → Nat → Bool) : List Nat → List Nat → Prop
  | nil : Scan a [] []
  | select {s u x} : Scan a s u → (∀ z ∈ s, z < x) →
      (∀ y ∈ u, y < x) → Bad a s u x → Scan a (x :: s) u
  | skip {s u x} : Scan a s u → (∀ z ∈ s, z < x) →
      (∀ y ∈ u, y < x) → ¬ Bad a s u x → Scan a s (x :: u)

theorem scan_ok (a : Nat → Nat → Bool) (s u : List Nat) (h : Scan a s u) : StateOK a s u := by
  induction h with
  | nil => exact initial_ok a
  | select _ _ hu hb ih => exact select_step a _ _ _ hu ih hb
  | skip _ hs hu hb ih => exact skip_step a _ _ _ hs hu ih hb

-- For the newest selected vertex, all incident internal edges to its selected
-- predecessors are determined by no witness (all zero), or one outside
-- witness and its position relative to the selected predecessors.
theorem witness_determines_edges (a : Nat → Nat → Bool) (s u : List Nat) (x : Nat)
    (hs : ∀ z ∈ s, z < x) (h : StateOK a (x :: s) u) :
    (∀ z ∈ s, a z x = false) ∨
      ∃ y ∈ u, y < x ∧ y ∉ x :: s ∧
        ∀ z ∈ s, a z x = (if z < y then a z y else false) := by
  rcases h.2.2.1 with h0 | ⟨y, hy, hlt, he⟩
  · left
    intro z hz
    simpa [arc, hs z hz] using h0 z hz
  · right
    refine ⟨y, hy, hlt, ?_, ?_⟩
    · intro hm
      exact h.2.1 y hm hy
    · intro z hz
      simpa [arc, hs z hz] using he z hz

#print axioms bad_enlarge_outside
#print axioms witnessed_enlarge_outside
#print axioms no_bad_has_domination
#print axioms no_bad_has_separation
#print axioms skip_preserves_good
#print axioms select_step
#print axioms skip_step
#print axioms scan_ok
#print axioms witness_determines_edges

end GreedyWitness98
