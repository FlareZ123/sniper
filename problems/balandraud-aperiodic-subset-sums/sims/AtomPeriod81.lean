import Mathlib

/-!
Review B formalization of the numerical atom-period contradiction.

The set-theoretic Kneser input is deliberately exposed as a hypothesis:
if H is a period of T + A, then
  |T + A| >= |T + H| + |A + H| - |H|.
Writing e for the number of nonzero H-cosets met by A gives
  kappa_2(A) >= e * |H|.
The signed-envelope estimate e * |H| > |A| + 1 contradicts the atom
upper bound kappa_2(A) <= |A| + 1. This file checks the arithmetic
deduction, not the set-theoretic Kneser theorem or the derivation of the
signed-envelope estimate.
-/

namespace BGGHReviewB

theorem kneser_atom_lower_bound
    {t tH tA kappa e h : Nat}
    (hTH : tH >= t)
    (hKneser : tA >= tH + e * h)
    (hDef : kappa = tA - t) :
    kappa >= e * h := by
  omega

theorem proper_period_atom_contradiction
    {a e h kappa : Nat}
    (hEnvelope : e * h > a + 1)
    (hKneser : kappa >= e * h)
    (hAtom : kappa <= a + 1) :
    False := by
  omega

theorem full_period_atom_contradiction
    {m a t kappa : Nat}
    (hT : t <= 4)
    (hSize : m >= a + 6)
    (hDef : kappa = m - t)
    (hAtom : kappa <= a + 1) :
    False := by
  omega


/-- The same cap also excludes order-7 directions. -/
theorem order_seven_direction_excluded
    {k : Nat} (hk : k >= 13) :
    2 * ceilDiv (k - 3) 4 >= 6 := by
  unfold ceilDiv
  omega

end BGGHReviewB
