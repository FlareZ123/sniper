/-!
Formal signature certificate for the cone over the once-subdivided edges of a
connected simple graph H. H vertices are branch vertices; each edge is a sink
adjacent to its two endpoints; root is adjacent to every branch. The distance
table is exact. Hypotheses encode endpoint existence, a distinct second
endpoint, and distinct endpoint sets for distinct simple edges.
-/
inductive Vertex (V E : Type) where
  | root
  | branch : V → Vertex V E
  | sink : E → Vertex V E
  deriving DecidableEq

namespace ConeTreeDRS
variable {V E : Type} [DecidableEq V] [DecidableEq E]

def dist (inc : E → V → Bool) (share : E → E → Bool) : Vertex V E → Vertex V E → Nat
  | .root, .root => 0
  | .root, .branch _ => 1
  | .branch _, .root => 1
  | .root, .sink _ => 2
  | .sink _, .root => 2
  | .branch u, .branch v => if u = v then 0 else 2
  | .branch v, .sink e => if inc e v then 1 else 3
  | .sink e, .branch v => if inc e v then 1 else 3
  | .sink e, .sink f => if e = f then 0 else if share e f then 2 else 4

def gap (inc : E → V → Bool) (share : E → E → Bool)
    (x y z : Vertex V E) : Int := (dist inc share x z : Int) - dist inc share y z

def inMarks (z : Vertex V E) : Prop := z = .root ∨ ∃ v, z = .branch v

def DoublyResolves (inc : E → V → Bool) (share : E → E → Bool)
    (x y : Vertex V E) : Prop :=
  ∃ z w, inMarks z ∧ inMarks w ∧ gap inc share x y z ≠ gap inc share x y w

theorem cone_subdivision_drs
    (inc : E → V → Bool) (share : E → E → Bool)
    (hEndpoint : ∀ e, ∃ v, inc e v = true)
    (hSecond : ∀ e v, inc e v = true → ∃ w, w ≠ v ∧ inc e w = true)
    (hDistinctEdges : ∀ e f, e ≠ f → ∃ v, inc e v = true ∧ inc f v = false) :
    ∀ x y : Vertex V E, x ≠ y → DoublyResolves inc share x y := by
  intro x y hxy
  cases x with
  | root =>
    cases y with
    | root => exact False.elim (hxy rfl)
    | branch v =>
      refine ⟨.root, .branch v, Or.inl rfl, Or.inr ⟨v, rfl⟩, ?_⟩
      simp [gap, dist]
    | sink e =>
      obtain ⟨v, hv⟩ := hEndpoint e
      refine ⟨.root, .branch v, Or.inl rfl, Or.inr ⟨v, rfl⟩, ?_⟩
      simp [gap, dist, hv]
  | branch u =>
    cases y with
    | root =>
      refine ⟨.root, .branch u, Or.inl rfl, Or.inr ⟨u, rfl⟩, ?_⟩
      simp [gap, dist]
    | branch v =>
      have huv : u ≠ v := by intro h; apply hxy; cases h; rfl
      refine ⟨.root, .branch u, Or.inl rfl, Or.inr ⟨u, rfl⟩, ?_⟩
      simp [gap, dist, Ne.symm huv]
    | sink e =>
      obtain ⟨u', hu'⟩ := hEndpoint e
      obtain ⟨w, hwne, hw⟩ := hSecond e u' hu'
      by_cases hu : u = u'
      · subst u
        refine ⟨.root, .branch w, Or.inl rfl, Or.inr ⟨w, rfl⟩, ?_⟩
        simp [gap, dist, hw, Ne.symm hwne]
      · refine ⟨.root, .branch u', Or.inl rfl, Or.inr ⟨u', rfl⟩, ?_⟩
        simp [gap, dist, hu', hu]
  | sink e =>
    cases y with
    | root =>
      obtain ⟨v, hv⟩ := hEndpoint e
      refine ⟨.root, .branch v, Or.inl rfl, Or.inr ⟨v, rfl⟩, ?_⟩
      simp [gap, dist, hv]
    | branch v =>
      obtain ⟨u', hu'⟩ := hEndpoint e
      obtain ⟨w, hwne, hw⟩ := hSecond e u' hu'
      by_cases hv : v = u'
      · subst v
        refine ⟨.root, .branch w, Or.inl rfl, Or.inr ⟨w, rfl⟩, ?_⟩
        simp [gap, dist, hw, Ne.symm hwne]
      · refine ⟨.root, .branch u', Or.inl rfl, Or.inr ⟨u', rfl⟩, ?_⟩
        simp [gap, dist, hu', hv]
    | sink f =>
      have hef : e ≠ f := by intro h; apply hxy; cases h; rfl
      obtain ⟨v, hv, hfv⟩ := hDistinctEdges e f hef
      refine ⟨.root, .branch v, Or.inl rfl, Or.inr ⟨v, rfl⟩, ?_⟩
      simp [gap, dist, hv, hfv]

end ConeTreeDRS

#print axioms ConeTreeDRS.cone_subdivision_drs
