universe u

/-- Finite path reachability in a relation. -/
inductive Reach {V : Type u} (R : V → V → Prop) : V → V → Prop
  | refl (v : V) : Reach R v v
  | tail {a b c : V} : Reach R a b → R b c → Reach R a c

/-- For threshold one, a selected optional vertex must have every neighbor
    selected. This local condition propagates along paths in G-F. -/
theorem selected_propagates_on_reach {V : Type u} {Adj : V → V → Prop}
    {S : V → Prop}
    (step : ∀ {x y}, S x → Adj x y → S y) :
    ∀ {x y}, Reach Adj x y → S x → S y := by
  intro x y hpath
  induction hpath with
  | refl =>
      intro hs
      exact hs
  | tail hab hbc ih =>
      intro hs
      exact step (ih hs) hbc

/-- The selected optional vertices are a union of connected components of
    the graph induced by vertices outside F. -/
theorem selected_optional_is_component_union {V : Type u}
    {Adj : V → V → Prop} {F S : V → Prop}
    (stable : ∀ {x y}, S x → ¬ F x → Adj x y → ¬ F y → S y)
    {x y : V} (hpath : Reach (fun a b => Adj a b ∧ ¬ F a ∧ ¬ F b) x y)
    (hx : S x) : S y := by
  exact selected_propagates_on_reach
    (Adj := fun a b => Adj a b ∧ ¬ F a ∧ ¬ F b)
    (S := S)
    (step := by
      intro a b hSa hEdge
      exact stable hSa hEdge.2.1 hEdge.1 hEdge.2.2)
    hpath hx

/-- An optional component that is unselected has no selected vertex. -/
theorem unselected_component_has_no_selected_vertex {V : Type u}
    {Adj : V → V → Prop} {F S : V → Prop}
    (stable : ∀ {x y}, S x → ¬ F x → Adj x y → ¬ F y → S y)
    {x y : V} (hpath : Reach (fun a b => Adj a b ∧ ¬ F a ∧ ¬ F b) x y)
    (hy : ¬ S y) : ¬ S x := by
  intro hx
  exact hy (selected_optional_is_component_union
    (Adj := Adj) (F := F) (S := S) stable hpath hx)

/-- If selected-neighbor and outside-neighbor counts partition degree, then
    selected stability at threshold one forces zero outside neighbors. -/
theorem threshold_one_boundary_zero (degree selected outsideCount : Nat)
    (split : selected + outsideCount = degree)
    (stable : degree + 1 - 1 ≤ selected) : outsideCount = 0 := by
  omega

/-- At threshold at most two, every selected vertex has at most one outside
    neighbor. This is the boundary-capacity fact used by the p=2 slot DP. -/
theorem threshold_two_boundary_at_most_one (degree selected outsideCount : Nat)
    (f : Nat) (split : selected + outsideCount = degree)
    (stable : degree + 1 - f ≤ selected) (hf : f ≤ 2) : outsideCount ≤ 1 := by
  omega

/-- A triangle is a minimal obstruction to extending the p=1 all-or-none
    component characterization to p=2. -/
inductive Tri where | a | b | c deriving DecidableEq
def TriAdj (x y : Tri) : Prop := x ≠ y
def TriS (x : Tri) : Prop := x = Tri.a ∨ x = Tri.b

theorem triangle_selected_vertices_have_one_outside_neighbor :
    ∀ x, TriS x → ∀ y z, TriAdj x y → ¬ TriS y → TriAdj x z → ¬ TriS z → y = z := by
  intro x hx y z hxy hy hxz hz
  cases x <;> cases y <;> cases z <;> simp [TriS, TriAdj] at *

theorem triangle_outside_vertex_has_two_selected_neighbors :
    ∀ y, TriAdj Tri.c y → TriS y := by
  intro y hy
  cases y <;> simp [TriS, TriAdj] at *

theorem triangle_selected_set_not_component_closed :
    TriS Tri.a ∧ TriAdj Tri.a Tri.c ∧ ¬ TriS Tri.c := by
  simp [TriS, TriAdj]
