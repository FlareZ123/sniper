import Std

namespace BeattyRank118

-- A sign flip in a maximizing quadratic sign vector forces a coordinate margin.
theorem sign_flip (energy flipped rho signedCoord : Rat)
    (hflip : flipped = energy - 4*signedCoord + 4*rho)
    (hmax : flipped ≤ energy) : rho ≤ signedCoord := by grind

-- Scale all signed magnitudes into a symmetric missed interval.
theorem symmetric_margin (rho B a t : Rat)
    (ht : 0 ≤ t) (ha : rho ≤ a) (hb : a ≤ B)
    (hscale : t*(rho+B)=1) : t*rho ≤ t*a ∧ t*a ≤ 1-t*rho := by
  have h₁ := Rat.mul_le_mul_of_nonneg_left ha ht
  have h₂ := Rat.mul_le_mul_of_nonneg_left hb ht
  grind

-- Cross-multiplied rank inequality derived from the projection norm bound.
theorem rank_chart (alpha rho B s d r : Rat)
    (ha : 1 ≤ alpha) (hrho : 0 < rho) (hd : 0 < d)
    (hB : 0 ≤ B) (hdiag : rho*d=r) (hnorm : B*B=rho*s)
    (hcut : (alpha-1)*rho ≤ B) : (alpha-1)*(alpha-1)*r ≤ d*s := by
  have hx : 0 ≤ (alpha-1)*rho := Rat.mul_nonneg (by grind) (by grind)
  have h₁ := Rat.mul_le_mul_of_nonneg_left hcut hx
  have h₂ := Rat.mul_le_mul_of_nonneg_right hcut hB
  have hs : ((alpha-1)*rho)*((alpha-1)*rho) ≤ B*B := by grind
  have h₃ : rho*((alpha-1)*(alpha-1)*r) ≤ rho*(d*s) := by
    have := Rat.mul_le_mul_of_nonneg_right hs (show 0 ≤ d by grind)
    grind
  by_cases h : (alpha-1)*(alpha-1)*r ≤ d*s
  · exact h
  · have hlt : d*s < (alpha-1)*(alpha-1)*r := by grind
    have := Rat.mul_lt_mul_of_pos_left hlt hrho
    grind

-- When a nonzero modular residue starts at distance >= 1/p, the
-- projected correction has magnitude <= B*delta, leaving margin delta.
theorem corrected_margin (base shift B delta invp : Rat)
    (hbase : invp ≤ base) (hshift : shift ≤ B*delta)
    (hscale : (B+1)*delta=invp) : delta ≤ base-shift := by grind

-- Integer prime-power cyclotomic costs can be added inside one factor.
theorem product_ge_sum (a b : Nat) (ha : 2 ≤ a) (hb : 2 ≤ b) : a+b ≤ a*b := by
  have h₁ : a = 2+(a-2) := by omega
  have h₂ : b = 2+(b-2) := by omega
  conv => lhs; rw [h₁, h₂]
  conv => rhs; rw [h₁, h₂]
  simp only [Nat.add_mul, Nat.mul_add]
  omega

#print axioms sign_flip
#print axioms symmetric_margin
#print axioms rank_chart
#print axioms corrected_margin
#print axioms product_ge_sum
end BeattyRank118
