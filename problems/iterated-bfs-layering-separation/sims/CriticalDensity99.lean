import Std

namespace CriticalDensity99

-- All edges in a width-m forest-window count, with a second charge for flat edges.
-- At m=3, the proper-edge subgraph also has both parity-count inequalities.
theorem arbitrary_three_density {E F A B : Nat}
    (global : 2*E + F <= 3*(A+B))
    (even : E <= 2*A+B+F)
    (odd : E <= A+2*B+F) :
    3*E <= 5*A+4*B ∧ 3*E <= 4*A+5*B := by omega

theorem proper_three_cap_five {E A B d : Nat}
    (hA : 0 < A) (hd : 5 <= d) (satA : E = d*A) (satB : E = 2*B)
    (density : E <= 2*A+B) : False := by
  have h : 5*A <= d*A := Nat.mul_le_mul_right A hd
  omega

theorem arbitrary_three_cap_six {E F A B d : Nat}
    (hA : 0 < A) (hd : 6 <= d) (satA : E = d*A) (satB : E = 2*B)
    (global : 2*E+F <= 3*(A+B)) (even : E <= 2*A+B+F) : False := by
  have h : 6*A <= d*A := Nat.mul_le_mul_right A hd
  omega

theorem cap_five_flat_equality {E F A B : Nat}
    (satA : E=5*A) (satB : E=2*B)
    (global : 2*E+F<=3*(A+B)) (even : E<=2*A+B+F) : 2*F=A := by omega

theorem width_four_cap_five {E A B d : Nat}
    (hA : 0 < A) (hd : 5 <= d) (satA : E=d*A) (satB : E=2*B)
    (density : 3*E<=4*(A+B)) : False := by
  have h : 5*A<=d*A := Nat.mul_le_mul_right A hd
  omega

theorem width_five_cap_four {E A B d : Nat}
    (hA : 0 < A) (hd : 4 <= d) (satA : E=d*A) (satB : E=2*B)
    (density : 4*E<=5*(A+B)) : False := by
  have h : 4*A<=d*A := Nat.mul_le_mul_right A hd
  omega

theorem width_seven_cap_three {E A B d : Nat}
    (hA : 0 < A) (hd : 3 <= d) (satA : E=d*A) (satB : E=2*B)
    (density : 6*E<=7*(A+B)) : False := by
  have h : 3*A<=d*A := Nat.mul_le_mul_right A hd
  omega

-- Weighted BFS bookkeeping: each non-tree edge contributes at most two
-- successor weights, each bounded by W. The real PF-weight recurrence is
-- analytic; this lemma certifies the finite charging inequality for Nat weights.
theorem sum_le_cap (xs : List Nat) (W : Nat)
    (h : ∀ x ∈ xs, x <= 2*W) : xs.sum <= 2*W*xs.length := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have hx : x <= 2*W := h x (by simp)
    have hxs : ∀ y ∈ xs, y <= 2*W := by
      intro y hy
      exact h y (by simp [hy])
    have ht := Nat.add_le_add hx (ih hxs)
    simpa [List.sum_cons, Nat.mul_succ, Nat.add_comm] using ht

theorem weighted_tree_charge (extras : List Nat) (W before after : Nat)
    (each : ∀ x ∈ extras, x <= 2*W)
    (charge : before <= after + extras.sum) :
    before <= after + 2*W*extras.length := by
  exact Nat.le_trans charge (Nat.add_le_add_left (sum_le_cap extras W each) after)

-- Local arithmetic behind almost-uniform incident arc masses. If each
-- endpoint loses only the positive part of its discrepancy from the edge
-- mass, the minimum endpoint mass can be charged to their sum.
theorem min_edge_charge (p u v : Nat) :
    p <= min u v + (p-u) + (p-v) := by omega

#print axioms arbitrary_three_density
#print axioms proper_three_cap_five
#print axioms arbitrary_three_cap_six
#print axioms cap_five_flat_equality
#print axioms width_four_cap_five
#print axioms width_five_cap_four
#print axioms width_seven_cap_three
#print axioms sum_le_cap
#print axioms weighted_tree_charge
#print axioms min_edge_charge
end CriticalDensity99
