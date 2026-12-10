import Std.Tactic

-- Integer constraints for the double-valued rechart extension.
theorem five_B_impossible : 5*9 - 10 - 17 > 17 := by decide
theorem three_B_impossible : 136 + 17*7 > 15*8 + 3*36 := by decide
theorem four_B_impossible : 136 + 17*13 > 14*8 + 4*36 := by decide
theorem light_profiles_double : ∀ a b c : Fin 19,
    a.val+b.val ≤ 18 → b.val ≤ 2 → c.val ≤ 17 →
    8*a.val+36*b.val = 136+17*c.val →
    c.val=0 ∧ ((a.val=17 ∧ b.val=0) ∨ (a.val=8 ∧ b.val=2)) := by decide

theorem heavy34_cost_double : 17*53+17 > 561+17*17 := by decide
theorem heavy51_pairs : ∀ c : Fin 18, 17*87+51=1275+17*c.val → c.val=15 := by decide
theorem eleven_lines_equality : 11*11-55-15=51 := by decide
theorem double_point_subsets : ∀ r : Fin 18,
    ¬ ((2 ≤ r.val-6) ∧ (min r.val 11 ≤ 3)) := by decide

theorem two_heavies_cost : ∀ c : Fin 18,
    (17*25+17=561+17*c.val ∨ 17*49+17=561+17*c.val ∨
    17*53+17=561+17*c.val ∨ 17*69+17=561+17*c.val) → c.val=17 := by decide

theorem two_heavies_impossible : 17+17>17 := by decide
theorem absent_sites : 34-9>2*11 := by decide
theorem excess2_V_bound : ∀ v : Fin 40, 170+17*v.val ≤ 608 → v.val%2=0 → v.val≤24 := by decide
theorem excess2_t_max : ∀ a : Fin 18, a.val*(a.val-1)≤24 → a.val≤5 := by decide
theorem rechart_pair_bound : ∀ b : Fin 6, 3≤b.val → 34-b.val*(b.val-1)≤28 := by decide
theorem zero_unit_pair_bound : 28*28 < 28*208 ∧ 22*22 < 32*225 := by decide
theorem small_bad_class : 2+(18-3-2)*9>28 ∧ 3+(18-3-3)*8>28 ∧
    142-11*3>28 ∧ 138-11*3>28 := by decide

#print axioms five_B_impossible
#print axioms three_B_impossible
#print axioms four_B_impossible
#print axioms light_profiles_double
#print axioms heavy34_cost_double
#print axioms heavy51_pairs
#print axioms eleven_lines_equality
#print axioms double_point_subsets
#print axioms two_heavies_cost
#print axioms two_heavies_impossible
#print axioms absent_sites
#print axioms excess2_V_bound
#print axioms excess2_t_max
#print axioms rechart_pair_bound
#print axioms zero_unit_pair_bound
#print axioms small_bad_class
