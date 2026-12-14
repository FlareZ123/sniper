import Std

/-!
# Degree-class path extraction and equal-degree pair deletion

A standalone formalization of the critical PDT implication used in Agent69's
low-density diagonal classification. `EdgeWalk` describes consecutive edges;
`List.Nodup` makes the path simple, and `covers` makes it Hamiltonian.

The theorem takes an explicit two-endpoint degree update and an explicit added
undirected edge. It does not define or assume graph saturation, nor assert the
whole classification. Actual graph degree counting is the separate elementary
fact that inserting a nonedge increments exactly its two endpoint degrees.
-/

namespace CLZDegreeClassPathAgent9

universe u

/-- Consecutive vertices are adjacent. Empty and one-vertex paths are allowed. -/
def EdgeWalk {V : Type u} (adj : V → V → Prop) : List V → Prop
  | [] => True
  | [_] => True
  | x :: y :: xs => adj x y ∧ EdgeWalk adj (y :: xs)

/-- A monotone path retains consecutive edges when restricted to one degree. -/
theorem filter_degree_walk {V : Type u} (adj : V → V → Prop)
    (degree : V → Nat) (level : Nat) (path : List V)
    (walk : EdgeWalk adj path)
    (mono : path.Pairwise (fun x y => degree x ≤ degree y)) :
    EdgeWalk adj (path.filter (fun x => decide (degree x = level))) := by
  induction path with
  | nil => simp [EdgeWalk]
  | cons x xs ih =>
    have hmono := List.pairwise_cons.mp mono
    by_cases hx : degree x = level
    · cases xs with
      | nil => simp [EdgeWalk, hx]
      | cons y ys =>
        have hwalk : adj x y ∧ EdgeWalk adj (y :: ys) := walk
        have hyall := List.pairwise_cons.mp hmono.2
        by_cases hy : degree y = level
        · simpa [List.filter_cons, hx, hy, EdgeWalk] using
            And.intro hwalk.1 (ih hwalk.2 hmono.2)
        · have emptyTail : (y :: ys).filter
              (fun v => decide (degree v = level)) = [] := by
            apply List.filter_eq_nil_iff.mpr
            intro z hz
            have hxy : degree x ≤ degree y := hmono.1 y (by simp)
            have hyz : degree y ≤ degree z := by
              simp only [List.mem_cons] at hz
              rcases hz with rfl | hz
              · exact Nat.le_refl _
              · exact hyall.1 z hz
            simp only [decide_eq_true_eq]
            omega
          simp [hx, emptyTail, EdgeWalk]
    · have hwalk : EdgeWalk adj xs := by
        cases xs with
        | nil => trivial
        | cons y ys => exact walk.2
      simpa [List.filter_cons, hx] using ih hwalk hmono.2

/-- Change an edge relation only on the vertices actually used by the path. -/
theorem edgeWalk_imp_on_path {V : Type u} {adj adj' : V → V → Prop}
    {path : List V} (walk : EdgeWalk adj path)
    (imp : ∀ x, x ∈ path → ∀ y, y ∈ path → adj x y → adj' x y) :
    EdgeWalk adj' path := by
  induction path with
  | nil => trivial
  | cons x xs ih =>
    cases xs with
    | nil => trivial
    | cons y ys =>
      exact ⟨imp x (by simp) y (by simp) walk.1,
        ih walk.2 (fun a ha b hb hab =>
          imp a (by simp [ha]) b (by simp [hb]) hab)⟩

/-- The degrees after inserting a nonedge with distinct endpoints `a`, `b`. -/
def promotedDegree {V : Type u} [DecidableEq V] (degree : V → Nat)
    (a b x : V) : Nat :=
  if x = a ∨ x = b then degree x + 1 else degree x

/-- The adjacency relation after inserting the undirected edge `a`--`b`. -/
def insertedEdge {V : Type u} (adj : V → V → Prop) (a b x y : V) : Prop :=
  adj x y ∨ (x = a ∧ y = b) ∨ (x = b ∧ y = a)

theorem promoted_eq_level_iff {V : Type u} [DecidableEq V]
    (degree : V → Nat) (a b x : V) (level : Nat)
    (ha : degree a = level) (hb : degree b = level) :
    promotedDegree degree a b x = level ↔
      degree x = level ∧ x ≠ a ∧ x ≠ b := by
  by_cases hxa : x = a
  · subst x
    simp [promotedDegree, ha]
  · by_cases hxb : x = b
    · subst x
      simp [promotedDegree, hb]
    · simp [promotedDegree, hxa, hxb]

/--
Every equal-degree nonedge insertion with a monotone Hamiltonian witness
supplies a simple spanning path in the original degree class with both
endpoints deleted. This is the exact witness needed for PDT.

The statement is stronger than needed: no finiteness axiom or graph symmetry
is assumed, because the finite covering list and explicit undirected update
already supply everything used by this implication.
-/
theorem pair_deletion_traceable_of_witness {V : Type u} [DecidableEq V]
    (adj : V → V → Prop) (degree : V → Nat)
    (a b : V) (level : Nat) (path : List V)
    (ha : degree a = level) (hb : degree b = level)
    (simple : path.Nodup) (covers : ∀ x, x ∈ path)
    (walk : EdgeWalk (insertedEdge adj a b) path)
    (mono : path.Pairwise (fun x y =>
      promotedDegree degree a b x ≤ promotedDegree degree a b y)) :
    ∃ residual : List V,
      residual.Nodup ∧ EdgeWalk adj residual ∧
      ∀ x, x ∈ residual ↔ degree x = level ∧ x ≠ a ∧ x ≠ b := by
  let residual := path.filter
    (fun x => decide (promotedDegree degree a b x = level))
  have membership : ∀ x, x ∈ residual ↔
      degree x = level ∧ x ≠ a ∧ x ≠ b := by
    intro x
    simp only [residual, List.mem_filter, decide_eq_true_eq]
    rw [promoted_eq_level_iff degree a b x level ha hb]
    exact and_iff_right (covers x)
  have filteredWalk : EdgeWalk (insertedEdge adj a b) residual :=
    filter_degree_walk (insertedEdge adj a b)
      (promotedDegree degree a b) level path walk mono
  refine ⟨residual, List.Nodup.sublist List.filter_sublist simple, ?_, membership⟩
  apply edgeWalk_imp_on_path filteredWalk
  intro x hx y _hxy hedge
  have hnot := (membership x).mp hx
  rcases hedge with hedge | ⟨hxa, _⟩ | ⟨hxb, _⟩
  · exact hedge
  · exact (hnot.2.1 hxa).elim
  · exact (hnot.2.2 hxb).elim

#print axioms filter_degree_walk
#print axioms edgeWalk_imp_on_path
#print axioms promoted_eq_level_iff
#print axioms pair_deletion_traceable_of_witness

end CLZDegreeClassPathAgent9
