import Std

/- Exact scalar checks for the low-pentagon expansion bound. All divisions
   in the mathematical proof are by positive integers. -/
theorem good_edge_mass_exact :
    (2 * 711 * 3 - 2 * 2000 : Nat) * 1000 = 133 * 2000 := by decide

theorem deletion_coefficient_exact :
    (30 * 20 + 11 * 900 : Nat) = 525 * 20 := by decide

theorem deletion_bound_exact :
    (525 * 2000 * 1000 : Nat) * 9006 = 25 * 4000000 * 711 * 133 := by decide

theorem residual_penalty_exact :
    (180 + 144 : Nat) * 80 = 144 * 180 := by decide

-- 1/16 + (4617/10000)^2 * (25/9006) < 425/6498.
theorem pentagon_branch_a :
    ((10000^2 * 9006 + 16 * 4617^2 * 25) * 6498 : Nat) <
      425 * 16 * 10000^2 * 9006 := by decide

-- 4617*5383/(4*10000^2) + (4617/10000)^2 * (1/80 + 25/9006) < 425/6498.
theorem pentagon_branch_b :
    ((20 * 4617 * 5383 * 9006 + 4617^2 * (9006 + 80*25)) * 6498 : Nat) <
      425 * 80 * 10000^2 * 9006 := by decide

#print axioms good_edge_mass_exact
#print axioms deletion_coefficient_exact
#print axioms deletion_bound_exact
#print axioms residual_penalty_exact
#print axioms pentagon_branch_a
#print axioms pentagon_branch_b
