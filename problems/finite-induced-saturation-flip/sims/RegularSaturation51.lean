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

#print axioms regular_two_defect_degree_contradiction
#print axioms regular_saturated_order_lower_bound
#print axioms edge_witness_outside_degree_sum
#print axioms nonedge_witness_outside_degree_sum
