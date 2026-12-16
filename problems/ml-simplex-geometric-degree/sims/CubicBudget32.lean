import Std

/- Arithmetic cores of the sparse cubic support proof. The pair/triple
   incidence counts and projective geometry are analytic premises, not
   claims of end-to-end formalization. Integer budgets avoid truncation. -/

theorem cubic_large_aux_budget
    (m h b k : Int)
    (hm : 5 ≤ m) (hh : 1 ≤ h ∧ h ≤ 2)
    (hb : 0 ≤ b ∧ b ≤ h) (hk : 0 ≤ k)
    (one_zero : h = 1 → b = 0 → 3 ≤ k → 3*m-6 ≤ 2*m-2)
    (one_one : h = 1 → b = 1 → 2 ≤ k → (m-1)+(2*m-5) ≤ 2*m-2)
    (two_two : h = 2 → b = 2 → 2*(m-2) ≤ m)
    (two_one : h = 2 → b = 1 → 1 ≤ k → (m-1)+(m-2) ≤ m)
    (two_zero : h = 2 → b = 0 → 2 ≤ k → 2+(2*m-5) ≤ m) :
    h+b+k ≤ 3 := by
  by_cases h1 : h = 1
  · by_cases b0 : b = 0
    · by_cases hk3 : 3 ≤ k
      · have := one_zero h1 b0 hk3
        omega
      · omega
    · have b1 : b = 1 := by omega
      by_cases hk2 : 2 ≤ k
      · have := one_one h1 b1 hk2
        omega
      · omega
  · have h2 : h = 2 := by omega
    by_cases b2 : b = 2
    · have := two_two h2 b2
      omega
    · by_cases b1 : b = 1
      · by_cases hk1 : 1 ≤ k
        · have := two_one h2 b1 hk1
          omega
        · omega
      · have b0 : b = 0 := by omega
        by_cases hk2 : 2 ≤ k
        · have := two_zero h2 b0 hk2
          omega
        · omega

theorem cubic_high_active_budget (m : Int) (hm : 5 ≤ m) :
    3 < m-1 := by omega

theorem cubic_four_variable_two_active_budget
    (b k : Int) (hb : 0 ≤ b ∧ b ≤ 1) (hk : 0 ≤ k)
    (zero : b = 0 → 2 ≤ k → 5 ≤ 4)
    (one : b = 1 → 1 ≤ k → 5 ≤ 4) :
    2+b+k ≤ 3 := by
  by_cases b0 : b = 0
  · by_cases hk2 : 2 ≤ k
    · have := zero b0 hk2
      omega
    · omega
  · have b1 : b = 1 := by omega
    by_cases hk1 : 1 ≤ k
      · have := one b1 hk1
        omega
      · omega

theorem cubic_four_variable_three_cheap_edges_impossible
    (triangleIncidences : Int)
    (edgeCount : triangleIncidences = 2*3)
    (triangleCount : 4*2 ≤ triangleIncidences) : False := by omega

theorem complete_intersection_cubic_degree :
    (3:Int)^3 + 9 * (-(1*2)) - (-(1+2)*(1*2)) = 15 := by decide

theorem cubic_small_quadratic_comparisons :
    (2:Nat)^3 < 20 ∧ 2^4 < 35 ∧ 2^5 < 56 ∧ 2^6 < 84 := by decide

#print axioms cubic_large_aux_budget
#print axioms cubic_high_active_budget
#print axioms cubic_four_variable_two_active_budget
#print axioms cubic_four_variable_three_cheap_edges_impossible
#print axioms complete_intersection_cubic_degree
#print axioms cubic_small_quadratic_comparisons
