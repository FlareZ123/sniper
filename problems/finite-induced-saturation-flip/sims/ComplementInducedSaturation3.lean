import Std

universe u v

/-- A loopless binary adjacency relation. Symmetry is not needed for the theorem. -/
def Graph (V : Type u) := { adj : V → V → Bool // ∀ x, adj x x = false }

def graphComplement [DecidableEq V] (G : Graph V) : Graph V :=
  ⟨fun x y => if x = y then false else !(G.val x y), by intro x; simp⟩

def graphToggle [DecidableEq V] (G : Graph V) (a b : V) (hab : a ≠ b) : Graph V :=
  ⟨fun x y =>
    if (x = a ∧ y = b) ∨ (x = b ∧ y = a) then !(G.val x y) else G.val x y,
    by
      intro x
      have hp : ¬ ((x = a ∧ x = b) ∨ (x = b ∧ x = a)) := by
        intro h
        rcases h with h | h
        · exact hab (h.1.symm.trans h.2)
        · exact hab (h.2.symm.trans h.1)
      simp [hp, G.property]⟩

def InducedEmbedding [DecidableEq V] [DecidableEq W]
    (G : Graph V) (H : Graph W) : Prop :=
  ∃ f : W → V, Function.Injective f ∧
    ∀ x y, x ≠ y → G.val (f x) (f y) = H.val x y

def IsInducedSaturated [DecidableEq V] [DecidableEq W]
    (G : Graph V) (H : Graph W) : Prop :=
  (¬ InducedEmbedding G H) ∧
    ∀ a b (hab : a ≠ b), InducedEmbedding (graphToggle G a b hab) H

theorem graphComplement_involutive [DecidableEq V] (G : Graph V) :
    graphComplement (graphComplement G) = G := by
  apply Subtype.ext
  funext x y
  by_cases h : x = y
  · subst y
    simp [graphComplement, G.property]
  · simp [graphComplement, h]

theorem graphComplement_toggle [DecidableEq V] (G : Graph V) (a b : V)
    (hab : a ≠ b) :
    graphComplement (graphToggle G a b hab) =
      graphToggle (graphComplement G) a b hab := by
  apply Subtype.ext
  funext x y
  by_cases hxy : x = y
  · subst y
    have hp : ¬ ((x = a ∧ x = b) ∨ (x = b ∧ x = a)) := by
      intro h
      rcases h with h | h
      · exact hab (h.1.symm.trans h.2)
      · exact hab (h.2.symm.trans h.1)
    simp [graphComplement, graphToggle, hp]
  · by_cases hp : (x = a ∧ y = b) ∨ (x = b ∧ y = a)
    · simp [graphComplement, graphToggle, hxy, hp]
    · simp [graphComplement, graphToggle, hxy, hp]

theorem inducedEmbedding_complement_iff [DecidableEq V] [DecidableEq W]
    (G : Graph V) (H : Graph W) :
    InducedEmbedding G H ↔
      InducedEmbedding (graphComplement G) (graphComplement H) := by
  constructor
  · rintro ⟨f, hf, hadj⟩
    refine ⟨f, hf, ?_⟩
    intro x y hxy
    have hfy : f x ≠ f y := fun h => hxy (hf h)
    simp [graphComplement, hfy, hxy, hadj x y hxy]
  · rintro ⟨f, hf, hadj⟩
    refine ⟨f, hf, ?_⟩
    intro x y hxy
    have hfy : f x ≠ f y := fun h => hxy (hf h)
    have h := hadj x y hxy
    simp [graphComplement, hfy, hxy] at h
    have hn := congrArg Bool.not h
    simpa using hn

theorem complement_preserves_inducedSaturation_forward [DecidableEq V] [DecidableEq W]
    (G : Graph V) (H : Graph W) :
    IsInducedSaturated G H →
      IsInducedSaturated (graphComplement G) (graphComplement H) := by
  rintro ⟨hfree, htoggle⟩
  constructor
  · intro hcopy
    exact hfree ((inducedEmbedding_complement_iff G H).mpr hcopy)
  · intro a b hab
    have hcopy := htoggle a b hab
    have hc := (inducedEmbedding_complement_iff (graphToggle G a b hab) H).mp hcopy
    simpa [graphComplement_toggle G a b hab] using hc

theorem complement_preserves_inducedSaturation [DecidableEq V] [DecidableEq W]
    (G : Graph V) (H : Graph W) :
    IsInducedSaturated G H ↔
      IsInducedSaturated (graphComplement G) (graphComplement H) := by
  constructor
  · exact complement_preserves_inducedSaturation_forward G H
  · intro h
    have hc := complement_preserves_inducedSaturation_forward
      (graphComplement G) (graphComplement H) h
    simpa [graphComplement_involutive] using hc
