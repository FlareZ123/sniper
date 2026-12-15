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


/-- If every one-vertex-deleted card has the same positive regular degree,
then a finite simple graph can only be empty or complete. The theorem is
stated with the card-degree identity as its hypothesis; it is the exact local
combinatorial step used in the regular-target host obstruction. -/
theorem localRegularCards_force_empty_or_complete
    [DecidableEq V]
    (adj : V → V → Bool)
    (symm : ∀ x y, adj x y = adj y x)
    (lambda : Nat)
    (degree : V → Nat)
    (hnontriv : ∀ x, ∃ y, y ≠ x)
    (hcards : ∀ x y, y ≠ x →
      degree x = lambda + (if adj x y then 1 else 0)) :
    (∀ x y, x ≠ y → adj x y = false) ∨
    (∀ x y, x ≠ y → adj x y = true) := by
  have hconst : ∀ x y z, y ≠ x → z ≠ x → adj x y = adj x z := by
    intro x y z hy hz
    have h := (hcards x y hy).symm.trans (hcards x z hz)
    have h' : (if adj x y then 1 else 0) = (if adj x z then 1 else 0) :=
      Nat.add_left_cancel h
    cases hyadj : adj x y <;> cases hzad : adj x z <;> simp_all
  have hrow : ∀ x,
      (∀ y, y ≠ x → adj x y = false) ∨
      (∀ y, y ≠ x → adj x y = true) := by
    intro x
    obtain ⟨y0, hy0⟩ := hnontriv x
    by_cases h0 : adj x y0 = true
    · right
      intro y hy
      have hc := hconst x y0 y hy0 hy
      simpa [h0] using hc
    · left
      intro y hy
      have hc := hconst x y0 y hy0 hy
      have hfalse : adj x y0 = false := by cases h : adj x y0 <;> simp_all
      simpa [hfalse] using hc
  by_cases hedge : ∃ x y, x ≠ y ∧ adj x y = true
  · rcases hedge with ⟨a, b, hab, habedge⟩
    have ha := hrow a
    cases ha with
    | inl ha0 =>
        have := ha0 b hab
        simp [habedge] at this
    | inr ha1 =>
        right
        intro x y hxy
        by_cases hxa : x = a
        · subst x
          exact ha1 y hxy
        · have hax : adj x a = true := by
            have h := ha1 x hxa
            simpa [symm x a] using h
          have hx := hrow x
          cases hx with
          | inl hx0 =>
              have := hx0 a hxa
              simp [hax] at this
          | inr hx1 => exact hx1 y hxy
  · left
    intro x y hxy
    by_contra hfalse
    have htrue : adj x y = true := by cases h : adj x y <;> simp_all
    exact hedge ⟨x, y, hxy, htrue⟩


/-- Handshake identity for a graph whose one-vertex-deleted cards all have
the same edge count. If the original graph is r-regular on k+1 vertices and
each deleted card has m edges, then 2m=(k-1)r. -/
theorem uniformCardEdgeCount_divisibility (k m r e : Nat)
    (hcard : e = m + r)
    (hhandshake : 2 * e = (k + 1) * r) :
    2 * m = (k - 1) * r := by omega
