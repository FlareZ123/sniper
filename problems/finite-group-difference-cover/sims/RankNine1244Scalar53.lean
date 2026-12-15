import Std
namespace RankNine1244Scalar53

theorem base_profile_cap : ∀ l m : Fin 9, l.val+2*m.val=8 → l.val+4*m.val ≤16 := by decide
theorem smaller_slice_energy : ∀ h : Fin 3, 1 ≤ h.val → 4*(256/h.val*44-44*44)+64 > 256*16 := by decide
theorem larger_slice_energy : ∀ h : Fin 3, 1 ≤ h.val → 4*(256/h.val*12-12*12)+64 > 256*16 := by decide
theorem quotient_dimension4 : ¬ (∃ z : Int, 32*z = -16) := by omega
theorem period_bound : ∀ p : Fin 3, ∀ h : Fin 3, 1 ≤ p.val → 1 ≤ h.val →
  4*(512/(2^p.val*h.val)*44-44*44)+64 > (512/(2^p.val*h.val))*h.val*2^(p.val+2) := by decide

theorem six_binary_fibers (u : Nat) (h : u*u = u) : u=0 ∨ u=1 := by
  by_cases hz : u=0
  · exact Or.inl hz
  · right
    have heq : u*u = u*1 := by simpa using h
    exact Nat.eq_of_mul_eq_mul_left (Nat.pos_of_ne_zero hz) heq

#print axioms base_profile_cap
#print axioms smaller_slice_energy
#print axioms larger_slice_energy
#print axioms quotient_dimension4
#print axioms period_bound
#print axioms six_binary_fibers
end RankNine1244Scalar53
