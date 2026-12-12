import Std

namespace RelativePacking50

/-- The rank-three degree-six vertex cap, retaining the number m of X-members
    that contain the doubled vertex. There are at most 18-m singles in X and
    at most four singles in d-free P-members. -/
theorem degree_six_bound (m s x n : Nat)
    (hm : 3 ≤ m) (hm' : m ≤ 6)
    (hx : x + m ≤ 18)
    (hs : s ≤ 4)
    (hn : n ≤ 1 + x + s) :
    n + m + 1 ≤ 24 ∧ n ≤ 20 := by
  omega

/-- The m-dependent bound is stronger than the uniform twenty-vertex cap. -/
theorem degree_six_m_dependent_bound (m s x n : Nat)
    (hm : 3 ≤ m) (hm' : m ≤ 6)
    (hx : x + m ≤ 18)
    (hs : s ≤ 4)
    (hn : n ≤ 1 + x + s) :
    n + m ≤ 23 := by
  omega

theorem degree_six_m6_vertex_cap (s x n : Nat)
    (hx : x + 6 ≤ 18)
    (hs : s ≤ 4)
    (hn : n ≤ 1 + x + s) : n ≤ 17 := by
  omega

theorem degree_six_m5_vertex_cap (s x n : Nat)
    (hx : x + 5 ≤ 18)
    (hs : s ≤ 4)
    (hn : n ≤ 1 + x + s) : n ≤ 18 := by
  omega

theorem degree_six_m4_vertex_cap (s x n : Nat)
    (hx : x + 4 ≤ 18)
    (hs : s ≤ 4)
    (hn : n ≤ 1 + x + s) : n ≤ 19 := by
  omega

theorem degree_six_m3_vertex_cap (s x n : Nat)
    (hx : x + 3 ≤ 18)
    (hs : s ≤ 4)
    (hn : n ≤ 1 + x + s) : n ≤ 20 := by
  omega

/-- Degree-six specialization of the residual-cover expansion. Removing j
    feasible X-members, h of which contain d, leaves at least j+1-h distinct
    d-free P-members adjacent to their singles. -/
theorem degree_six_residual_expansion (j h z cost : Nat)
    (hj : 1 ≤ j) (hj' : j ≤ 5)
    (hh : h ≤ 2) (hz : z ≤ 4)
    (hcost : (2 - h) + (4 - z) ≤ cost)
    (hbudget : cost ≤ 5 - j) :
    j + 1 ≤ z + h := by
  omega

theorem degree_six_residual_j1_h0 (z : Nat)
    (hz : z ≤ 4)
    (hcost : 2 + (4 - z) ≤ 4) : 2 ≤ z := by
  omega

theorem degree_six_residual_j1_h1 (z : Nat)
    (hz : z ≤ 4)
    (hcost : 1 + (4 - z) ≤ 4) : 1 ≤ z := by
  omega

theorem degree_six_residual_j2_h2 (z : Nat)
    (hz : z ≤ 4)
    (hcost : (4 - z) ≤ 3) : 1 ≤ z := by
  omega

theorem degree_six_residual_j4_h1 (z : Nat)
    (hz : z ≤ 4)
    (hcost : 1 + (4 - z) ≤ 1) : 4 ≤ z := by
  omega

theorem degree_six_residual_j5_h2 (z : Nat)
    (hz : z ≤ 4)
    (hcost : (4 - z) ≤ 0) : 4 ≤ z := by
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
theorem clone_repeat_budget (dc : Nat) (hpos : 1 ≤ dc) (h : dc + 1 ≤ 2) :
    dc = 1 := by
  omega

end RelativePacking50
