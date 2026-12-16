import Std

namespace PlanarNewtonian52

-- Algebraic portion of the Fourier-window argument, over exact rationals.
-- Analytic facts (logarithm, cosine, spectral projectors, BMO) remain in the manuscript.
theorem bernoulli (delta : Rat) (hd : 0 ≤ delta) (h1 : delta ≤ 1) (k : Nat) :
    1 - (k : Rat) * delta ≤ (1-delta)^k := by
  induction k with
  | zero => simp [Rat.pow_zero]; grind
  | succ k ih =>
    rw [Rat.pow_succ]
    have hp : 0 ≤ 1-delta := by grind
    have hmul := Rat.mul_le_mul_of_nonneg_right ih hp
    have hs : ((k+1 : Nat) : Rat) = (k : Rat)+1 := by grind
    have hsq := Rat.mul_nonneg hd hd
    have hk : 0 ≤ (k : Rat) := by grind
    have hp2 := Rat.mul_nonneg hk hsq
    grind

theorem radial_window (delta : Rat) (M k : Nat) (hd : 0 ≤ delta) (h1 : delta ≤ 1)
    (_hm : 0 < M) (hk : k ≤ 2*M) (hsmall : 4*(M : Rat)*delta ≤ 1) :
    (1:Rat)/2 ≤ (1-delta)^k := by
  have hb := bernoulli delta hd h1 k
  have hc : (k : Rat) ≤ 2*(M : Rat) := by
    have h := Rat.natCast_le_natCast.mpr hk
    simpa [Rat.natCast_mul] using h
  have hmul := Rat.mul_le_mul_of_nonneg_right hc hd
  grind

theorem band_term (M k : Nat) (rpow c cosv cutoff : Rat) (hm : 0 < M)
    (hk : 0 < k) (hkm : k ≤ 2*M)
    (hr : 1/2 ≤ rpow) (hc : 0 ≤ c) (hcos : 1/2 ≤ cosv) (hf : c ≤ cutoff) :
    c/(8*(M : Rat)) ≤ (rpow*cutoff*cosv)/(k : Rat) := by
  have hmpos : 0 < (M : Rat) := Rat.natCast_pos.mpr hm
  have hkpos : 0 < (k : Rat) := Rat.natCast_pos.mpr hk
  have hkm' : (k : Rat) ≤ 2*(M : Rat) := by
    have h := Rat.natCast_le_natCast.mpr hkm
    simpa [Rat.natCast_mul] using h
  have hprod1 := Rat.mul_le_mul_of_nonneg_right hr (show 0 ≤ cutoff by grind)
  have hprod2 := Rat.mul_le_mul_of_nonneg_left hf (show 0 ≤ (1:Rat)/2 by grind)
  have hprod3 := Rat.mul_le_mul_of_nonneg_right (show c/2 ≤ rpow*cutoff by grind) (show 0 ≤ cosv by grind)
  have hprod4 := Rat.mul_le_mul_of_nonneg_left hcos (show 0 ≤ c/2 by grind)
  have hprod : c/4 ≤ rpow*cutoff*cosv := by grind
  have hi := Rat.inv_pos.mpr (show 0 < 8*(M : Rat) by grind)
  have hdiv : 0 ≤ c/(8*(M : Rat)) := by
    rw [Rat.div_def]
    exact Rat.mul_nonneg hc (Rat.le_of_lt hi)
  have hleft := Rat.mul_le_mul_of_nonneg_left hkm' hdiv
  have hden : 8*(M : Rat) ≠ 0 := by grind
  have hcan := Rat.div_mul_cancel (a := c) hden
  have hcan2 := Rat.div_mul_cancel (a := rpow*cutoff*cosv) (show (k : Rat) ≠ 0 by grind)
  apply Rat.le_of_mul_le_mul_right _ hkpos
  grind

-- The fixed-pole Möbius map identities are stated without division, with
-- the denominator nonzero on the full interval [-1,1].
theorem mobius_den (a u : Rat) (ha : 1 < a) (hu : u ≤ 1) : 0 < a-u := by grind

theorem mobius_plus (a u : Rat) :
    (a-u)+(a*u-1) = (a-1)*(1+u) := by grind

theorem mobius_minus (a u : Rat) :
    (a-u)-(a*u-1) = (a+1)*(1-u) := by grind

theorem mobius_difference (a u v : Rat) :
    (a*u-1)*(a-v)-(a*v-1)*(a-u) = (a*a-1)*(u-v) := by grind

theorem mobius_power_coordinate (a u : Rat) :
    (a*u-1)+a*(a-u) = a*a-1 := by grind

#print axioms bernoulli
#print axioms radial_window
#print axioms band_term
#print axioms mobius_den
#print axioms mobius_plus
#print axioms mobius_minus
#print axioms mobius_difference
#print axioms mobius_power_coordinate

end PlanarNewtonian52
