import Std

namespace IsotropicFlex62

theorem pivot_budget (e r rho total : Nat)
    (hp : e + 2 * rho <= total) (hr : r <= rho)
    (ht : total <= 2 * r + 1) : e <= 1 := by omega

theorem cross_jump_excludes (e r rho total : Nat)
    (hp : e + 2 * rho <= total) (hr : r + 1 <= rho)
    (ht : total <= 2 * r + 1) : False := by omega

theorem restricted_rank_two (k ell w z : Nat)
    (hk : 2 * ell + 2 <= k) (hw : w + ell = k)
    (hz : 2 * w <= k + z) : 2 <= z := by omega

theorem schur_rank_excludes (e r rho q residual total : Nat)
    (hr : r <= rho) (hq : 2 <= q) (hl : q <= residual + e)
    (ht : e + 2 * rho + residual <= total)
    (hb : total <= 2 * r + 1) : False := by omega

theorem independent_shore_two (N e : Nat) (hN : 3 <= N)
    (he : e <= 1) : 2 <= N - e := by omega

#print axioms pivot_budget
#print axioms cross_jump_excludes
#print axioms restricted_rank_two
#print axioms schur_rank_excludes
#print axioms independent_shore_two
end IsotropicFlex62
