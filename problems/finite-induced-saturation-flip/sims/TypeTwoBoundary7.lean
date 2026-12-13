import Std
namespace TypeTwoBoundary7

variable {V : Type} [DecidableEq V]

-- anc is the reflexive ancestor order; par w y means w is the parent of y.
def ValidRow (anc par : V → V → Prop) (N : V → Bool) : Prop :=
  (∀ a b, anc a b → N a = true → N b = true) ∧
  (∀ w y, par w y → N w = false → N y = true →
    ∀ z, N z = false → anc w z ∨ anc z w)

def Remove (N : V → Bool) (u : V) : V → Bool :=
  fun z => N z && decide (z ≠ u)

-- At a deepest non-leaf v, delete an adjacent A-row's incidence to a
-- child u when the row misses v.  Every constraint is checked for all
-- vertices; no bound on forest height, width, or number of rows.
theorem delete_leaf_valid {anc par : V → V → Prop} {N : V → Bool} {v u : V}
    (trans : ∀ a b c, anc a b → anc b c → anc a c)
    (childAnc : ∀ a b, par a b → anc a b)
    (pvu : par v u)
    (leaf : ∀ z, ¬ par u z)
    (path : ∀ z, anc z u → z = u ∨ anc z v)
    (deepest : ∀ w y, par w y → anc v w → w = v)
    (hv : N v = false)
    (h : ValidRow anc par N) : ValidRow anc par (Remove N u) := by
  have t := h.1
  have b := h.2
  constructor
  · intro a z haz ha
    have ha' : N a = true ∧ a ≠ u := by simpa [Remove] using ha
    have hnz : N z = true := t a z haz ha'.1
    by_cases hz : z = u
    · subst z
      have hav := (path a haz).resolve_left ha'.2
      have hv' := t a v hav ha'.1
      rw [hv] at hv'
      contradiction
    · simp [Remove,hnz,hz]
  · intro w y hwy hw hy z hz
    have hwu : w ≠ u := by
      intro eq; subst w; exact leaf y hwy
    have hw' : N w = false := by simpa [Remove,hwu] using hw
    have hy' : N y = true ∧ y ≠ u := by simpa [Remove] using hy
    by_cases hzu : z = u
    · subst z
      rcases b w y hwy hw' hy'.1 v hv with hwv | hvw
      · exact Or.inl (trans w v u hwv (childAnc v u pvu))
      · have eq := deepest w y hwy hvw
        subst w
        exact Or.inl (childAnc v u pvu)
    · have hz' : N z = false := by simpa [Remove,hzu] using hz
      exact b w y hwy hw' hy'.1 z hz'

-- On a forest of isolated vertices, any row has no constraints except reflexive monotonicity.
omit [DecidableEq V] in
theorem discrete_valid {anc par : V → V → Prop}
    (ha : ∀ a b, anc a b → a = b) (hp : ∀ a b, ¬ par a b) (N : V → Bool) :
    ValidRow anc par N := by
  constructor
  · intro a b hab h; simpa [ha a b hab] using h
  · intro w y h; exact False.elim (hp w y h)

-- The twin-pair argument supplying the row for a deepest non-leaf.
-- In a prime ordinary type-two graph, siblings that are leaves are twins
-- outside the A-side, as are a parent and its sole child when that child
-- is a leaf.  The two distinguishing hypotheses encode these facts.
omit [DecidableEq V] in
theorem choose_boundary {R : Type} {anc par : V → V → Prop}
    {N : R → V → Bool} {v u : V}
    (childAnc : ∀ a b, par a b → anc a b)
    (pvu : par v u)
    (valid : ∀ r, ValidRow anc par (N r))
    (siblings : ∀ w, par v w → w ≠ u → ∃ r, N r u ≠ N r w)
    (sole : (∀ w, par v w → w = u) → ∃ r, N r v ≠ N r u) :
    ∃ r w, par v w ∧ N r v = false ∧ N r w = true := by
  classical
  by_cases h : ∃ w, par v w ∧ w ≠ u
  · obtain ⟨w, hvw, hwu⟩ := h
    obtain ⟨r, hr⟩ := siblings w hvw hwu
    cases hv : N r v
    · cases hu : N r u <;> cases hw : N r w
      · exact False.elim (hr (hu.trans hw.symm))
      · exact ⟨r,w,hvw,hv,hw⟩
      · exact ⟨r,u,pvu,hv,hu⟩
      · exact False.elim (hr (hu.trans hw.symm))
    · have hru := (valid r).1 v u (childAnc v u pvu) hv
      have hrw := (valid r).1 v w (childAnc v w hvw) hv
      exact False.elim (hr (hru.trans hrw.symm))
  · have hs : ∀ w, par v w → w = u := by
      intro w hw
      by_cases hn : w = u
      · exact hn
      ·
        exact False.elim (h ⟨w,hw,hn⟩)
    obtain ⟨r,hr⟩ := sole hs
    cases hv : N r v <;> cases hu : N r u
    · exact False.elim (hr (hv.trans hu.symm))
    · exact ⟨r,u,pvu,hv,hu⟩
    · have he := (valid r).1 v u (childAnc v u pvu) hv
      rw [hu] at he; contradiction
    · exact False.elim (hr (hv.trans hu.symm))

#print axioms choose_boundary
#print axioms delete_leaf_valid
#print axioms discrete_valid
end TypeTwoBoundary7
