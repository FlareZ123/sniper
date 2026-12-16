import UpperThree73
import GraphFidelity73

namespace SpiderGraph73
set_option maxHeartbeats 0
set_option maxRecDepth 100000

/-- Source-level classification over all functions on actual, disjoint graph
objects. Total labels are a bijection onto `1,...,20*k+1`, and vertex weights
are own label plus the labels of exactly the incident edges. The minimum
ranges over every proper labeling, not just the supplied certificates. -/
theorem actual_source_chromatic_classification (k : Nat) (hk : 3 ≤ k) :
    ActualChromaticNumber k (if k ≤ 69 then 2 else 3) := by
  exact (actual_chromatic_number_iff_encoded k _).mpr
    (source_chromatic_classification k hk)

theorem actual_chromatic_unique {k m n : Nat}
    (hm : ActualChromaticNumber k m) (hn : ActualChromaticNumber k n) : m = n := by
  exact Nat.le_antisymm (hm.2 n hn.1) (hn.2 m hm.1)

theorem actual_exact_chromatic_two (k : Nat) (hk : 3 ≤ k) :
    ActualChromaticNumber k 2 ↔ k ≤ 69 := by
  constructor
  · intro ht
    have he := actual_chromatic_unique ht (actual_source_chromatic_classification k hk)
    by_cases h : k ≤ 69
    · exact h
    · simp [h] at he
  · intro h
    simpa only [h, ite_true] using actual_source_chromatic_classification k hk

theorem actual_exact_chromatic_three (k : Nat) (hk : 3 ≤ k) :
    ActualChromaticNumber k 3 ↔ 70 ≤ k := by
  constructor
  · intro ht
    have he := actual_chromatic_unique ht (actual_source_chromatic_classification k hk)
    by_cases h : k ≤ 69
    · simp [h] at he
    · omega
  · intro h
    have hn : ¬ k ≤ 69 := by omega
    simpa only [hn, ite_false] using actual_source_chromatic_classification k hk

theorem actual_two_weight_labeling_iff (k : Nat) (hk : 3 ≤ k) :
    (∃ f : Object → Nat, ActualExactWeightCount k f 2) ↔ k ≤ 69 := by
  exact (actual_weight_count_iff_encoded k 2).trans (exact_source_two_weight_count k hk)

/-- A separately supplied closed type audit, rather than a restatement
whose missing hypotheses could be inferred from local variables. -/
example : ∀ k : Nat, 3 ≤ k →
    ActualChromaticNumber k (if k ≤ 69 then 2 else 3) :=
  actual_source_chromatic_classification

example : ∀ k : Nat, 3 ≤ k →
    ((∃ f : Object → Nat, ActualExactWeightCount k f 2) ↔ k ≤ 69) :=
  actual_two_weight_labeling_iff

#print axioms actual_source_chromatic_classification
#print axioms actual_exact_chromatic_two
#print axioms actual_exact_chromatic_three
#print axioms actual_two_weight_labeling_iff
end SpiderGraph73
