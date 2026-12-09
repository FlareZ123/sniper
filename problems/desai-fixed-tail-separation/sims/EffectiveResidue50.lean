import Std
namespace EffectiveResidue50

-- A strict affine inequality at both endpoints holds throughout the interval.
theorem affinePositive (a b z z0 : Rat) (hz : 0 ≤ z) (hz0 : z ≤ z0)
    (ha : 0 < a) (hend : 0 < a + b*z0) : 0 < a + b*z := by
  by_cases hb : 0 ≤ b
  · have h := Rat.mul_nonneg hb hz
    grind
  · have hb' : 0 ≤ -b := by grind
    have h := Rat.mul_le_mul_of_nonneg_left hz0 hb'
    grind

-- A collision has |b(1+u z) - K - (j+1)x| <= E z,
-- with (j+1)x >= 0 and mass upper bound R-(O+j b)z.
-- Express it using t=(j+1)x and the two cleared inequalities.
theorem finiteGate (b k e u j r o z t : Rat)
    (hl : k + t - e*z ≤ b*(1+u*z))
    (hh : b*(1+u*z) ≤ k+t+e*z)
    (ht : 0 ≤ t) (hm : t ≤ r-(o+j*b)*z) :
    k-e*z ≤ b*(1+u*z) ∧
    b*(1+(u+j)*z) ≤ k+r+(e-o)*z := by
  constructor <;> grind

-- Any rational offset below the nearest forbidden lattice point is excluded.
theorem excludeLower (b bm k e u z z0 : Rat)
    (hz : 0 ≤ z) (hz0 : z ≤ z0)
    (hfactor : 0 ≤ 1+u*z)
    (hbm : b ≤ bm) (h0 : bm < k)
    (h1 : bm*(1+u*z0) < k-e*z0)
    (hgate : k-e*z ≤ b*(1+u*z)) : False := by
  have ha : 0 < k-bm := by grind
  have hb : 0 < k-bm+(-e-bm*u)*z0 := by grind
  have hc := affinePositive (k-bm) (-e-bm*u) z z0 hz hz0 ha hb
  have hd := Rat.mul_le_mul_of_nonneg_right hbm hfactor
  grind

theorem excludeUpper (b bp k e u j r o z z0 : Rat)
    (hz : 0 ≤ z) (hz0 : z ≤ z0)
    (hfactor : 0 ≤ 1+(u+j)*z)
    (hbp : bp ≤ b) (h0 : k+r < bp)
    (h1 : k+r+(e-o)*z0 < bp*(1+(u+j)*z0))
    (hgate : b*(1+(u+j)*z) ≤ k+r+(e-o)*z) : False := by
  have ha : 0 < bp-k-r := by grind
  have hb : 0 < bp-k-r+(bp*(u+j)-e+o)*z0 := by grind
  have hc := affinePositive (bp-k-r) (bp*(u+j)-e+o) z z0 hz hz0 ha hb
  have hd := Rat.mul_le_mul_of_nonneg_right hbp hfactor
  grind

end EffectiveResidue50
#print axioms EffectiveResidue50.affinePositive
#print axioms EffectiveResidue50.finiteGate
#print axioms EffectiveResidue50.excludeLower
#print axioms EffectiveResidue50.excludeUpper
