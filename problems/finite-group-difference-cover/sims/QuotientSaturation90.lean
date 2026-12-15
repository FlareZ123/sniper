import Std

theorem no_large_saturation_quotient (m s : Nat)
    (hm : 128 <= m) (hs : s <= m)
    (h : 20*m <= 384 + 4*m + 12*s) : False := by omega

theorem saturation_64 (s : Nat)
    (hs : s <= 32 ∨ s = 64)
    (h : 20*64 <= 384 + 4*64 + 12*s) : s = 64 := by omega

theorem saturation_32 (s : Nat)
    (hs : s <= 8 ∨ s = 16 ∨ s = 32)
    (h : 20*32 <= 384 + 4*32 + 12*s) : s = 16 ∨ s = 32 := by omega

theorem all_y_two_impossible (m : Nat) (hm : 32 <= m)
    (h : 26*m <= 676 + 4*(m-1)) : False := by omega

theorem saturated_factor_magnitudes : ∀ x y : Fin 9,
    x.val % 2 = 0 → y.val % 4 = 2 → x.val*y.val = 8 →
    x.val = 4 ∧ y.val = 2 := by decide

theorem unsaturated_factor_magnitudes : ∀ x y : Fin 9,
    x.val % 2 = 0 → y.val % 4 = 2 → x.val*y.val = 4 →
    x.val = 2 ∧ y.val = 2 := by decide

theorem two_mass_split : ∀ p : Fin 9,
    0 < p.val → p.val < 8 → (2*p.val) % 4 = 0 →
    p.val = 2 ∨ p.val = 4 ∨ p.val = 6 := by decide

theorem terminal_x_energy : 20*20 + 15*16 = 32*20 := by decide
theorem terminal_y_energy : 26*26 + 15*4 = 16*46 := by decide

#print axioms no_large_saturation_quotient
#print axioms saturation_64
#print axioms saturation_32
#print axioms all_y_two_impossible
#print axioms saturated_factor_magnitudes
#print axioms unsaturated_factor_magnitudes
#print axioms two_mass_split
#print axioms terminal_x_energy
#print axioms terminal_y_energy
