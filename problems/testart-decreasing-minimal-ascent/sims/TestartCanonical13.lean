import Std.Tactic

namespace TestartCanonical13

theorem split_step (H t u : Int) (hH : 5 ≤ H) (ht : 2 ≤ t)
    (hu : 2 ≤ u) (htcap : 2*t ≤ H) (hucap : 2*u ≤ H+2) :
    ∃ s : Int, 2 ≤ s ∧ s ≤ t ∧ t ≤ s+1 ∧
      2*s+1 ≤ H ∧ 4+u-1 ≤ H+1 ∧ t+1 ≤ s+2 := by
  by_cases h : 2*t+1 ≤ H
  · exact ⟨t, by omega⟩
  · refine ⟨t-1, ?_⟩
    omega

theorem prepend_step (H t : Int) (hH : 6 ≤ H) (ht : 2 ≤ t)
    (htcap : 2*t ≤ H) :
    ∃ s : Int, 2 ≤ s ∧ s ≤ t ∧ t ≤ s+1 ∧
      4+s-1 ≤ H-1 ∧ t+1 ≤ s+2 := by
  by_cases h : t ≤ H-4
  · exact ⟨t, by omega⟩
  · exact ⟨t-1, by omega⟩

theorem first_four (t u : Int) (ht : 2 ≤ t) (hu : 2 ≤ u)
    (hc : 2*t ≤ 4) : t = 2 ∧ ¬ (2*t+u-1 ≤ 4) := by omega

theorem second_six (t u : Int) (ht : 2 ≤ t) (hu : 2 ≤ u)
    (hc : 2*t+u-1 ≤ 6) : t = 2 := by omega

theorem backward_cap (H t : Int) :
    let a := (H-t)/2
    let b := (H-(t+1))/2
    b ≤ a ∧ a ≤ b+1 := by omega

theorem dp_monotone_lipschitz (t v w : Int) (h₁ : w ≤ v)
    (h₂ : v ≤ w+1) : t+v ≤ (t+1)+w ∧ (t+1)+w ≤ t+v+1 := by omega

theorem backward_fixed_baseline (j : Int) :
    ((j+5)-((j+6)/3))/2 = (j+5)/3 := by omega

theorem deviation_contract (s e : Int) (hs : 0 ≤ s ∧ s ≤ 1) :
    -1 ≤ 2*((s-e)/2)+e ∧ 2*((s-e)/2)+e ≤ 1 := by omega

#print axioms split_step
#print axioms prepend_step
#print axioms first_four
#print axioms second_six
#print axioms backward_cap
#print axioms dp_monotone_lipschitz
#print axioms backward_fixed_baseline
#print axioms deviation_contract
end TestartCanonical13
