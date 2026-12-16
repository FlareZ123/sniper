import Std

/-!
Semantic finite-map part of the active-row occupancy refinement.

`ordinary` and `mark` assign the distinct internal token identities to the
canonical active rows.  The analytic parking argument supplies `RowCover`,
mark injectivity and eligibility.  These theorems construct an injection of
the rows missed by `ordinary` into the actual marked token identities.
They do not assert the graph/parking bridge or the Stirling-number count.
-/

namespace ActiveRowOccupancy16

def RowCover {n t R : Nat} (ordinary : Fin n → Fin R)
    (mark : Fin t → Fin R) : Prop :=
  ∀ r, (∃ i, ordinary i = r) ∨ (∃ j, mark j = r)

def Uncovered {n R : Nat} (ordinary : Fin n → Fin R) (r : Fin R) : Prop :=
  ∀ i, ordinary i ≠ r

theorem uncovered_has_mark {n t R : Nat}
    (ordinary : Fin n → Fin R) (mark : Fin t → Fin R)
    (cover : RowCover ordinary mark) (r : Fin R)
    (miss : Uncovered ordinary r) : ∃ j, mark j = r := by
  rcases cover r with h | h
  · rcases h with ⟨i, hi⟩
    exact False.elim (miss i hi)
  · exact h

theorem uncovered_is_eligible {n t R : Nat}
    (ordinary : Fin n → Fin R) (mark : Fin t → Fin R)
    (cover : RowCover ordinary mark) (eligible : Fin R → Prop)
    (markEligible : ∀ j, eligible (mark j))
    (r : Fin R) (miss : Uncovered ordinary r) : eligible r := by
  rcases uncovered_has_mark ordinary mark cover r miss with ⟨j, hj⟩
  rw [← hj]
  exact markEligible j

noncomputable def uncoveredSelector {n t R : Nat}
    (ordinary : Fin n → Fin R) (mark : Fin t → Fin R)
    (cover : RowCover ordinary mark) :
    {r : Fin R // Uncovered ordinary r} → Fin t :=
  fun r => Classical.choose (uncovered_has_mark ordinary mark cover r.val r.property)

theorem selector_maps_back {n t R : Nat}
    (ordinary : Fin n → Fin R) (mark : Fin t → Fin R)
    (cover : RowCover ordinary mark)
    (r : {r : Fin R // Uncovered ordinary r}) :
    mark (uncoveredSelector ordinary mark cover r) = r.val := by
  exact Classical.choose_spec (uncovered_has_mark ordinary mark cover r.val r.property)

theorem selector_injective {n t R : Nat}
    (ordinary : Fin n → Fin R) (mark : Fin t → Fin R)
    (cover : RowCover ordinary mark)
    (r s : {r : Fin R // Uncovered ordinary r})
    (same : uncoveredSelector ordinary mark cover r =
      uncoveredSelector ordinary mark cover s) : r = s := by
  apply Subtype.ext
  calc
    r.val = mark (uncoveredSelector ordinary mark cover r) :=
      (selector_maps_back ordinary mark cover r).symm
    _ = mark (uncoveredSelector ordinary mark cover s) := congrArg mark same
    _ = s.val := selector_maps_back ordinary mark cover s

theorem uncovered_embedding {n t R : Nat}
    (ordinary : Fin n → Fin R) (mark : Fin t → Fin R)
    (cover : RowCover ordinary mark) :
    ∃ select : {r : Fin R // Uncovered ordinary r} → Fin t,
      (∀ r, mark (select r) = r.val) ∧
      (∀ r s, select r = select s → r = s) := by
  refine ⟨uncoveredSelector ordinary mark cover, ?_, ?_⟩
  · exact selector_maps_back ordinary mark cover
  · exact selector_injective ordinary mark cover

theorem uncovered_unique_mark {n t R : Nat}
    (ordinary : Fin n → Fin R) (mark : Fin t → Fin R)
    (cover : RowCover ordinary mark)
    (markInjective : ∀ i j, mark i = mark j → i = j)
    (r : Fin R) (miss : Uncovered ordinary r) :
    ∃ j, mark j = r ∧ ∀ k, mark k = r → k = j := by
  rcases uncovered_has_mark ordinary mark cover r miss with ⟨j, hj⟩
  refine ⟨j, hj, ?_⟩
  intro k hk
  exact markInjective k j (hk.trans hj.symm)

theorem ineligible_is_hit {n t R : Nat}
    (ordinary : Fin n → Fin R) (mark : Fin t → Fin R)
    (cover : RowCover ordinary mark) (eligible : Fin R → Prop)
    (markEligible : ∀ j, eligible (mark j))
    (r : Fin R) (noMark : ¬ eligible r) : ∃ i, ordinary i = r := by
  rcases cover r with h | h
  · exact h
  · rcases h with ⟨j, hj⟩
    have hr : eligible r := hj ▸ markEligible j
    exact False.elim (noMark hr)

#print axioms uncovered_has_mark
#print axioms uncovered_is_eligible
#print axioms selector_maps_back
#print axioms selector_injective
#print axioms uncovered_embedding
#print axioms uncovered_unique_mark
#print axioms ineligible_is_hit

end ActiveRowOccupancy16
