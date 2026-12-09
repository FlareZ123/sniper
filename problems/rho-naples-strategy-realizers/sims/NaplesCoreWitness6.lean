import Std

namespace NaplesCoreWitness6

variable {V : Type}

-- E contains eligible nonroots only; the target r is allowed separately.
inductive Reaches (f : V → V) (E : V → Prop) (r : V) : V → Prop
  | root : Reaches f E r r
  | step {x : V} : E x → Reaches f E r (f x) → Reaches f E r x

-- A surviving mapping trajectory stays in E until it reaches r or cycles.
-- The closed-set formulation is equivalent to that description on a finite set.
def Survives (f : V → V) (E : V → Prop) (r : V) (x : V) : Prop :=
  ∃ S : V → Prop, S x ∧
    (∀ y, S y → y = r ∨ E y) ∧
    (∀ y, S y → y ≠ r → S (f y))

theorem reaches_allowed {f : V → V} {E : V → Prop} {r x : V}
    (h : Reaches f E r x) : x = r ∨ E x := by
  cases h with
  | root => exact Or.inl rfl
  | step hE _ => exact Or.inr hE

theorem reaches_closed {f : V → V} {E : V → Prop} {r x : V}
    (h : Reaches f E r x) (hne : x ≠ r) : Reaches f E r (f x) := by
  cases h with
  | root => exact False.elim (hne rfl)
  | step _ h' => exact h'

theorem reaches_survives {f : V → V} {E : V → Prop} {r x : V}
    (h : Reaches f E r x) : Survives f E r x := by
  exact ⟨Reaches f E r, h, fun _ hy => reaches_allowed hy,
    fun _ hy hn => reaches_closed hy hn⟩

-- Revealing all nonroot coordinates in an ordinary core certifies its membership.
theorem reaches_witness {f g : V → V} {E : V → Prop} {r x : V}
    (h : Reaches f E r x)
    (hagree : ∀ y, Reaches f E r y → E y → f y = g y) :
    Reaches g E r x := by
  induction h with
  | root => exact Reaches.root
  | @step y hy ht ih =>
    have heq := hagree y (Reaches.step hy ht) hy
    exact Reaches.step hy (heq ▸ ih)

-- Revealing all nonroot coordinates in a surviving core certifies its membership.
theorem survives_witness {f g : V → V} {E : V → Prop} {r x : V}
    (h : Survives f E r x)
    (hagree : ∀ y, Survives f E r y → y ≠ r → f y = g y) :
    Survives g E r x := by
  obtain ⟨S, hx, hallow, hclosed⟩ := h
  refine ⟨S, hx, hallow, ?_⟩
  intro y hy hn
  have hf := hclosed y hy hn
  have heq := hagree y ⟨S, hy, hallow, hclosed⟩ hn
  exact heq ▸ hf

-- Distinct ordinary roots cannot share any certified core coordinate.
theorem reaches_disjoint {f : V → V} {E H R : V → Prop} {r s x : V}
    (hr : R r) (hs : R s) (hne : r ≠ s)
    (hE : ∀ y, E y → ¬ R y) (hH : ∀ y, H y → ¬ R y)
    (h1 : Reaches f E r x) (h2 : Reaches f H s x) : False := by
  induction h1 with
  | root =>
    rcases reaches_allowed h2 with h | h
    · exact hne h
    · exact hH r h hr
  | @step y hy ht ih =>
    have hys : y ≠ s := fun h => hE y hy (h.symm ▸ hs)
    exact ih (reaches_closed h2 hys)

-- An ordinary core also cannot overlap the one special surviving core.
theorem reaches_survives_disjoint {f : V → V} {E H R : V → Prop} {r s x : V}
    (hr : R r) (hs : R s) (hne : r ≠ s)
    (hE : ∀ y, E y → ¬ R y) (hH : ∀ y, H y → ¬ R y)
    (h1 : Reaches f E r x) (h2 : Survives f H s x) : False := by
  obtain ⟨S, hx, hallow, hclosed⟩ := h2
  induction h1 with
  | root =>
    rcases hallow r hx with h | h
    · exact hne h
    · exact hH r h hr
  | @step y hy ht ih =>
    have hys : y ≠ s := fun h => hE y hy (h.symm ▸ hs)
    exact ih (hclosed y hx hys)

-- Abstract family of nested or singleton allowed sets per root.  The special
-- root uses the survivor interpretation; every other root uses reachability.
def Core [DecidableEq V] (f : V → V) (E : V → Prop) (r special : V) (x : V) : Prop :=
  if r = special then Survives f E r x else Reaches f E r x

theorem core_disjoint [DecidableEq V]
    {f : V → V} {E H R : V → Prop} {r s special x : V}
    (hr : R r) (hs : R s) (hne : r ≠ s)
    (hE : ∀ y, E y → ¬ R y) (hH : ∀ y, H y → ¬ R y)
    (h1 : Core f E r special x) (h2 : Core f H s special x) : False := by
  by_cases er : r = special
  · subst special
    have es : s ≠ r := Ne.symm hne
    simp [Core, es] at h1 h2
    exact reaches_survives_disjoint hs hr (Ne.symm hne) hH hE h2 h1
  · by_cases es : s = special
    · subst special
      simp [Core, hne] at h1 h2
      exact reaches_survives_disjoint hr hs hne hE hH h1 h2
    · simp [Core, er, es] at h1 h2
      exact reaches_disjoint hr hs hne hE hH h1 h2

-- The witness property in exactly the form needed for disjoint occurrence.
theorem core_witness [DecidableEq V]
    {f g : V → V} {E : V → Prop} {r special x : V}
    (h : Core f E r special x)
    (hagree : ∀ y, Core f E r special y → E y → f y = g y)
    (hallow : ∀ y, Survives f E r y → y ≠ r → E y) :
    Core g E r special x := by
  by_cases er : r = special
  · subst special
    simp [Core] at h hagree ⊢
    exact survives_witness h (fun y hy hn => hagree y hy (hallow y hy hn))
  · simp [Core, er] at h hagree ⊢
    exact reaches_witness h hagree

-- Derive the survivor eligibility hypothesis used above from the definition.
theorem survives_allowed_nonroot {f : V → V} {E : V → Prop} {r x : V}
    (h : Survives f E r x) (hne : x ≠ r) : E x := by
  obtain ⟨S, hx, hallow, _⟩ := h
  exact (hallow x hx).resolve_left hne

#print axioms reaches_allowed
#print axioms reaches_closed
#print axioms reaches_survives
#print axioms reaches_witness
#print axioms survives_witness
#print axioms reaches_disjoint
#print axioms reaches_survives_disjoint
#print axioms core_disjoint
#print axioms core_witness
#print axioms survives_allowed_nonroot

end NaplesCoreWitness6
