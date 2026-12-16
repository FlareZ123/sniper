import Std

/-! Counting part of the clean-arc obstruction. The geometric splice and
finite replay are separate; this file does not model matroid axioms. -/
namespace CleanArc38

def rowBudget (ls : List (Nat × Nat)) : Nat := (ls.map Prod.fst).sum
def centers (ls : List (Nat × Nat)) : Nat := (ls.map Prod.snd).sum

theorem lower_budget (ls : List (Nat × Nat))
    (h : ∀ p ∈ ls, 3*p.2 ≤ p.1) : 3*centers ls ≤ rowBudget ls := by
  induction ls with
  | nil => simp [centers, rowBudget]
  | cons p ls ih =>
    have hp := h p (by simp)
    have ht := ih (fun q hq => h q (by simp [hq]))
    simp only [centers, rowBudget, List.map_cons, List.sum_cons] at *
    omega

-- If every line requires at least three paired rows per center and the total
-- row-pair budget is three times the number of centers, every line saturates.
theorem saturation (ls : List (Nat × Nat))
    (hlocal : ∀ p ∈ ls, 3*p.2 ≤ p.1)
    (hbudget : rowBudget ls ≤ 3*centers ls) :
    ∀ p ∈ ls, p.1 = 3*p.2 := by
  induction ls with
  | nil => simp
  | cons p ls ih =>
    have hp := hlocal p (by simp)
    have ht : ∀ q ∈ ls, 3*q.2 ≤ q.1 := fun q hq => hlocal q (by simp [hq])
    have hl := lower_budget ls ht
    have hb : rowBudget ls ≤ 3*centers ls := by
      simp only [centers, rowBudget, List.map_cons, List.sum_cons] at hbudget ⊢
      omega
    have he : p.1 = 3*p.2 := by
      simp only [centers, rowBudget, List.map_cons, List.sum_cons] at hbudget hl
      omega
    intro q hq
    rcases List.mem_cons.mp hq with hq | hq
    · simpa [hq] using he
    · exact ih ht hb q hq

-- A list of incidences grouped by destination. Capacity two per dirty
-- vertex, one required good edge per clean vertex and an extra required
-- edge per self-free vertex give 3D >= k+F if no good clean-clean arc.
theorem sum_bound (xs : List Nat) (c : Nat)
    (h : ∀ x ∈ xs, x ≤ c) : xs.sum ≤ c * xs.length := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have hx := h x (by simp)
    have ht := ih (fun y hy => h y (by simp [hy]))
    simp only [List.sum_cons, List.length_cons, Nat.mul_succ]
    omega

theorem clean_density (k D F E : Nat)
    (hDF : D ≤ k) (hgood : k-D+F ≤ E) (hin : E ≤ 2*D) : k+F ≤ 3*D := by
  omega

-- Direct graph interpretation, with actual source/destination incidence
-- counts retained separately from the required lower bound.
theorem clean_density_lists (clean dirty self : Nat)
    (outCounts inCounts : List Nat)
    (hOut : clean + self ≤ outCounts.sum)
    (hIn : outCounts.sum = inCounts.sum)
    (hLen : inCounts.length = dirty)
    (hCap : ∀ x ∈ inCounts, x ≤ 2) : clean + dirty + self ≤ 3*dirty := by
  have h := sum_bound inCounts 2 hCap
  rw [hLen] at h
  omega

#print axioms saturation
#print axioms clean_density_lists
end CleanArc38
