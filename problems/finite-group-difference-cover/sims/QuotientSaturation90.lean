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


theorem saturated_outside_annihilator : ∀ x y : Fin 9,
    x.val % 2 = 0 → y.val % 4 = 0 → x.val*y.val = 8 →
    x.val = 2 ∧ y.val = 4 := by decide

theorem terminal_direction_energy : 20*20 + 15*16 + 16*4 = 32*22 := by decide

theorem exactly_one_direction_pair (k : Nat) (h : 20+2*k=22) : k=1 := by omega

def weighted64X : List Nat := [13,14,20,22,24,26,28,31,36,38,40,42,44,47,48,51,52,55,56,59]
def weighted64Y : List (Nat × Nat) := [(0,1),(6,1),(9,1),(12,2),(17,1),(21,2),(24,2),(28,1),(30,1),(33,1),(39,2),(42,2),(44,1),(45,1),(49,2),(55,2),(56,2),(61,1)]
def yAt (i : Nat) : Nat := (weighted64Y.filter (fun p => p.1 == i)).foldl (fun s p => s+p.2) 0
def convAt (i : Nat) : Nat := weighted64X.foldl (fun s j => s + yAt (Nat.xor i j)) 0
set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem weighted64_witness : weighted64X.length=20 ∧
    (weighted64Y.map Prod.snd).sum=26 ∧
    (∀ i : Fin 64, convAt i.val = if i.val < 4 then 10 else 8) := by decide

#print axioms saturated_outside_annihilator
#print axioms terminal_direction_energy
#print axioms exactly_one_direction_pair
#print axioms weighted64_witness
