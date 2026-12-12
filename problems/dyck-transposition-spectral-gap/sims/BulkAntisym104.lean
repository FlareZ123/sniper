import Std

theorem bulk_resolvent_margin (g R : Nat) (hg : R <= g) :
    28 * (g * R) + 20 * (R * R) <= 49 * (g * R) := by
  have h : R * R <= g * R := Nat.mul_le_mul_right R hg
  omega

theorem bulk_potential (a r k q H : Nat) (ha : k + 1 <= a)
    (hr : 1 <= r) (hk : 1 <= k) (hH : H + 1 = q + k) :
    2 + (r - 1) + (a - k - 1) + H = a + r - 1 + q := by
  omega

theorem positive_scaled_margin (R : Nat) (hR : 0 < R) : 0 < 2 * R := by omega

#print axioms bulk_resolvent_margin
#print axioms bulk_potential
#print axioms positive_scaled_margin
