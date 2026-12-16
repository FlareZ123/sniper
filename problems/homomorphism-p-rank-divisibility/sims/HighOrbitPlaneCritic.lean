import Std

/-! Finite and scalar checks for the high-orbit deep-plane reduction.
The group-theoretic proof and inherited envelopes are analytic. -/
namespace HighOrbitPlaneCritic

abbrev F := Fin 3

-- A cyclic skew form on three orbit vectors kills their norm.
theorem cyclic_norm_radical (a : F) :
    0 + a + (-a) = 0 ∧ (-a) + 0 + a = 0 ∧ a + (-a) + 0 = 0 := by
  decide +revert

-- Moving the first orbit root across the other two changes the
-- central coordinate by zero, including for central-cube nonroots.
theorem cyclic_product_fixed (a : F) : a + (-a) = 0 := by
  decide +revert

-- The two fixed norm vectors cannot meet a radical if the cross
-- norm pairing is nonzero: pair the linear combination with x and g.
theorem norm_pairing_detects (a b c : F) (hc : c ≠ 0)
    (hx : b * c = 0) (hg : a * c = 0) : a = 0 ∧ b = 0 := by
  decide +revert

-- I^2 of a regular three-cycle sends every basis element to its norm.
theorem regular_shift_norm (a b c : F) :
    let x := c - a
    let y := a - b
    let z := b - c
    z - x = a+b+c ∧ x-y = a+b+c ∧ y-z = a+b+c := by
  decide +revert

-- Incidence: 4 maximizing roots require 9 nonroots, and the other
-- low roots have weight at most one third of the even maximum.
theorem low_only_bound (m l n N : Nat)
    (hpart : m+l+n = N) (hinc : 4*m ≤ 9*n) :
    13*(3*m+l) ≤ 27*N := by omega

-- N/3 comes from the smaller subgroup; at most 9/13 of the remaining
-- 2N/3 outside it contributes.  Everything is integer-scaled.
theorem split_bound (total inside outside : Nat)
    (hi : 3*inside ≤ total) (ho : 39*outside ≤ 18*total) :
    39*(inside+outside) ≤ 31*total := by omega

theorem strict_margin (total : Nat) (ht : 0 < total) :
    31*total < 39*total := by omega

#print axioms cyclic_norm_radical
#print axioms cyclic_product_fixed
#print axioms norm_pairing_detects
#print axioms regular_shift_norm
#print axioms low_only_bound
#print axioms split_bound
#print axioms strict_margin
end HighOrbitPlaneCritic
