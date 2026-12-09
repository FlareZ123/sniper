import Std

/-! Core exact equivalences for the capped graph partial upper bound.
    Edge is oriented by increasing vertex index; the cap axiom is precisely
    the one in Cardinal--Yuditsky ESA 2025 Section 6. -/
namespace CappedThresholdAgent14

def Capped (E : Nat → Nat → Prop) : Prop :=
  ∀ i r t j, i < r → r < t → t < j → E i t → E r j → E i j

theorem threshold_iff (E : Nat → Nat → Prop) (cap : Capped E)
    {i r c j : Nat} (hir : i < r) (hrc : r ≤ c) (hcj : c < j)
    (hrj : E r j) :
    E i j ↔ ∃ t, c < t ∧ t ≤ j ∧ E i t := by
  constructor
  · intro h
    exact ⟨j, hcj, Nat.le_refl j, h⟩
  · rintro ⟨t, hct, htj, hit⟩
    rcases Nat.eq_or_lt_of_le htj with h | h
    · simpa [h] using hit
    · exact cap i r t j hir (Nat.lt_of_le_of_lt hrc hct) h hit hrj

theorem threshold_value_iff (E : Nat → Nat → Prop) (cap : Capped E)
    {i r c j f : Nat} (hir : i < r) (hrc : r ≤ c) (hcj : c < j)
    (hrj : E r j) (hcf : c < f) (hif : E i f)
    (least : ∀ t, c < t → E i t → f ≤ t) :
    E i j ↔ f ≤ j := by
  rw [threshold_iff E cap hir hrc hcj hrj]
  constructor
  · rintro ⟨t, hct, htj, hit⟩
    exact Nat.le_trans (least t hct hit) htj
  · intro h
    exact ⟨f, hcf, h, hif⟩

theorem threshold_absent (E : Nat → Nat → Prop)
    {i c j : Nat} (hcj : c < j)
    (none : ∀ t, c < t → ¬ E i t) : ¬ E i j :=
  none j hcj

theorem nested_future (E : Nat → Nat → Prop) (cap : Capped E)
    {i r j l : Nat} (hir : i < r) (hrj : r < j) (hjl : j < l)
    (hij : E i j) (hrl : E r l) : E i l :=
  cap i r j l hir hrj hjl hij hrl

theorem no_interleaving_maxima (E : Nat → Nat → Prop) (cap : Capped E)
    {i r a b q : Nat} (hir : i < r) (hra : r < a) (hab : a < b)
    (hbq : b ≤ q) (hia : E i a) (hrb : E r b)
    (maxi : ∀ t, t ≤ q → E i t → t ≤ a) : False := by
  have hib := cap i r a b hir hra hab hia hrb
  exact Nat.not_lt_of_ge (maxi b hbq hib) hab

#print axioms threshold_iff
#print axioms threshold_value_iff
#print axioms threshold_absent
#print axioms nested_future
#print axioms no_interleaving_maxima

end CappedThresholdAgent14
