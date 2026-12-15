import Std

namespace GoldenCoarseSupport8

/-- Independent local bounds can be added without joint attainability. -/
theorem sum_le_of_mem (xs : List (Int × Int))
    (h : ∀ p ∈ xs, p.1 ≤ p.2) :
    (xs.map Prod.fst).sum ≤ (xs.map Prod.snd).sum := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    have ha := h a (by simp)
    have ht : ∀ p ∈ xs, p.1 ≤ p.2 := by
      intro p hp
      exact h p (by simp [hp])
    simpa using Int.add_le_add ha (ih ht)

/-- Pure and mixed contributions may be maximized separately. -/
theorem pure_mixed_upper (p P : Int) (xs : List (Int × Int))
    (hp : p ≤ P) (h : ∀ x ∈ xs, x.1 ≤ x.2) :
    p + (xs.map Prod.fst).sum ≤ P + (xs.map Prod.snd).sum :=
  Int.add_le_add hp (sum_le_of_mem xs h)

/-- Nonnegative rooted incidence weights preserve the bound. -/
theorem weighted_upper (w a b : Int) (hw : 0 ≤ w) (h : a ≤ b) :
    w * a ≤ w * b := Int.mul_le_mul_of_nonneg_left h hw

/-- Bound for a list of weighted terms, regardless of differing optimizers. -/
theorem weighted_sum_upper (xs : List (Int × (Int × Int)))
    (hw : ∀ p ∈ xs, 0 ≤ p.1)
    (h : ∀ p ∈ xs, p.2.1 ≤ p.2.2) :
    (xs.map (fun p => p.1 * p.2.1)).sum ≤
      (xs.map (fun p => p.1 * p.2.2)).sum := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    have ha := weighted_upper a.1 a.2.1 a.2.2 (hw a (by simp)) (h a (by simp))
    have hwt : ∀ p ∈ xs, 0 ≤ p.1 := by
      intro p hp
      exact hw p (by simp [hp])
    have ht : ∀ p ∈ xs, p.2.1 ≤ p.2.2 := by
      intro p hp
      exact h p (by simp [hp])
    simpa using Int.add_le_add ha (ih hwt ht)

/-- The max-plus transition upper bounds every feasible split. -/
theorem maxplus_step (prev curr P C M : Int)
    (hp : prev ≤ P) (hc : curr ≤ C) (hm : P + C ≤ M) :
    prev + curr ≤ M := Int.le_trans (Int.add_le_add hp hc) hm

/-- A positive separating gap contradicts the necessary rooted inequality. -/
theorem strict_gap (target upper : Int) (h : target ≤ upper) :
    ¬ 0 < target - upper := by omega

#print axioms sum_le_of_mem
#print axioms pure_mixed_upper
#print axioms weighted_upper
#print axioms weighted_sum_upper
#print axioms maxplus_step
#print axioms strict_gap

end GoldenCoarseSupport8
