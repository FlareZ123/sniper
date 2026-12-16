import Lean

namespace DirectionGap10

-- A direction plane with a double slice has at least four double slices.
theorem assigned_plane_min (T A : Nat) (h1 : 21 <= T) (h2 : T <= 17 + A) : 4 <= A := by omega

-- Two distinct assigned planes account for at least eight doubled directions.
theorem at_most_two (E a b c : Nat) (hE : E <= 11)
    (ha : 4 <= a) (hb : 4 <= b) (hc : 4 <= c) (hs : a + b + c <= E) : False := by omega

theorem two_family_sizes (E a b : Nat) (ha : 4 <= a) (hb : 4 <= b)
    (hE : E <= 11) (hs : a + b = E) : a <= 7 ∧ b <= 7 := by omega

-- Slice numbers when all doubled directions are assigned to a single plane.
theorem slice_profile (E b L H : Nat) (h1 : E + L + H = 17)
    (h2 : 2*E + L = 21+b) : 2*E + L = 21+b ∧ H + b = E-4 := by omega

theorem final_ten (b L H : Nat) (hb : 6 <= b) (hs : 10 + L + H = 17)
    (ht : 20+L = 21+b) : b = 6 ∧ L = 7 ∧ H = 0 := by omega

theorem final_eleven (b L H : Nat) (hb : 6 <= b) (hs : 11 + L + H = 17)
    (ht : 22+L = 21+b) : (b=6 ∧ L=5 ∧ H=1) ∨ (b=7 ∧ L=6 ∧ H=0) := by omega

-- In the b=1, E=11 exceptional heavy-only case the uniform residue 2
-- is incompatible with the pointwise integer Radon identity.
theorem heavy_radon (w : Int) : 18*2 ≠ 34+17*w := by omega

-- Negative locations in a mass-17 signed residual with at most seven
-- negative units and >=10 balanced directions cannot have weight <=-2.
theorem no_double_negative (D n r : Nat) (hD : 10 <= D)
    (hn : n <= 7) (hr : 2 <= r) (h : D*(1+r) <= 17+n) : False := by
  have h' : 10 * 3 <= D * (1+r) := Nat.mul_le_mul hD (by omega)
  omega

-- An incidence deficit formula for n distinct unit negatives.
theorem deficit_six_ten (K : Nat) (h : 120+2*K <= 6*23) : K <= 9 := by omega
theorem deficit_six_eleven (K : Nat) (h : 132+2*K <= 6*23) : K <= 3 := by omega

#print axioms assigned_plane_min
#print axioms at_most_two
#print axioms two_family_sizes
#print axioms slice_profile
#print axioms final_ten
#print axioms final_eleven
#print axioms heavy_radon
#print axioms no_double_negative
#print axioms deficit_six_ten
#print axioms deficit_six_eleven
end DirectionGap10
