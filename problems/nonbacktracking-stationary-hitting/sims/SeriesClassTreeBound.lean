import Std

/-! Abstract matroid-style fact: a fundamental cycle system plus the series
property implies that a spanning tree omits at most one edge of a series class. -/
namespace SeriesClassTreeBound

variable {E : Type}

def FundamentalCycleSystem (T : Set E) (cycle : E → Set E) : Prop :=
  ∀ e, e ∉ T → e ∈ cycle e ∧ ∀ f, f ∈ cycle e → f = e ∨ f ∈ T

def SeriesClass (C : Set E) (cycle : E → Set E) : Prop :=
  ∀ e f, e ∈ C → f ∈ C → e ∈ cycle e → f ∈ cycle e

theorem at_most_one_missing
    (T C : Set E) (cycle : E → Set E)
    (hfund : FundamentalCycleSystem T cycle)
    (hseries : SeriesClass C cycle) :
    ∀ e f, e ∈ C → e ∉ T → f ∈ C → f ∉ T → e = f := by
  intro e f heC heT hfC hfT
  obtain ⟨heCycle, hcycleTree⟩ := hfund e heT
  have hfCycle : f ∈ cycle e := hseries e f heC hfC heCycle
  rcases hcycleTree f hfCycle with hEq | hfInTree
  · exact hEq.symm
  · exact (hfT hfInTree).elim

#print axioms at_most_one_missing

end SeriesClassTreeBound
