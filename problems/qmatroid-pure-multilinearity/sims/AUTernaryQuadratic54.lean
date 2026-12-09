import Std

set_option maxRecDepth 20000
set_option maxHeartbeats 0
/- Arithmetic cores only. The determinant/geometric arguments and large
   matrix/lift census in AUTernaryQuadratic54.cpp remain analytic/compiled. -/

theorem base_three_injective (a b c d : Fin 3)
    (h : a.val + 3*b.val = c.val + 3*d.val) : a = c ∧ b = d := by
  have ha : a.val = c.val := by omega
  have hb : b.val = d.val := by omega
  exact ⟨Fin.ext ha, Fin.ext hb⟩

theorem degree_bound (a b : Fin 3) (h : a.val + b.val ≤ 3) :
    a.val + 3*b.val ≤ 7 := by omega

/- Normalize the off-diagonal b to 1. c is ±1, and d is the
   diagonal difference divided by b. The two remaining projective
   input directions impose 1-c+d and 1-c-d nonzero. -/
theorem scattered_local_table :
    ∀ c d : Fin 3, c.val ≠ 0 →
      (((4-c.val+d.val)%3 ≠ 0 ∧ (7-c.val-d.val)%3 ≠ 0) ↔
       ((c.val=1 ∧ d.val≠0) ∨ (c.val=2 ∧ d.val=0))) := by decide

/- Number of directions from the last-nonzero-coordinate construction. -/
theorem projective_direction_count : 1+3+9+27+81+243 = 364 := by decide

theorem last_one_complete (a : Fin 3) (ha : a.val ≠ 0) :
    a.val = 1 ∨ (2*a.val)%3 = 1 := by omega

theorem relative_shear_decomposition (x₀ x₁ x₂ y₀ y₁ y₂ : Int) :
    (x₀+y₀)+(x₁+y₁)+(x₂+y₂) =
      (x₁+x₂)+(y₀+y₁+y₂)+x₀ := by omega

#print axioms base_three_injective
#print axioms degree_bound
#print axioms scattered_local_table
#print axioms projective_direction_count
#print axioms last_one_complete
#print axioms relative_shear_decomposition
