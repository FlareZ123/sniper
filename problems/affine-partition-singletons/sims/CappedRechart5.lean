import Std.Tactic

-- Finite integer core of the capped mass170/187 rechart proof.
-- No unproved geometric implication is encoded as an axiom here.
theorem capped170_units : ∀ e : Fin 12,
    (95 - 8*(e.val : Int))^2 < 32*(297 - 18*(e.val : Int)) := by decide

theorem light_three_B : 136 + 17*7 > 3*36 + 15*8 := by decide
theorem light_four_B : 4*9 - 6 - 8 > 17 := by decide
theorem light_unweighted : ∀ a b c : Fin 19,
    a.val + b.val ≤ 18 → b.val ≤ 2 → c.val ≤ 8 →
    8*a.val + 36*b.val = 136 + 17*c.val →
    c.val = 0 ∧ ((a.val=17 ∧ b.val=0) ∨ (a.val=8 ∧ b.val=2)) := by decide
theorem heavy34_union : 6*10 - 15 - 8 > 34 := by decide
theorem heavy51_union : 8*11 - 28 - 8 > 51 := by decide
theorem heavy34_cost : 17*49 + 17 > 561 + 17*8 := by decide
theorem split_centers : (52 : Nat) % 17 ≠ 34 % 17 ∧ 36 % 17 ≠ 34 % 17 := by decide
theorem bad_class_low_excess : ∀ e : Fin 5,
    146 - 9*e.val > 114 - 7*e.val ∧
    123 - 8*e.val > 114 - 7*e.val ∧
    142 - 11*e.val > 114 - 7*e.val ∧
    138 - 11*e.val > 114 - 7*e.val := by decide
theorem missing_branches : ∀ n : Fin 9, 34 - n.val ≥ 26 := by decide
theorem rechart_excess (m b : Int) : 18*(m+17*b)-307*b = 18*(m-b)+17*b := by omega
theorem low_excess_collisions : ∀ e : Fin 5, e.val*(e.val-1) ≤ 12 := by decide
theorem weighted_direction_excess_one : ∀ j v : Fin 17,
    j.val ≤ 10 → v.val ≤ 6 → j.val % 2 = 0 → v.val % 2 = 0 → j.val+v.val>12 →
    (v.val=6 ∨ (v.val=4 ∧ j.val=10)) := by decide

#print axioms capped170_units
#print axioms light_three_B
#print axioms light_four_B
#print axioms light_unweighted
#print axioms heavy34_union
#print axioms heavy51_union
#print axioms heavy34_cost
#print axioms split_centers
#print axioms bad_class_low_excess
#print axioms missing_branches
#print axioms rechart_excess
#print axioms low_excess_collisions
#print axioms weighted_direction_excess_one
