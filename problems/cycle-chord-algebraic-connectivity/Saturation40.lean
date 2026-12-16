import Std.Tactic

theorem noncrossing_budget (k p r q : Nat)
    (hr : 2 ≤ r) (hp : p + 1 = 2*k)
    (hLocal : p ≤ 2*q+r) (hCircle : 2*q+2*r ≤ 2*k) : False := by
  omega

theorem sum_local {α : Type} (xs : List α) (a b : α → Nat)
    (h : ∀ x ∈ xs, a x ≤ b x) :
    (xs.map a).sum ≤ (xs.map b).sum := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have hx : a x ≤ b x := h x (by simp)
    have ht : (xs.map a).sum ≤ (xs.map b).sum :=
      ih (fun y hy => h y (by simp [hy]))
    simp only [List.map_cons, List.sum_cons]
    omega

theorem telescope_budget (p r allCount nonrootCount rootCount : Nat)
    (hEdges : p ≥ r) (hTel : allCount = nonrootCount + rootCount)
    (hSum : 2*nonrootCount + (p-r) ≤ 2*allCount) :
    p ≤ 2*rootCount+r := by omega

theorem circle_budget (k r q total : Nat)
    (hTotal : total = 2*k) (hSum : 2*q+2*r ≤ total) :
    2*q+2*r ≤ 2*k := by omega

theorem crossing_phase_budget (k p : Nat) (hk : k ≥ 3)
    (hp : p+1=2*k) : 2*k ≤ 2*(p-2) := by omega

theorem rank_cases (r : Nat) (h : r ≤ 1) : r = 0 ∨ r = 1 := by omega

#print axioms noncrossing_budget
#print axioms sum_local
#print axioms telescope_budget
#print axioms circle_budget
#print axioms crossing_phase_budget
#print axioms rank_cases
