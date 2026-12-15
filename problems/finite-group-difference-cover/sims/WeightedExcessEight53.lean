import Std
namespace WeightedExcessEight53

theorem weighted128_candidates : ∀ h d : Fin 4,
  h.val ≤ 2 →
  (128/2^h.val)*12 ≤ 12*12 + 16*(128/2^h.val/2^d.val-1) →
  (128/2^h.val)*22 ≤ 22*22 + 4*(128/2^h.val-1) ∨ d.val ≠ 0 →
  h.val = 2 ∧ d.val = 1 := by decide

theorem weighted256_no : ∀ h d : Fin 4,
  h.val ≤ 2 →
  (256/2^h.val)*20 ≤ 20*20 + 16*(256/2^h.val/2^d.val-1) →
  (256/2^h.val)*26 ≤ 26*26 + 4*(256/2^h.val-1) ∨ d.val ≠ 0 → False := by decide

theorem q16_x_energy : 12*12+15*4*4 = 16*24 := by decide
theorem q16_diff_energy : 6*6+15*2*2 = 16*6 := by decide
theorem literal622_no : ∀ h : Fin 3, 1 ≤ h.val →
  4*(128/h.val*22-22*22)+16 > 128*4 := by decide
theorem weighted622_projection : 4*(64*22-22*22)+16 > 64*16 ∧
  4*(32*22-22*22)+16 = 64*14 := by decide
theorem four_mass_concentration : ∀ n1 n2 n3 n4 : Fin 5,
  n1.val+2*n2.val+3*n3.val+4*n4.val=4 →
  14 ≤ n1.val+4*n2.val+9*n3.val+16*n4.val → n4.val=1 := by decide
theorem weighted622_last : 22*22+31*4 < 32*22 := by decide

#print axioms weighted128_candidates
#print axioms weighted256_no
#print axioms q16_x_energy
#print axioms q16_diff_energy
#print axioms literal622_no
#print axioms weighted622_projection
#print axioms four_mass_concentration
#print axioms weighted622_last
end WeightedExcessEight53
