import Std

namespace Collision95

-- At a double zero of H_d, q = H_(d-1)' != 0,
-- ell = q'/q, ellPrime = (q'/q)'. These are the normalized jets.
-- The sign identity, after clearing denominators t, is field-independent.
theorem collision_identity (t a ell ellPrime : Rat)
    (h : t * ell = a - 1) :
    t * (ellPrime + ell * ell) + (2-a)*ell = t*ellPrime + ell := by
  grind

theorem collision_negative (t a ell ellPrime : Rat)
    (ht : 0 < t) (ha : a < 1) (hl : ellPrime <= 0)
    (h : t * ell = a - 1) :
    t * (ellPrime + ell * ell) + (2-a)*ell < 0 := by
  rw [collision_identity t a ell ellPrime h]
  have he : ell < 0 := by
    apply (Rat.mul_neg_iff_of_pos_left ht).mp
    grind
  have hp : t * ellPrime <= 0 := by
    have hh := Rat.mul_le_mul_of_nonneg_left hl (Rat.le_of_lt ht)
    simpa using hh
  grind

-- Both normalized parameter derivative and curvature are negative.
theorem parameter_direction (d t a ell ellPrime w : Rat)
    (hd : 0 < d) (ht : 0 < t) (ha0 : 0 < a) (ha1 : a < 1)
    (hl : ellPrime <= 0) (h : t*ell = a-1) (hw : a*w = t) :
    (-d*w) * (t*(ellPrime+ell*ell)+(2-a)*ell) > 0 := by
  have hc := collision_negative t a ell ellPrime ht ha1 hl h
  have hwpos : 0 < w := by
    apply (Rat.mul_pos_iff_of_pos_left ha0).mp
    grind
  have hparam : -d*w < 0 := by
    have hh := Rat.mul_pos hd hwpos
    grind
  have hp1 : 0 < -(-d*w) := by grind
  have hp2 : 0 < -(t*(ellPrime+ell*ell)+(2-a)*ell) := by grind
  have hprod := Rat.mul_pos hp1 hp2
  grind

#print axioms collision_identity
#print axioms collision_negative
#print axioms parameter_direction
end Collision95
