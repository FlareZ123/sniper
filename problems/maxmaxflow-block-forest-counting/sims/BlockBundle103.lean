import Std

namespace BlockBundle103

-- A cover of the removed edges by cut rows, with a different removed
-- witness in each row, gives a partition into nonempty cut bundles.
theorem bundle_owners {E I : Type} (D : E → Prop) (C : I → E → Prop)
    (w : I → E) (hinj : ∀ i j, w i = w j → i = j)
    (hw : ∀ i, D (w i) ∧ C i (w i))
    (hcover : ∀ e, D e → ∃ i, C i e) :
    ∃ owner : (e : E) → D e → I,
      (∀ e h, C (owner e h) e) ∧
      (∀ i, owner (w i) (hw i).1 = i) := by
  classical
  let owner : (e : E) → D e → I := fun e he =>
    if h : ∃ i, w i = e then Classical.choose h else Classical.choose (hcover e he)
  refine ⟨owner, ?_, ?_⟩
  · intro e he
    by_cases h : ∃ i, w i = e
    · have hEq := Classical.choose_spec h
      have hc := (hw (Classical.choose h)).2
      rw [hEq] at hc
      simpa [owner, h] using hc
    · simpa [owner, h] using Classical.choose_spec (hcover e he)
  · intro i
    have h : ∃ j, w j = w i := ⟨i, rfl⟩
    have he := hinj (Classical.choose h) i (Classical.choose_spec h)
    simp [owner, h, he]

-- The encoding by residual edges and assigned bundles determines the input.
theorem encode_injective {S E I : Type} (edges : S → E → Prop)
    (he : ∀ s t, (∀ e, edges s e ↔ edges t e) → s = t)
    (res : S → E → Prop) (bundle : S → I → E → Prop)
    (h : ∀ s e, edges s e ↔ res s e ∨ ∃ i, bundle s i e)
    {s t : S} (hr : res s = res t) (hb : bundle s = bundle t) : s = t := by
  apply he
  intro e
  rw [h s e, h t e, hr, hb]

-- Eight parallel copies in each of three bundles. Using ln 2 > 2/3,
-- the effective nonempty-bundle weight is strictly above (13/12)^8 - 1.
-- Three ways to omit one of the bundles, plus the fully connected path.
def a : Nat := 13^8 - 12^8
def b : Nat := 12^8

theorem positive_den : 0 < b := by decide

theorem blockforest_counterexample : a^3 + 3*a^2*b > 3*b^3 := by decide

theorem effective_bundle_bound : 8*a > 7*b := by decide

#print axioms bundle_owners
#print axioms encode_injective
#print axioms positive_den
#print axioms blockforest_counterexample
#print axioms effective_bundle_bound

end BlockBundle103
