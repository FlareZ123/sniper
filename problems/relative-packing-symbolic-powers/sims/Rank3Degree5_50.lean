import Std

namespace RelativePacking50

/-- The extra residual-cover expansion: z covered P-free members after removing
    j marked X-members, h of which contain the doubled vertex. -/
theorem residual_expansion (t j h z cost : Nat)
    (ht : 2 ≤ t) (hj : j < t) (hh : h ≤ 2) (hz : z ≤ t - 2)
    (hl : (2 - h) + (t - 2 - z) ≤ cost)
    (hu : cost ≤ t - j - 1) : j + 1 ≤ z + h := by
  omega

/-- Sharper rank-three vertex count as a function of m. -/
theorem rank_three_bound (t m s x n : Nat)
    (ht : 3 ≤ t) (hm : 3 ≤ m) (hm' : m ≤ t)
    (hx : x + m ≤ 3*t) (hs : s ≤ t-2) (hn : n ≤ 1+x+s) :
    n + m + 1 ≤ 4*t ∧ n ≤ 4*t-4 := by
  omega

/-- Degree-five specializations, including the m-dependent cap. -/
theorem degree_five_bound (m s x n : Nat)
    (hm : 3 ≤ m) (hm' : m ≤ 5) (hx : x+m ≤ 15)
    (hs : s ≤ 3) (hn : n ≤ 1+x+s) : n + m ≤ 19 ∧ n ≤ 16 := by
  omega

/-- A repair contained in a valid completion is hit by the branch set. -/
theorem hitting_branch {α : Type} (repairs : List (List α)) (H C : List α)
    (hHit : ∀ R, R ∈ repairs → ∃ e, e ∈ R ∧ e ∈ H)
    (hRepair : ∃ R, R ∈ repairs ∧ ∀ e, e ∈ R → e ∈ C) :
    ∃ e, e ∈ H ∧ e ∈ C := by
  obtain ⟨R, hR, hRC⟩ := hRepair
  obtain ⟨e, heR, heH⟩ := hHit R hR
  exact ⟨e, heH, hRC e heR⟩

/-- Every numbered representative is assigned to one worker. -/
theorem partition_covers (i p : Nat) (hp : 0 < p) :
    ∃ a, a < p ∧ i % p = a := by
  exact ⟨i % p, Nat.mod_lt _ hp, rfl⟩

/-- Two-level partition assignment covers every pair of indices. -/
theorem nested_partition_covers (i j p q : Nat) (hp : 0 < p) (hq : 0 < q) :
    ∃ a b, a < p ∧ b < q ∧ i % p = a ∧ j % q = b := by
  exact ⟨i % p, j % q, Nat.mod_lt _ hp, Nat.mod_lt _ hq, rfl, rfl⟩

/-- If a projected original is used twice, it consumes both d clones. -/
theorem clone_repeat_budget (dc : Nat) (hpos : 1 ≤ dc) (h : dc + 1 ≤ 2) : dc = 1 := by
  omega

#print axioms residual_expansion
#print axioms rank_three_bound
#print axioms degree_five_bound
#print axioms hitting_branch
#print axioms partition_covers
#print axioms nested_partition_covers
#print axioms clone_repeat_budget
end RelativePacking50
