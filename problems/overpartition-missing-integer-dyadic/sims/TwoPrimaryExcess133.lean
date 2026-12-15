import Std

namespace TwoPrimaryExcess133

/-- For genus rank one, the excess is exactly the odd quotient minus one. -/
theorem rank_one_excess (u : Nat) :
    2 ^ 0 * (u - 1) = u - 1 := by
  simp

/-- In the rank-two, elementary 2-primary layer, only u modulo four matters. -/
theorem rank_two_s0_mod4 (u : Nat) :
    (2 * (u - 1)) % 8 = 2 * ((u - 1) % 4) := by
  omega

/-- Rank two, cyclic 2-part of exact order four: its excess is always 2 mod 8. -/
theorem rank_two_s1 (u : Nat) (hu : u % 2 = 1) :
    (2 * (2 * u - 1)) % 8 = 2 := by
  omega

/-- Rank two, cyclic 2-part of order at least eight: its excess is 6 mod 8. -/
theorem rank_two_sge2 (v u : Nat) (hv : 1 <= v) (hu : 1 <= u) :
    (2 * (4 * v * u - 1)) % 8 = 6 := by
  let x := v * u
  have hx : 1 <= x := by dsimp [x]; exact Nat.mul_pos hv hu
  have h : (2 * (4 * x - 1)) % 8 = 6 := by omega
  simpa [x, Nat.mul_assoc] using h

/-- Rank three with elementary 2-Sylow: the weighted excess vanishes mod 8. -/
theorem rank_three_s0 (u : Nat) (hu : u % 2 = 1) :
    (4 * (u - 1)) % 8 = 0 := by
  omega

/-- Rank three with non-elementary 2-Sylow: the weighted excess is 4 mod 8. -/
theorem rank_three_spos (v u : Nat) (hv : 1 <= v) (hu : 1 <= u) :
    (4 * (2 * v * u - 1)) % 8 = 4 := by
  let x := v * u
  have hx : 1 <= x := by dsimp [x]; exact Nat.mul_pos hv hu
  have h : (4 * (2 * x - 1)) % 8 = 4 := by omega
  simpa [x, Nat.mul_assoc] using h

/-- Genus rank at least four contributes zero to the mod-eight excess. -/
theorem higher_genus_rank_vanishes (omega k : Nat) (homega : 4 <= omega) :
    8 ∣ 2 ^ (omega - 1) * (k - 1) := by
  have hexp : 3 <= omega - 1 := by omega
  obtain ⟨j, hj⟩ := Nat.exists_eq_add_of_le hexp
  refine ⟨2 ^ j * (k - 1), ?_⟩
  rw [hj, Nat.pow_add]
  simp [Nat.mul_assoc]

end TwoPrimaryExcess133

#print axioms TwoPrimaryExcess133.rank_one_excess
#print axioms TwoPrimaryExcess133.rank_two_s0_mod4
#print axioms TwoPrimaryExcess133.rank_two_s1
#print axioms TwoPrimaryExcess133.rank_two_sge2
#print axioms TwoPrimaryExcess133.rank_three_s0
#print axioms TwoPrimaryExcess133.rank_three_spos
#print axioms TwoPrimaryExcess133.higher_genus_rank_vanishes
