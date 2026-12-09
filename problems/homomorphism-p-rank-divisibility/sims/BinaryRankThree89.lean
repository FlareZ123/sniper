import Std.Tactic

theorem binary_rank_three_polynomial (m : Int) :
  1+31*(m-1)+63*(m-1)*(m-2)+12*(m-1)*(m-2)*(m-4)
      = m*(12*m*m-21*m+10) := by
  grind

theorem binary_rank_three_unit (m : Int) (hm : 4 ∣ m) :
    (12*m*m-21*m+10) % 4 = 2 := by
  obtain ⟨k,rfl⟩ := hm
  have h : 12*(4*k)*(4*k)-21*(4*k)+10 = 4*(48*k*k-21*k+2)+2 := by grind
  rw [h]
  omega

theorem binary_rank_three_exact_divisibility (m : Int) (hm : 4 ∣ m) :
    2 ∣ 12*m*m-21*m+10 ∧ ¬ 4 ∣ 12*m*m-21*m+10 := by
  have h := binary_rank_three_unit m hm
  omega

#print axioms binary_rank_three_polynomial
#print axioms binary_rank_three_unit
#print axioms binary_rank_three_exact_divisibility
