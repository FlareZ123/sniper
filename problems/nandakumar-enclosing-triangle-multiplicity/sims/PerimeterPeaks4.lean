import Std.Tactic

/-! Finite combinatorial and exact arithmetic support for Agent 4's
perimeter peak theorem. The support geometry, trigonometry, and analytic
implicit-function arguments are proved in the accompanying manuscripts;
they are not assumed to be formalized by this file. -/
namespace PerimeterPeaks4

theorem adjacent_drop (f : Nat → Bool) (n : Nat)
    (hfirst : f 0 = true) (hlast : f n = false) :
    ∃ k, k < n ∧ f k = true ∧ f (k + 1) = false := by
  induction n with
  | zero => simp [hfirst] at hlast
  | succ n ih =>
    cases hn : f n with
    | false =>
      obtain ⟨k, hk, hpos, hneg⟩ := ih hn
      exact ⟨k, Nat.lt_trans hk (Nat.lt_succ_self n), hpos, hneg⟩
    | true =>
      exact ⟨n, Nat.lt_succ_self n, hn, hlast⟩

theorem peak_uses_distinct_labels (f : Nat → Bool) (label : Nat → Nat)
    (n : Nat) (hfirst : f 0 = true) (hlast : f n = false)
    (hconsistent : ∀ i j, label i = label j → f i = f j) :
    ∃ k, k < n ∧ f k = true ∧ f (k + 1) = false ∧
      label k ≠ label (k + 1) := by
  obtain ⟨k, hk, hpos, hneg⟩ := adjacent_drop f n hfirst hlast
  refine ⟨k, hk, hpos, hneg, ?_⟩
  intro heq
  have h := hconsistent k (k + 1) heq
  rw [hpos, hneg] at h
  contradiction

theorem quadrilateral_count (M E b : Nat)
    (hcount : M ≤ E + b) (hedges : E ≤ 4) (hpeak : b ≤ 1) :
    M ≤ 5 := by omega

theorem no_positive_component_count (M E N : Nat)
    (hcount : M ≤ E + 0) (hedges : E ≤ N) : M ≤ N := by omega

def thresholdNumerator (x : Int) : Int :=
  2 * x^3 + 2 * x^2 * 10000 - 2 * x * 10000^2 - 10000^3

theorem threshold_lower : thresholdNumerator 8546 < 0 := by decide
theorem threshold_upper : 0 < thresholdNumerator 8547 := by decide

#print axioms adjacent_drop
#print axioms peak_uses_distinct_labels
#print axioms quadrilateral_count
#print axioms no_positive_component_count
#print axioms threshold_lower
#print axioms threshold_upper
end PerimeterPeaks4
