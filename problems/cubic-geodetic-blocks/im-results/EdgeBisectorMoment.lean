import Std

universe u v

variable {V : Type u} {E : Type v}
variable [Fintype V] [Fintype E] [DecidableEq E]
variable (H : V → E → Bool)

/-- Ordered pairs of distinct horizontal edges, counted at their common root. -/
abbrev RootEdgePairs :=
  Σ root : V, {pair : E × E // pair.1 ≠ pair.2 ∧ H root pair.1 = true ∧ H root pair.2 = true}

/-- The same incidences, counted by the ordered edge pair. -/
abbrev EdgePairRoots :=
  Σ pair : E × E, {root : V // pair.1 ≠ pair.2 ∧ H root pair.1 = true ∧ H root pair.2 = true}

/-- Coordinate permutation: the finite second-moment double count. -/
def rootEdgePairsEquiv : RootEdgePairs H ≃ EdgePairRoots H where
  toFun x := ⟨x.2.1, ⟨x.1, by simpa using x.2.2⟩⟩
  invFun x := ⟨x.2.1, ⟨x.1, by simpa using x.2.2⟩⟩
  left_inv := by
    intro x
    cases x with
    | mk root pair => cases pair; rfl
  right_inv := by
    intro x
    cases x with
    | mk pair root => cases root; rfl

/-- The two ways of counting triples (root, first edge, second edge) agree. -/
theorem root_edge_pair_card_eq :
    Fintype.card (RootEdgePairs H) = Fintype.card (EdgePairRoots H) :=
  Fintype.card_congr (rootEdgePairsEquiv H)

/-- First-moment incidence sets, counted by root or by edge. -/
abbrev RootEdges := Σ root : V, {edge : E // H root edge = true}
abbrev EdgeRoots := Σ edge : E, {root : V // H root edge = true}

def rootEdgesEquiv : RootEdges H ≃ EdgeRoots H where
  toFun x := ⟨x.2.1, ⟨x.1, by simpa using x.2.2⟩⟩
  invFun x := ⟨x.2.1, ⟨x.1, by simpa using x.2.2⟩⟩
  left_inv := by
    intro x
    cases x with
    | mk root edge => cases edge; rfl
  right_inv := by
    intro x
    cases x with
    | mk edge root => cases root; rfl

theorem root_edge_card_eq :
    Fintype.card (RootEdges H) = Fintype.card (EdgeRoots H) :=
  Fintype.card_congr (rootEdgesEquiv H)
