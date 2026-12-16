import Std

/-- The three-point median property of the distance function of a tree. -/
def TreeMetricMedian {α : Type} (d : α → α → Nat) : Prop :=
  ∀ a b c, d a b + d b c = d a c ∨
    d b c + d a c = d a b ∨
    d a c + d a b = d b c

/-- A tree cannot contain three distinct marked vertices whose pairwise
    distances are all either one or five. -/
theorem no_three_tree_far_points {α : Type} (d : α → α → Nat)
    (hmedian : TreeMetricMedian d)
    {a b c : α} (hab : a ≠ b) (hac : a ≠ c) (hbc : b ≠ c)
    (hpair : ∀ x y, x ≠ y → d x y = 1 ∨ d x y = 5) : False := by
  have h_ab := hpair a b hab
  have h_ac := hpair a c hac
  have h_bc := hpair b c hbc
  rcases hmedian a b c with h | h | h
  · rcases h_ab with hab1 | hab5 <;>
    rcases h_bc with hbc1 | hbc5 <;>
    rcases h_ac with hac1 | hac5 <;>
    omega
  · rcases h_ab with hab1 | hab5 <;>
    rcases h_bc with hbc1 | hbc5 <;>
    rcases h_ac with hac1 | hac5 <;>
    omega
  · rcases h_ab with hab1 | hab5 <;>
    rcases h_bc with hbc1 | hbc5 <;>
    rcases h_ac with hac1 | hac5 <;>
    omega

/-- Aggregate far-count bound for the edgeless-marked-graph branch:
    positive connectors contribute at most 2E, charged zero connectors at
    most 2 floor(h/2), and far-only links at most two. -/
theorem edgeless_far_bound (E h f : Nat)
    (h_high : h ≤ E)
    (h_far : f ≤ 2 * E + 2 * (h / 2) + 2) :
    f ≤ 3 * E + 2 := by
  omega

/-- Exact rank cap when the peripheral defect is at most -1. -/
theorem edgeless_rank_cap_d1 (E h rho f : Nat)
    (h_far : f ≤ 2 * E + 2 * (h / 2) + 2)
    (h_negative : rho + E ≤ f) :
    rho ≤ E + 2 * (h / 2) + 2 := by
  omega

/-- Exact rank cap when the peripheral defect is at most -4. -/
theorem edgeless_rank_cap_d4 (E h rho f : Nat)
    (h_far : f ≤ 2 * E + 2 * (h / 2) + 2)
    (h_negative : rho + E + 3 ≤ f) :
    rho + 1 ≤ E + 2 * (h / 2) := by
  omega

/-- Coarser rank cap using the global port inequality h ≤ E. -/
theorem edgeless_rank_cap_d1_coarse (E h rho f : Nat)
    (h_high : h ≤ E)
    (h_far : f ≤ 2 * E + 2 * (h / 2) + 2)
    (h_negative : rho + E ≤ f) :
    rho ≤ 2 * E + 2 := by
  omega

/-- Coarser rank cap for peripheral defect at most -4. -/
theorem edgeless_rank_cap_d4_coarse (E h rho f : Nat)
    (h_high : h ≤ E)
    (h_far : f ≤ 2 * E + 2 * (h / 2) + 2)
    (h_negative : rho + E + 3 ≤ f) :
    rho + 1 ≤ 2 * E := by
  omega

/-- The connector-excess-three specialization for defect at most -1. -/
theorem edgeless_E3_rank_cap_d1 (h rho f : Nat)
    (h_high : h ≤ 3)
    (h_far : f ≤ 6 + 2 * (h / 2) + 2)
    (h_negative : rho + 3 ≤ f) :
    rho ≤ 7 := by
  have hhalf : h / 2 ≤ 1 := by omega
  omega

/-- The connector-excess-three specialization for defect at most -4. -/
theorem edgeless_E3_rank_cap_d4 (h rho f : Nat)
    (h_high : h ≤ 3)
    (h_far : f ≤ 6 + 2 * (h / 2) + 2)
    (h_negative : rho + 6 ≤ f) :
    rho ≤ 4 := by
  have hhalf : h / 2 ≤ 1 := by omega
  omega

#print axioms no_three_tree_far_points
#print axioms edgeless_far_bound
#print axioms edgeless_rank_cap_d1
#print axioms edgeless_rank_cap_d4
#print axioms edgeless_rank_cap_d1_coarse
#print axioms edgeless_rank_cap_d4_coarse
#print axioms edgeless_E3_rank_cap_d1
#print axioms edgeless_E3_rank_cap_d4
