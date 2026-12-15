import Lean

/-- The two omitted vertices in an order-(h+2) host cannot satisfy both
    edge-toggle and nonedge-toggle degree sums for a regular target. -/
theorem regular_two_defect_degree_contradiction
    (h k eps eta : Nat) (h_ge_two : 2 <= h) (eps_le_one : eps <= 1)
    (hedge : 2 * (k + 1) = h - 2 + 2 * eps)
    (hnonedge : 2 * (k + 1) = h + 2 + 2 * eta) : False := by
  omega

/-- The edge/nonedge endpoint degree bounds force order at least h+2. -/
theorem regular_saturated_order_lower_bound
    (h k n : Nat) (k_le_h : k <= h)
    (sum_lower : (k + 1) + (h - k) <= n - 1) : h + 2 <= n := by
  omega

/-- Exact outside-degree sum for an H+e witness omitting two vertices. -/
theorem edge_witness_outside_degree_sum
    (h k eps : Nat) (h_ge_two : 2 <= h)
    (degree_sum : 2 * (k + 1) = (h - 2) + 2 * eps) :
    h + 2 * eps = 2 * k + 4 := by
  omega

/-- Exact outside-degree sum for an H-e witness omitting two vertices. -/
theorem nonedge_witness_outside_degree_sum
    (h k eta : Nat)
    (degree_sum : 2 * (k + 1) = (h + 2) + 2 * eta) :
    h + 2 + 2 * eta = 2 * (k + 1) := by
  omega

/-- In an order-(h+3) host with degrees k+1 or k+2, an H+e
    witness determines the high-degree count from its omitted triple. -/
theorem edge_three_vertex_profile
    (h k t tU eU : Int)
    (counting : 3 * (k + 1) + tU = h - 2 + (t - tU) + 2 * eU) :
    t = 3 * k + 5 - h + 2 * (tU - eU) := by
  omega

/-- The corresponding profile for an H-e witness. -/
theorem nonedge_three_vertex_profile
    (h k t tU eU : Int)
    (counting : 3 * (k + 1) + tU = h + 2 + (t - tU) + 2 * eU) :
    t = 3 * k + 1 - h + 2 * (tU - eU) := by
  omega

/-- The omitted-triple statistic (# high vertices minus internal edges)
    always lies between -3 and 3. -/
theorem three_vertex_profile_statistic_bounds
    (tU eU : Int) (tU_nonneg : 0 <= tU) (tU_le_three : tU <= 3)
    (eU_nonneg : 0 <= eU) (eU_le_three : eU <= 3) :
    -3 <= tU - eU ∧ tU - eU <= 3 := by
  omega

#print axioms regular_two_defect_degree_contradiction
#print axioms regular_saturated_order_lower_bound
#print axioms edge_witness_outside_degree_sum
#print axioms nonedge_witness_outside_degree_sum
#print axioms edge_three_vertex_profile
#print axioms nonedge_three_vertex_profile
#print axioms three_vertex_profile_statistic_bounds


/-- Algebraic core of the near-complete target order-gap bound:
    the cross-edge lower and upper bounds imply h <= s^2+2s+r. -/
theorem near_complete_order_gap_bound
    (h s r : Int)
    (cross_balance : s * h - s * s - 2 * s <= s * h - h + r) :
    h <= s * s + 2 * s + r := by
  omega

#print axioms near_complete_order_gap_bound
