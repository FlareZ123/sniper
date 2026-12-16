import Std

/-! Independent semantic core for layered graph geodesics. Vertices are
actual (layer, slot) pairs, adjacency is complete between adjacent layers
and absent elsewhere. Walk lengths are numbers of edges. Shortest walks
are automatically paths; the manuscript counts the corresponding choices. -/
namespace GeodesicLayerSemantics91
set_option warningAsError true

abbrev Vertex (a : List Nat) := {v : Nat × Nat // v.1 < a.length ∧ v.2 < a[v.1]!}

def layer {a : List Nat} (v : Vertex a) : Nat := v.val.1

def Adj {a : List Nat} (u v : Vertex a) : Prop :=
  layer u + 1 = layer v ∨ layer v + 1 = layer u

inductive Walk {a : List Nat} : Vertex a → Vertex a → Nat → Prop where
  | nil (u) : Walk u u 0
  | cons {u v w n} : Adj u v → Walk v w n → Walk u w (n+1)

inductive Ascending {a : List Nat} : Vertex a → Vertex a → Nat → Prop where
  | nil (u) : Ascending u u 0
  | cons {u v w n} : layer u + 1 = layer v → Ascending v w n → Ascending u w (n+1)

def Shortest {a : List Nat} (u v : Vertex a) (n : Nat) : Prop :=
  Walk u v n ∧ ∀ m, m < n → ¬ Walk u v m

theorem adj_symm {a : List Nat} {u v : Vertex a} (h : Adj u v) : Adj v u := by
  exact h.symm

theorem adj_irrefl {a : List Nat} (u : Vertex a) : ¬ Adj u u := by
  simp [Adj]

theorem walk_bounds {a : List Nat} {u v : Vertex a} {n : Nat} (h : Walk u v n) :
    layer v ≤ layer u + n ∧ layer u ≤ layer v + n := by
  induction h with
  | nil => omega
  | cons e _ ih =>
    unfold Adj at e
    rcases e with e | e <;> omega

theorem ascending_walk {a : List Nat} {u v : Vertex a} {n : Nat} (h : Ascending u v n) : Walk u v n := by
  induction h with
  | nil => exact Walk.nil _
  | cons e _ ih => exact Walk.cons (Or.inl e) ih

theorem ascending_length {a : List Nat} {u v : Vertex a} {n : Nat} (h : Ascending u v n) : layer v = layer u + n := by
  induction h with
  | nil => omega
  | cons e _ ih => omega

theorem tight_walk_ascending {a : List Nat} {u v : Vertex a} {n : Nat}
    (h : Walk u v n) (tight : layer v = layer u + n) : Ascending u v n := by
  induction h with
  | nil => exact Ascending.nil _
  | @cons u z v n e tail ih =>
    have b := walk_bounds tail
    unfold Adj at e
    have up : layer u + 1 = layer z := by omega
    exact Ascending.cons up (ih (by omega))

theorem ascending_shortest {a : List Nat} {u v : Vertex a} {n : Nat}
    (h : Ascending u v n) : Shortest u v n := by
  refine ⟨ascending_walk h, ?_⟩
  intro m hm hw
  have b := walk_bounds hw
  have e := ascending_length h
  omega

def vertexAt (a : List Nat) (i : Nat) (hi : i < a.length)
    (hp : 0 < a[i]!) : Vertex a := ⟨(i, 0), hi, hp⟩

theorem vertex_layer_bound {a : List Nat} (v : Vertex a) : layer v < a.length := v.property.1

theorem ascending_exists {a : List Nat} (pos : ∀ i, i < a.length → 0 < a[i]!)
    (n : Nat) (u v : Vertex a) (h : layer v = layer u + (n+1)) : Ascending u v (n+1) := by
  induction n generalizing u with
  | zero => exact Ascending.cons (by omega) (Ascending.nil v)
  | succ n ih =>
    have hv := vertex_layer_bound v
    have hz : layer u + 1 < a.length := by omega
    let z := vertexAt a (layer u + 1) hz (pos _ hz)
    have ez : layer z = layer u + 1 := rfl
    exact Ascending.cons ez.symm (ih z (by omega))

theorem different_layer_shortest {a : List Nat} (pos : ∀ i, i < a.length → 0 < a[i]!)
    (u v : Vertex a) (huv : layer u < layer v) :
    Shortest u v (layer v - layer u) := by
  have eq : layer v = layer u + ((layer v - layer u - 1)+1) := by omega
  have ex := ascending_shortest (ascending_exists pos (layer v-layer u-1) u v eq)
  rw [show layer v - layer u - 1 + 1 = layer v - layer u by omega] at ex
  exact ex

theorem different_layer_classification {a : List Nat} (pos : ∀ i, i < a.length → 0 < a[i]!)
    (u v : Vertex a) (huv : layer u < layer v) (n : Nat) :
    Shortest u v n ↔ Ascending u v n := by
  constructor
  · intro hs
    have hd := different_layer_shortest pos u v huv
    have hn : n ≤ layer v-layer u := by
      by_cases h : n ≤ layer v-layer u
      · exact h
      · exact False.elim (hs.2 _ (by omega) hd.1)
    have b := walk_bounds hs.1
    exact tight_walk_ascending hs.1 (by omega)
  · exact ascending_shortest

theorem walk_zero_eq {a : List Nat} {u v : Vertex a} (h : Walk u v 0) : u = v := by
  cases h
  rfl

theorem walk_one_adj {a : List Nat} {u v : Vertex a} (h : Walk u v 1) : Adj u v := by
  cases h with
  | cons e tail =>
    have eq := walk_zero_eq tail
    simpa [eq] using e

theorem same_layer_shortest {a : List Nat} (pos : ∀ i, i < a.length → 0 < a[i]!)
    (atLeastTwo : 2 ≤ a.length) (u v : Vertex a) (same : layer u = layer v)
    (distinct : u ≠ v) : Shortest u v 2 := by
  have hu := vertex_layer_bound u
  have ex : ∃ z : Vertex a, Adj u z := by
    by_cases h : layer u + 1 < a.length
    · let z := vertexAt a (layer u+1) h (pos _ h)
      exact ⟨z, Or.inl rfl⟩
    · have h' : layer u - 1 < a.length := by omega
      let z := vertexAt a (layer u-1) h' (pos _ h')
      have ez : layer z = layer u-1 := rfl
      exact ⟨z, Or.inr (by omega)⟩
  obtain ⟨z, hz⟩ := ex
  have hzv : Adj z v := by
    have rev := adj_symm hz
    simpa [Adj, same] using rev
  refine ⟨Walk.cons hz (Walk.cons hzv (Walk.nil v)), ?_⟩
  intro m hm hw
  have casesM : m = 0 ∨ m = 1 := by omega
  rcases casesM with rfl | rfl
  · exact distinct (walk_zero_eq hw)
  · have e := walk_one_adj hw
    simp [Adj, same] at e

theorem same_layer_classification {a : List Nat} (pos : ∀ i, i < a.length → 0 < a[i]!)
    (atLeastTwo : 2 ≤ a.length) (u v : Vertex a) (same : layer u = layer v)
    (distinct : u ≠ v) (n : Nat) : Shortest u v n ↔
      n = 2 ∧ ∃ z : Vertex a, Adj u z ∧ Adj z v := by
  constructor
  · intro h
    have e := same_layer_shortest pos atLeastTwo u v same distinct
    have hn : n = 2 := by
      by_cases hn : n = 2
      · exact hn
      · have disj : n < 2 ∨ 2 < n := by omega
        rcases disj with hlt | hgt
        · exact False.elim (e.2 n hlt h.1)
        · exact False.elim (h.2 2 hgt e.1)
    refine ⟨hn, ?_⟩
    subst n
    have hw := h.1
    cases hw with
    | cons hz tail => exact ⟨_, hz, walk_one_adj tail⟩
  · rintro ⟨rfl, _⟩
    exact same_layer_shortest pos atLeastTwo u v same distinct

-- Unlike the existence-only relations above, these predicates retain the
-- complete ordered list of subsequent vertices, so the classification
-- applies to every individual walk rather than merely existence.
inductive Trace {a : List Nat} : Vertex a → Vertex a → List (Vertex a) → Prop where
  | nil (u) : Trace u u []
  | cons {u z v xs} : Adj u z → Trace z v xs → Trace u v (z::xs)

inductive AscTrace {a : List Nat} : Vertex a → Vertex a → List (Vertex a) → Prop where
  | nil (u) : AscTrace u u []
  | cons {u z v xs} : layer u + 1 = layer z → AscTrace z v xs → AscTrace u v (z::xs)

theorem trace_walk {a : List Nat} {u v : Vertex a} {xs : List (Vertex a)}
    (h : Trace u v xs) : Walk u v xs.length := by
  induction h with
  | nil => exact Walk.nil _
  | cons e _ ih => exact Walk.cons e ih

theorem tight_trace_ascending {a : List Nat} {u v : Vertex a} {xs : List (Vertex a)}
    (h : Trace u v xs) (tight : layer v = layer u + xs.length) : AscTrace u v xs := by
  induction h with
  | nil => exact AscTrace.nil _
  | @cons u z v xs e tail ih =>
    have b := walk_bounds (trace_walk tail)
    unfold Adj at e
    simp only [List.length_cons] at tight
    have up : layer u + 1 = layer z := by omega
    exact AscTrace.cons up (ih (by omega))

theorem ascending_trace_walk {a : List Nat} {u v : Vertex a} {xs : List (Vertex a)}
    (h : AscTrace u v xs) : Trace u v xs ∧ Ascending u v xs.length := by
  induction h with
  | nil => exact ⟨Trace.nil _, Ascending.nil _⟩
  | cons e _ ih => exact ⟨Trace.cons (Or.inl e) ih.1, Ascending.cons e ih.2⟩

theorem shortest_trace_iff {a : List Nat} (pos : ∀ i, i < a.length → 0 < a[i]!)
    (u v : Vertex a) (huv : layer u < layer v) (xs : List (Vertex a)) :
    (Trace u v xs ∧ Shortest u v xs.length) ↔ AscTrace u v xs := by
  constructor
  · rintro ⟨tr, hs⟩
    have e := (different_layer_classification pos u v huv _).mp hs
    exact tight_trace_ascending tr (ascending_length e)
  · intro h
    have e := ascending_trace_walk h
    exact ⟨e.1, ascending_shortest e.2⟩

theorem same_layer_trace_iff {a : List Nat} (pos : ∀ i, i < a.length → 0 < a[i]!)
    (atLeastTwo : 2 ≤ a.length) (u v : Vertex a) (same : layer u = layer v)
    (distinct : u ≠ v) (xs : List (Vertex a)) :
    (Trace u v xs ∧ Shortest u v xs.length) ↔
    ∃ z : Vertex a, xs = [z,v] ∧ Adj u z ∧ Adj z v := by
  constructor
  · rintro ⟨tr, hs⟩
    have hlen := ((same_layer_classification pos atLeastTwo u v same distinct _).mp hs).1
    cases tr with
    | nil => simp at hlen
    | cons e tail =>
      cases tail with
      | nil => simp at hlen
      | cons f tail =>
        cases tail with
        | nil => exact ⟨_, rfl, e, f⟩
        | cons g tail => simp at hlen
  · rintro ⟨z, rfl, hz, hv⟩
    exact ⟨Trace.cons hz (Trace.cons hv (Trace.nil v)), same_layer_shortest pos atLeastTwo u v same distinct⟩

#print axioms shortest_trace_iff
#print axioms same_layer_trace_iff
#print axioms adj_irrefl
#print axioms walk_bounds
#print axioms tight_walk_ascending
#print axioms different_layer_classification
#print axioms same_layer_classification
end GeodesicLayerSemantics91
