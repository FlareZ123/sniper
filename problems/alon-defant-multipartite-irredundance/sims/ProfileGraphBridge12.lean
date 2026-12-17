import Lean

/-! Literal graph-to-support bridge for the Alon--Defant vertex-profile theorem.
    No weighted optimization assumption is included in these declarations. -/
namespace ProfileGraphBridge12

abbrev Cell (I : Type) := I → Nat
variable {I : Type}

def valid (parts : I → Nat) (x : Cell I) : Prop := ∀ i, x i < parts i

def adjacent (x y : Cell I) : Prop := ∀ i, x i ≠ y i

def boundary (F : Cell I → Prop) (y : Cell I) : Prop :=
  ∃ x, F x ∧ adjacent x y

def downward (F : Cell I → Prop) : Prop :=
  ∀ x y, F x → (∀ i, y i ≤ x i) → F y

-- Canonical representative of the support and of its complement.
def rep (x : Cell I) (i : I) : Nat := if x i = 0 then 0 else 1

def crep (x : Cell I) (i : I) : Nat := if x i = 0 then 1 else 0

theorem rep_le (x : Cell I) : ∀ i, rep x i ≤ x i := by
  intro i
  unfold rep
  split <;> omega

theorem rep_eq_zero (x : Cell I) (i : I) : rep x i = 0 ↔ x i = 0 := by
  unfold rep
  split <;> simp_all

theorem crep_adjacent (x : Cell I) : adjacent (crep x) x := by
  intro i
  unfold crep
  split <;> omega

theorem crep_le_of_adjacent (x y : Cell I) (h : adjacent x y) :
    ∀ i, crep y i ≤ x i := by
  intro i
  have hne := h i
  unfold crep
  split <;> omega

-- The open neighborhood (not external boundary) depends only on the
-- complemented support of y, for every downward label family.
theorem boundary_iff_complement (F : Cell I → Prop) (hF : downward F)
    (y : Cell I) : boundary F y ↔ F (crep y) := by
  constructor
  · rintro ⟨x, hx, hxy⟩
    exact hF x (crep y) hx (crep_le_of_adjacent x y hxy)
  · intro h
    exact ⟨crep y, h, crep_adjacent y⟩

-- Membership in the support family is exactly membership of its minimum
-- representative, even when actual factors have more than two part labels.
theorem support_iff_rep (F : Cell I → Prop) (hF : downward F) (x : Cell I) :
    (∃ z, F z ∧ ∀ i, z i = 0 ↔ x i = 0) ↔ F (rep x) := by
  constructor
  · rintro ⟨z, hz, hs⟩
    apply hF z (rep x) hz
    intro i
    have hi := hs i
    unfold rep
    split <;> omega
  · intro h
    exact ⟨rep x, h, rep_eq_zero x⟩

def saturated (parts : I → Nat) (F : Cell I → Prop) (x : Cell I) : Prop :=
  valid parts x ∧ F (rep x)

theorem sat_contains (parts : I → Nat) (F : Cell I → Prop) (hF : downward F)
    (hv : ∀ x, F x → valid parts x) (x : Cell I) (hx : F x) :
    saturated parts F x :=
  ⟨hv x hx, hF x (rep x) hx (rep_le x)⟩

theorem sat_is_downward (parts : I → Nat) (F : Cell I → Prop)
    (hF : downward F) : downward (saturated parts F) := by
  intro x y hx hle
  refine ⟨?_, ?_⟩
  · intro i
    have a := hx.1 i
    have b := hle i
    omega
  · apply hF (rep x) (rep y) hx.2
    intro i
    have b := hle i
    unfold rep
    split <;> split <;> omega

theorem rep_crep (y : Cell I) : rep (crep y) = crep y := by
  funext i
  unfold rep crep
  split <;> simp_all

theorem crep_valid (parts : I → Nat) (hp : ∀ i, 2 ≤ parts i)
    (y : Cell I) : valid parts (crep y) := by
  intro i
  have h := hp i
  unfold crep
  split <;> omega

-- Filling every touched support atom preserves the literal neighborhood.
-- Validity is explicit; a single-part factor is handled separately in prose.
theorem saturation_preserves_boundary (parts : I → Nat) (hp : ∀ i, 2 ≤ parts i)
    (F : Cell I → Prop) (hF : downward F) (y : Cell I) :
    boundary (saturated parts F) y ↔ boundary F y := by
  rw [boundary_iff_complement _ (sat_is_downward parts F hF),
      boundary_iff_complement _ hF]
  unfold saturated
  rw [rep_crep]
  exact ⟨And.right, fun h => ⟨crep_valid parts hp y, h⟩⟩

-- Clone collapse: exact literal graph boundary, with arbitrary clone map
-- and a source set of actual vertices (not necessarily filled clone cells).
def collapsed {V : Type} (label : V → Cell I) (S : V → Prop)
    (x : Cell I) : Prop := ∃ v, S v ∧ label v = x

theorem collapse_boundary {V : Type} (label : V → Cell I) (E : V → V → Prop)
    (hE : ∀ u v, E u v ↔ adjacent (label u) (label v))
    (S : V → Prop) (v : V) :
    (∃ u, S u ∧ E u v) ↔ boundary (collapsed label S) (label v) := by
  constructor
  · rintro ⟨u, hu, he⟩
    exact ⟨label u, ⟨u, hu, rfl⟩, (hE u v).1 he⟩
  · rintro ⟨x, ⟨u, hu, he⟩, ha⟩
    exact ⟨u, hu, (hE u v).2 (he.symm ▸ ha)⟩

-- The one-coordinate boundary fiber is a union of complements. If the
-- contributing fibers contain two distinct labels, every label is reached.
theorem fiber_two_labels_full (U : Nat → Prop) (a b : Nat)
    (ha : U a) (hb : U b) (hne : a ≠ b) (y : Nat) :
    ∃ x, U x ∧ x ≠ y := by
  by_cases h : a = y
  · exact ⟨b, hb, by omega⟩
  · exact ⟨a, ha, h⟩

theorem fiber_singleton (U : Nat → Prop) (a : Nat)
    (h : ∀ x, U x ↔ x = a) (y : Nat) :
    (∃ x, U x ∧ x ≠ y) ↔ a ≠ y := by
  constructor
  · rintro ⟨x, hx, hxy⟩
    have he := (h x).1 hx
    simpa [he] using hxy
  · intro hy
    exact ⟨a, (h a).2 rfl, hy⟩

#print axioms boundary_iff_complement
#print axioms support_iff_rep
#print axioms sat_contains
#print axioms sat_is_downward
#print axioms saturation_preserves_boundary
#print axioms collapse_boundary
#print axioms fiber_two_labels_full
#print axioms fiber_singleton
end ProfileGraphBridge12
