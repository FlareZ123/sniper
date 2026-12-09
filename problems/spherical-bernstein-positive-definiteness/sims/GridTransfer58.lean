import Std

namespace GridTransfer58

-- A rational finite analogue of the paired endpoint transfer. The analytic
-- argument supplies the quadrature errors, the transfer mass and the gap.
theorem transfer_coefficient (h lam2 err mass gap : Rat)
    (hh : 0 ≤ h) (hl : 0 ≤ lam2) (hm : 0 ≤ mass) (hg : 0 ≤ gap)
    (he : -(2 * mass * gap) ≤ err) :
    0 ≤ lam2 * h * (err + 2 * mass * gap) := by
  apply Rat.mul_nonneg (Rat.mul_nonneg hl hh)
  grind

-- If the transfer has a strictly positive residual budget it gives strict
-- positivity at each degree with nonzero multiplier.
theorem transfer_strict (h lam2 err mass gap : Rat)
    (hh : 0 < h) (hl : 0 < lam2) (he : -(2 * mass * gap) < err) :
    0 < lam2 * h * (err + 2 * mass * gap) := by
  apply Rat.mul_pos (Rat.mul_pos hl hh)
  grind

-- The two mass transfers preserve normalization exactly.
theorem paired_mass (wn wp wm w0 mp mm : Rat) :
    (wn - mp) + (wp + mp) + (wm - mm) + (w0 + mm) =
      wn + wp + wm + w0 := by grind

-- The transferred integrand stays positive if at most half is removed.
theorem half_transfer (v u : Rat) (hv : 0 ≤ v) (hu : 0 ≤ u)
    (h : 2 * u ≤ v) : 0 ≤ v-u ∧ v/2 ≤ v-u ∧ v+u ≤ 3*(v-u) := by
  grind

-- Relative derivative bound after subtracting a dominated positive term.
theorem derivative_after_transfer (v u dv du D : Rat)
    (hv : 0 ≤ v) (hu : 0 ≤ u) (hD : 0 ≤ D)
    (hhalf : 2*u ≤ v) (hv1 : dv ≤ D*v) (hv2 : -D*v ≤ dv)
    (hu1 : du ≤ D*u) (hu2 : -D*u ≤ du) :
    -(3*D*(v-u)) ≤ dv-du ∧ dv-du ≤ 3*D*(v-u) := by
  have h : v+u ≤ 3*(v-u) := (half_transfer v u hv hu hhalf).2.2
  have hmul := Rat.mul_le_mul_of_nonneg_left h hD
  grind

-- Given two endpoint lower bounds, factors bounded by p and 1-p
-- after division by those lower bounds can be subtracted together.
-- This is written without division, avoiding a hidden zero-denominator case.
theorem endpoint_subtraction (w wplus wminus aplus aminus p : Rat)
    (hwp : 0 ≤ wplus) (hwm : 0 ≤ wminus)
    (hp : 0 ≤ p) (hp1 : p ≤ 1)
    (hplus : aplus*wplus ≤ p*w)
    (hminus : aminus*wminus ≤ (1-p)*w) :
    0 ≤ w-aplus*wplus-aminus*wminus := by grind

-- All input coefficients of a polynomial in the correct parity can be
-- repaired with an explicitly positive mixture; wrong parity is separate.
theorem margin_repair (e m a b : Rat) (he : 0 ≤ e) (he1 : e ≤ 1)
    (hm : 0 ≤ m) (ha : -e*m ≤ a) (hb : m ≤ b) :
    e*e*m ≤ (1-e)*a + e*b := by
  have h1 := Rat.mul_le_mul_of_nonneg_left ha (show 0 ≤ 1-e by grind)
  have h2 := Rat.mul_le_mul_of_nonneg_left hb he
  grind

-- Rational inequalities underlying the improved parity repair.
theorem parity_envelope (t p : Rat) (ht : 0 ≤ t) (ht1 : t ≤ 1)
    (hp : -1 ≤ p) (hp1 : p ≤ 1) :
    0 ≤ t*(1+p)/2 ∧
    1-p ≤ 2*(1-t*(1+p)/2) ∧
    1-t*t*p ≤ 4*(1-t*(1+p)/2) := by
  have hpos := Rat.mul_nonneg ht (show 0 ≤ 1+p by grind)
  have ht2 := Rat.mul_nonneg (show 0 ≤ 1-t by grind) (show 0 ≤ 1+p by grind)
  have h := Rat.mul_nonneg (show 0 ≤ 1-t by grind) (show 0 ≤ 1-t*p by
    have htp := Rat.mul_le_mul_of_nonneg_left hp1 ht
    grind)
  grind

#print axioms transfer_coefficient
#print axioms transfer_strict
#print axioms paired_mass
#print axioms half_transfer
#print axioms derivative_after_transfer
#print axioms endpoint_subtraction
#print axioms margin_repair
#print axioms parity_envelope
end GridTransfer58
