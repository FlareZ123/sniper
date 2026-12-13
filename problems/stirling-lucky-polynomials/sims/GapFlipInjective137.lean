import Std
/-! Injectivity of a one-coordinate gap change. -/
namespace GapFlipInjective137

def changeAt {α β : Type} [DecidableEq α] (f : α → β) (i : α) (v : β) : α → β :=
  fun x => if x = i then v else f x

/-- Two nontrivial one-coordinate changes of the same source can coincide
only when both the changed coordinate and replacement value coincide. -/
theorem changeAt_injective_parameters {α β : Type} [DecidableEq α]
    (f : α → β) (i j : α) (a b : β)
    (ha : a ≠ f i) (hb : b ≠ f j)
    (h : changeAt f i a = changeAt f j b) : i = j ∧ a = b := by
  by_cases hij : i = j
  · subst j
    have hval := congrFun h i
    simp [changeAt] at hval
    exact ⟨rfl, hval⟩
  · have hval := congrFun h i
    simp [changeAt, hij] at hval
    exact False.elim (ha hval)

#print axioms changeAt_injective_parameters
end GapFlipInjective137
