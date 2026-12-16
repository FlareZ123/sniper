import Lean

/-! Agent 25: semantic finite combinatorics of the octahedral annulus.
The real rigid-motion generation and topological gluing are in the manuscript.
The unit-edge theorem is polymorphic in the point type and adjacency relation.
-/
namespace DomeHinge25

def UnitTri {P : Type} (adj : P → P → Prop) (a : Fin 3 → P) : Prop :=
  ∀ i j, i ≠ j → adj (a i) (a j)

def Hinge {P : Type} (a b : Fin 3 → P) : Prop :=
  ∃ k : Fin 3, ∀ i, i ≠ k → a i = b i

theorem cross_unit {P : Type} {adj : P → P → Prop} {a b : Fin 3 → P}
    (ha : UnitTri adj a) (hb : UnitTri adj b) (h : Hinge a b)
    (i j : Fin 3) (hne : i ≠ j) : adj (a i) (b j) := by
  obtain ⟨k,hk⟩ := h
  by_cases hj : j = k
  · have hi : i ≠ k := fun hi => hne (hi.trans hj.symm)
    rw [hk i hi]
    exact hb i j hne
  · rw [← hk j hj]
    exact ha i j hne

abbrev V := Bool × Fin 3

def pos {P : Type} (a b : Fin 3 → P) (v : V) : P := if v.1 then b v.2 else a v.2

theorem panel_edge {P : Type} {adj : P → P → Prop} {a b : Fin 3 → P}
    (ha : UnitTri adj a) (hb : UnitTri adj b) (h : Hinge a b)
    (v w : V) (hne : v.2 ≠ w.2) : adj (pos a b v) (pos a b w) := by
  rcases v with ⟨v,i⟩
  rcases w with ⟨w,j⟩
  cases v <;> cases w <;> simp only [pos, Bool.false_eq_true, if_false, if_true]
  · exact ha i j hne
  · exact cross_unit ha hb h i j hne
  · have h' : Hinge b a := by
      obtain ⟨k,hk⟩ := h
      exact ⟨k,fun i hi => (hk i hi).symm⟩
    exact cross_unit hb ha h' i j hne
  · exact hb i j hne

-- Six triangles: choose one vertex from each opposite pair of the octahedron,
-- excluding the two unmixed choices (the missing opposite faces).
def facets : List (List V) :=
  [[(true,0),(false,1),(false,2)],
   [(false,0),(true,1),(false,2)],
   [(false,0),(false,1),(true,2)],
   [(false,0),(true,1),(true,2)],
   [(true,0),(false,1),(true,2)],
   [(true,0),(true,1),(false,2)]]

def incid (v w : V) : Nat := (facets.filter (fun f => f.contains v && f.contains w)).length

theorem all_facets_have_three : ∀ f ∈ facets, f.length = 3 := by decide

theorem panel_incidence (v w : V) (h : v ≠ w) :
    incid v w = if v.2 = w.2 then 0 else if v.1 = w.1 then 1 else 2 := by
  obtain ⟨p,i⟩ := v
  obtain ⟨q,j⟩ := w
  cases p <;> cases q <;> revert h <;> revert j <;> revert i <;> decide

theorem facet_different_indices : ∀ f ∈ facets, ∀ v ∈ f, ∀ w ∈ f,
    v ≠ w → v.2 ≠ w.2 := by decide

theorem facet_unit {P : Type} {adj : P → P → Prop} {a b : Fin 3 → P}
    (ha : UnitTri adj a) (hb : UnitTri adj b) (h : Hinge a b)
    (f : List V) (hf : f ∈ facets) (v : V) (hv : v ∈ f)
    (w : V) (hw : w ∈ f) (hn : v ≠ w) : adj (pos a b v) (pos a b w) := by
  exact panel_edge ha hb h v w (facet_different_indices f hf v hv w hw hn)

-- A finite sequence of hinge moves, arbitrary length, gives all unit panels.
def Chain {P : Type} (adj : P → P → Prop) (T : Nat → Fin 3 → P) (n : Nat) : Prop :=
  (∀ k, k ≤ n → UnitTri adj (T k)) ∧ (∀ k, k < n → Hinge (T k) (T (k+1)))

theorem chain_unit {P : Type} {adj : P → P → Prop} {T : Nat → Fin 3 → P} {n : Nat}
    (h : Chain adj T n) (k : Nat) (hk : k < n) (f : List V) (hf : f ∈ facets)
    (v : V) (hv : v ∈ f) (w : V) (hw : w ∈ f) (hn : v ≠ w) :
    adj (pos (T k) (T (k+1)) v) (pos (T k) (T (k+1)) w) := by
  exact facet_unit (h.1 k (by omega)) (h.1 (k+1) (by omega)) (h.2 k hk) f hf v hv w hw hn

-- Counting two panels at an internal level and one at the ends.
def rowIncid (n i : Nat) : Nat := (if 0 < i then 1 else 0) + (if i < n then 1 else 0)

theorem glued_boundary (n i : Nat) (hn : 0 < n) (hi : i ≤ n) :
    rowIncid n i = if i=0 ∨ i=n then 1 else 2 := by
  unfold rowIncid
  split <;> split <;> split <;> omega

#print axioms cross_unit
#print axioms panel_edge
#print axioms all_facets_have_three
#print axioms panel_incidence
#print axioms facet_different_indices
#print axioms facet_unit
#print axioms chain_unit
#print axioms glued_boundary
end DomeHinge25
