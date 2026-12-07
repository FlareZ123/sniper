import Std

/- Local relational lemmas for unique-nonadjacent-codegree clique attrition.
   No assumption of hereditary exact BFS rank is made or formalized here. -/
namespace UCliqueAttrition58

variable {V : Type} (E : V → V → Prop)

def UC : Prop := ∀ ⦃x y u v : V⦄, x ≠ y → ¬ E x y → E x u → E y u →
  E x v → E y v → u = v

def EdgeClique (x y z : V) : Prop := z = x ∨ z = y ∨ (E x z ∧ E y z)

/-- The common neighbors of an edge, together with its endpoints, form a clique. -/
theorem edge_clique (sym : ∀ ⦃u v⦄, E u v → E v u)
    (irr : ∀ u, ¬ E u u) (huc : UC E) {x y : V} (hxy : E x y)
    {u v : V} (hu : EdgeClique E x y u) (hv : EdgeClique E x y v)
    (hne : u ≠ v) : E u v := by
  have hxyne : x ≠ y := by
    intro h; subst y; exact irr x hxy
  rcases hu with hu | hu | ⟨hxu, hyu⟩
  · subst u
    rcases hv with hv | hv | hv
    · exact False.elim (hne hv.symm)
    · subst v; exact hxy
    · exact hv.1
  · subst u
    rcases hv with hv | hv | hv
    · subst v; exact sym hxy
    · exact False.elim (hne hv.symm)
    · exact hv.2
  · rcases hv with hv | hv | ⟨hxv, hyv⟩
    · subst v; exact sym hxu
    · subst v; exact sym hyu
    · classical
      by_cases hn : E u v
      · exact hn
      · exact False.elim (hxyne (huc hne hn (sym hxu) (sym hxv) (sym hyu) (sym hyv)))

/-- An outside vertex has at most one neighbor in an edge's maximal clique. -/
theorem outside_at_most_one (sym : ∀ ⦃u v⦄, E u v → E v u)
    (irr : ∀ u, ¬ E u u) (huc : UC E) {x y z u v : V} (hxy : E x y)
    (hout : ¬ EdgeClique E x y z) (hu : EdgeClique E x y u)
    (hv : EdgeClique E x y v) (hzu : E z u) (hzv : E z v) : u = v := by
  classical
  by_cases hne : u = v
  · exact hne
  · exfalso
    have allK : ∀ t, EdgeClique E x y t → E z t := by
      intro t ht
      by_cases htu : t = u
      · rwa [htu]
      by_cases htv : t = v
      · rwa [htv]
      have hzt : z ≠ t := fun h => hout (h ▸ ht)
      by_cases hn : E z t
      · exact hn
      · have htu' := edge_clique E sym irr huc hxy ht hu htu
        have htv' := edge_clique E sym irr huc hxy ht hv htv
        exact False.elim (hne (huc hzt hn hzu htu' hzv htv'))
    exact hout (Or.inr (Or.inr ⟨sym (allK x (Or.inl rfl)), sym (allK y (Or.inr (Or.inl rfl)))⟩))

/-- Neighbors of a neighbor outside its edge-clique do not touch the root. -/
theorem outside_neighbor_not_adjacent
    {x y z : V} (hyz : E y z) (hout : ¬ EdgeClique E x y z) : ¬ E x z := by
  intro hxz; exact hout (Or.inr (Or.inr ⟨hxz, hyz⟩))

/-- The external-neighbor sets of distinct neighbors of one root are disjoint. -/
theorem two_step_disjoint (sym : ∀ ⦃u v⦄, E u v → E v u) (huc : UC E)
    {x y y' z : V} (hxy : E x y) (hxy' : E x y') (hyz : E y z)
    (hy'z : E y' z) (hout : ¬ EdgeClique E x y z) : y = y' := by
  have hne : x ≠ z := fun h => hout (Or.inl h.symm)
  exact huc hne (outside_neighbor_not_adjacent E hyz hout)
    hxy (sym hyz) hxy' (sym hy'z)

/-- A clique touching the closed neighborhood of the root lies within distance two.
    We state the metric implication with an abstract integer distance. -/
theorem touched_clique_in_ball (d : V → Nat) (lip : ∀ ⦃u v⦄, E u v → d v ≤ d u + 1)
    {z y : V} (hd : d z ≤ 1) (h : z = y ∨ E z y) : d y ≤ 2 := by
  rcases h with rfl | h
  · omega
  · have := lip h; omega

/-- A clique containing a predecessor two levels before a child sphere vanishes. -/
theorem predecessor_clique_vanishes (d : V → Nat) (lip : ∀ ⦃u v⦄, E u v → d v ≤ d u + 1)
    {z y : V} {h : Nat} (hz : d z + 2 = h) (hadj : z = y ∨ E z y) : d y < h := by
  rcases hadj with rfl | hzy
  · omega
  · have := lip hzy; omega

/-- An entry clique has no internal predecessor. -/
theorem entry_predecessor_external (K : V → Prop) (d : V → Nat) (h : Nat)
    (hmin : ∀ x, K x → h ≤ d x) {p : V} (hp : d p + 1 = h) : ¬ K p := by
  intro hK; have := hmin p hK; omega

/-- A clique's distance levels differ by at most one. -/
theorem clique_level (d : V → Nat) (lip : ∀ ⦃u v⦄, E u v → d v ≤ d u + 1)
    {p y : V} {h : Nat} (hmin : d p ≤ d y) (hy : d y = h) (hadj : p = y ∨ E p y) :
    d p = h ∨ d p + 1 = h := by
  rcases hadj with rfl | hpy
  · exact Or.inl hy
  · have := lip hpy; omega

end UCliqueAttrition58
