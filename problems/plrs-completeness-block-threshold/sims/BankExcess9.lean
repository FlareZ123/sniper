import Std

namespace BankExcess9

-- Fraction-free algebra for the new first-negative residual bound.
-- u=2^m, v=2^a; gnum/gden is the dyadic margin.
theorem linearExcess (a m M B delta T D u v gnum gden s : Int)
    (ha : 0 ≤ a) (_hm : 0 ≤ m) (_hM : 0 ≤ M) (hB : 0 ≤ B)
    (hd : 0 ≤ delta) (_hT : 0 ≤ T) (hu : 0 ≤ u) (hv : 0 ≤ v)
    (hgn : 0 ≤ gnum) (hgd : 0 < gden)
    (h1 : 2*v*T ≥ u*D) (h2 : 2*D ≥ a^2)
    (h3 : 2*v*gnum ≥ a^2*gden)
    (h4 : delta*T*gnum ≤ gden*(a+2)*s*B)
    (h5 : s ≤ 2*m*M) :
    a^4*delta*u ≤ 16*v^2*m*(a+2)*M*B := by
  have p1 := Int.mul_le_mul_of_nonneg_left h2 hu
  have p2 : 0 ≤ 2*v*gnum := Int.mul_nonneg (Int.mul_nonneg (by decide) hv) hgn
  have p3 : u*a^2 ≤ 4*v*T := by grind
  have p4 := Int.mul_le_mul_of_nonneg_right p3 p2
  have p5 := Int.mul_le_mul_of_nonneg_left h3 (show 0 ≤ u*a^2 from Int.mul_nonneg hu (Int.pow_nonneg ha))
  have p6 : u*a^4*gden ≤ 8*v^2*T*gnum := by grind
  have p7 := Int.mul_le_mul_of_nonneg_right p6 hd
  have p8 := Int.mul_le_mul_of_nonneg_left h4 (show 0 ≤ 8*v^2 from Int.mul_nonneg (by decide) (Int.pow_nonneg hv))
  have p9 := Int.mul_le_mul_of_nonneg_right h5 (show 0 ≤ 8*v^2*gden*(a+2)*B from Int.mul_nonneg (Int.mul_nonneg (Int.mul_nonneg (Int.mul_nonneg (by decide) (Int.pow_nonneg hv)) (Int.le_of_lt hgd)) (by omega)) hB)
  have p10 : (a^4*delta*u)*gden ≤ (16*v^2*m*(a+2)*M*B)*gden := by grind
  exact Int.le_of_mul_le_mul_right p10 hgd

-- A late-mass localization implication (cross-multiplied).
theorem lateMass (M early lower R p : Int)
    (_hM : 0 ≤ M) (hl : lower ≤ M) (he : early ≤ R)
    (hp : 0 ≤ p) (h : p*R ≤ lower) : p*early ≤ M := by
  exact Int.le_trans (Int.mul_le_mul_of_nonneg_left he hp) (Int.le_trans h hl)

end BankExcess9

#print axioms BankExcess9.linearExcess
#print axioms BankExcess9.lateMass
