import Std

/-- Scalar consequences of the regulus-overlap capacity inequalities. -/
theorem c5_single_small_impossible (r b : Nat) (hr : 14 ≤ r) (hb : b ≤ 9)
    (hd : r = b + 3) : False := by omega

theorem c5_overlapping_pair_impossible (r a b : Nat) (hr : 22 ≤ r)
    (hab : a+b ≤ 18) (hd : r = a+b+3) : False := by omega

theorem c5_triangle_cap (a b c : Nat) (hab : a+b ≤ 18) (hac : a+c ≤ 18)
    (hbc : b+c ≤ 18) : a+b+c ≤ 27 := by omega

theorem c5_path_cap (a b c : Nat) (hab : a+b ≤ 18) (hc : c ≤ 9) : a+b+c ≤ 27 := by omega

theorem c5_three_group_deficit (r a b c : Nat) (hr : 31 ≤ r)
    (hcap : a+b+c ≤ 27) (hd : r = a+b+c+3) : False := by omega

#eval 17^4
#eval 17^3 + 17^2 + 17 + 1
#eval (17^2+1)*(17^2+17+1)
#eval (17^2+1)/5
#check c5_triangle_cap
#print axioms c5_single_small_impossible
#print axioms c5_overlapping_pair_impossible
#print axioms c5_triangle_cap
#print axioms c5_path_cap
#print axioms c5_three_group_deficit
