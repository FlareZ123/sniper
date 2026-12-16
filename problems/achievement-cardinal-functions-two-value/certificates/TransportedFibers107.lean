import Std

namespace TransportedFibers107

-- The numerical conclusion of the saturation/Baire argument.  The analytic
-- construction supplies the generic outside bound and a full count at least s.
theorem saturation_bound (K s c0 c outside : Nat)
    (hmax : c + outside <= K) (hmin : s <= c0 + outside) :
    c <= c0 + (K - s) := by omega

theorem narrow_no_jump (k K c0 c outside : Nat)
    (hband : K + 1 < 2 * k) (hmax : c + outside <= K)
    (hmin : k <= c0 + outside) (hjump : c0 + k - 1 <= c)
    (hk : 2 <= k) : False := by omega

theorem high_singletons (k K d m total : Nat)
    (hK : K = k + d) (hm : d + 2 <= m)
    (hdup : k + m - 1 <= total) (hmax : total <= K) : False := by omega

theorem high_promotion (k d r occupied : Nat)
    (hk : d + 2 <= k) (hr : r = d + 1)
    (hocc : r < occupied) : d + 2 <= occupied := by omega

theorem stable_low_count (k K d r occupied total duplicate : Nat)
    (hK : K = k + d) (hr : r = d) (hocc : r < occupied)
    (hdup : k <= duplicate) (hcount : duplicate + occupied - 1 <= total)
    (hmax : total <= K) : occupied = d + 1 ∧ total = K ∧ duplicate = k := by omega

theorem noncommute_frontier (q d mi mj mj' : Nat)
    (hcover : q <= mi + mj + mj') (hi : mi <= d)
    (hj : mj <= d) (hj' : mj' <= d) : q <= 3 * d := by omega

theorem noncommute_equality (q d mi mj mj' : Nat)
    (hq : q = 3 * d) (hcover : q <= mi + mj + mj')
    (hi : mi <= d) (hj : mj <= d) (hj' : mj' <= d) :
    mi = d ∧ mj = d ∧ mj' = d := by omega

#print axioms saturation_bound
#print axioms narrow_no_jump
#print axioms high_singletons
#print axioms high_promotion
#print axioms stable_low_count
#print axioms noncommute_frontier
#print axioms noncommute_equality
end TransportedFibers107
