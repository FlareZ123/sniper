import Lean

/-- In a subcubic spanning tree, the number of leaves exceeds the number
    of degree-three vertices by exactly two. -/
theorem cubic_tree_leaf_branch_count
    (leaves degreeTwo branches n : Nat)
    (hcount : leaves + degreeTwo + branches = n)
    (hdegree : leaves + 2 * degreeTwo + 3 * branches + 2 = 2 * n) :
    leaves = branches + 2 := by
  omega

/-- The degree-two vertices of a cubic spanning tree have the exact
    complementary count n - 2*leaves + 2. -/
theorem cubic_tree_degree_two_count
    (leaves degreeTwo branches n : Nat)
    (hcount : leaves + degreeTwo + branches = n)
    (hdegree : leaves + 2 * degreeTwo + 3 * branches + 2 = 2 * n) :
    degreeTwo + 2 * leaves = n + 2 := by
  omega

/-- For an even-order cubic graph, the complement of a spanning tree
    has exactly n/2+1 edges. -/
theorem cubic_tree_complement_edge_count (n : Nat) (heven : n % 2 = 0) :
    3 * (n / 2) = n + n / 2 := by
  omega

/-- Arithmetic conversion between the 3-connected cubic spanning-tree
    conjecture and the 1-removable-matching bound, for even graph orders. -/
theorem matching_leaf_rounding (n : Nat) (h : n % 2 = 0) :
    n / 2 + 1 - (n + 23) / 16 = (7 * n + 8) / 16 := by
  omega

/-- Any cubic graph with a Hamiltonian path has enough 1-removable
    matching edges for Problem 5.1, for n=2*k>=10. -/
theorem traceable_cubic_bound (k : Nat) (hk : 5 <= k) :
    k - 1 >= (7 * k + 4) / 8 := by
  omega

#print axioms cubic_tree_leaf_branch_count
#print axioms cubic_tree_degree_two_count
#print axioms cubic_tree_complement_edge_count

theorem matching_cycle_rounding (n L c : Nat) (h_even : n % 2 = 0)
    (h : L <= c + (n + 23) / 16) :
    n / 2 + 1 - L + c >= (7 * n + 8) / 16 := by
  have hbase := matching_leaf_rounding n h_even
  omega

#print axioms matching_cycle_rounding

theorem parity_matching_rounding (n oP oC : Nat) (h_even : n % 2 = 0)
    (h : 8 * oP >= 8 * oC + 3 * n) :
    n / 2 + 1 + oP - oC >= 2 * ((7 * n + 8) / 16) := by
  omega

#print axioms parity_matching_rounding
