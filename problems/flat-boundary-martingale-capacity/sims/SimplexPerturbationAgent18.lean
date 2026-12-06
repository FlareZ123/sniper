import Std

namespace SimplexPerturbationAgent18

-- All quantities below are dimensionless.  The integer-valued parameters
-- are represented by rationals solely to check the polynomial identities.
theorem affine_deficit (n P c0 d : Rat) (h : c0 * (P - 1) = n) :
    (c0 + d) * P - (n + 1) = c0 - 1 + P * d := by
  grind

theorem anchor_mass_balance (n k p c P S M : Rat)
    (hp : P = k + S) (hn : p + k = n + 1) (hm : M = c * P - n) :
    p * M - c * S + k * (c * (P - 1) - n) = n * (M - 1) := by
  grind

theorem anchor_top_moment (n k h c P S M : Rat)
    (hp : P = k + S) (hh : h + 1 = k) (hm : M = c * P - n) :
    h * M - k * (c * (P - 1) - n) = n - c * S := by
  grind

theorem anchor_top_cap (n k c P S M : Rat)
    (hp : P = k + S) (hm : M = c * P - n) :
    n - c * S + M = k * c := by
  grind

theorem lower_small_moment (n P c c0 d eps dj a : Rat)
    (h : c0 * (P - 1) = n) (hc : c = c0 + d) (ha : a = 1 - eps * dj) :
    c * (P - a) - n = (P - 1) * d + c * eps * dj := by
  grind

theorem anchor_small_deficit (n P c c0 d eps dj a M : Rat)
    (h : c0 * (P - 1) = n) (hc : c = c0 + d) (ha : a = 1 - eps * dj)
    (hm : M = c * P - n) :
    M - c * a = (P - 1) * d + c * eps * dj := by
  grind

theorem top_deficit_moment (n k c P c0 d : Rat)
    (h : c0 * (P - 1) = n) (hc : c = c0 + d) :
    k * (c * (P - 1) - n) = k * (P - 1) * d := by
  grind

theorem two_coordinate_full_support (b : Rat) :
    1 + 12 * (b - 1/2)^2 = (2 * (2 - 3*b))^2 +
      (2 * (2 - 3*b)) * (6*b - 3) * 2 + (6*b - 3)^2 * (4/3) := by
  grind

#print axioms affine_deficit
#print axioms anchor_mass_balance
#print axioms anchor_top_moment
#print axioms anchor_top_cap
#print axioms lower_small_moment
#print axioms anchor_small_deficit
#print axioms top_deficit_moment
#print axioms two_coordinate_full_support
end SimplexPerturbationAgent18
