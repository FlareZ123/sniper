import Lean

namespace LongGapResilience73

-- Scalar certificate; the finite-set and universal-group arguments are analytic.
theorem sign_half_budgets (t q r a b : Int)
    (hq : 1 <= q) (ht : 3*q+1 <= t) (ht' : 2*q+5 <= t)
    (hr : r = 3*t-q) (ha : r-1-2*t <= a) (hb : r-1-t <= b) :
    0 < a ∧ t < b ∧ 2*t+2 < a+b ∧ 2*(q+2) < b := by omega

theorem outside_count (t q r a o : Int)
    (hr : r = 3*t-q) (ha : r-1-2*t <= a) (h : o+a-1 <= t) :
    o <= q+2 := by omega

theorem small_far (t q r d N : Int)
    (hq : 1 <= q) (ht : 3*q+1 <= t) (hr : r = 3*t-q)
    (hd : 1 <= d ∧ d <= 2) (hnear : 3*r+2-d <= 2*N)
    (hbad : N <= 3*t+q+2) : False := by omega

theorem core_neighbor (t q r d x : Int)
    (hq : 1 <= q) (ht : 3*q+1 <= t) (hr : r = 3*t-q)
    (hd : 1 <= d ∧ d <= t+1)
    (hx : -r+q <= x ∧ x+d <= r-q) :
    3*t+1 <= 2*r+1-d-max 0 (-x-d)-max 0 x := by omega

theorem core_triple (t q s : Int)
    (hq : 1 <= q) (ht : 3*q+1 <= t) (hs : s = 3*t-2*q) :
    3*t < 2*s-1 := by omega

theorem short_cutoff (t q D : Int)
    (hq : 1 <= q) (ht : 3*q+1 <= t) (ht' : 2*q+5 <= t)
    (hD : D = min (t+1) (2*t-4*q-1)) :
    2*D > t+2 ∧ t+6 <= 4*t-8*q ∧ D+1 <= 2*t-4*q := by omega

theorem enough_good (t q r d k g : Int)
    (hr : r = 3*t-q) (hdk : d+k <= 2*t-4*q)
    (hg : 2*r+1-d-2*t-2*q-k <= g) : 2*t < g := by omega

-- Twice-centered coordinate U=2*x+d. Near the outer-strip boundary.
theorem near_outer_raw (r q d x : Int)
    (hq : 1 <= q) (hd : 1 <= d)
    (hx : -(2*q-2+d) <= 2*x+d ∧ 2*x+d <= 2*q-2+d) :
    2*r+2-q-d <= 2*r+1-d-max 0 (-x-d)-max 0 x := by omega

theorem short_exclude_outer (t q r d k N : Int)
    (hq : 1 <= q) (ht : 3*q+1 <= t) (hr : r = 3*t-q)
    (hdk : d+k <= t+2) (hnear : 2*r+2-q-d <= N)
    (hbad : N <= 3*t+2*q+k) : False := by omega

theorem outer_same_sign (r q d U V : Int)
    (hs : (2*q-2+d < U ∧ 2*(r-q+1)-d <= V) ∨
          (U < -(2*q-2+d) ∧ V <= -(2*(r-q+1)-d))) :
    2*r < U+V ∨ U+V < -2*r := by omega

theorem refined_far (t q r d k N : Int)
    (hq : 1 <= q) (ht : 3*q+1 <= t) (hr : r = 3*t-q)
    (hdk : d+2*k <= t+3) (hnear : 3*r+2-d <= 2*N)
    (hbad : N <= 3*t+q+k) : False := by omega

theorem long_exclude_outer (t q r D d N : Int)
    (hq : 1 <= q) (ht : 3*q+1 <= t) (hr : r = 3*t-q)
    (hD : D = 2*t-4*q-1) (hd : d <= t+1)
    (hnear : 2*r+2-q-d <= N) (hbad : N <= 3*t+2*q+d-D) : False := by omega

theorem long_localize (t q r D d U N : Int)
    (hq : 1 <= q) (ht : 3*q+1 <= t) (hr : r = 3*t-q)
    (hD : D = 2*t-4*q-1) (hd : d <= t+1)
    (hfar : 2*q-2+d < U)
    (hraw : 2*N = 4*r+2-d-U) (hbad : N <= 3*t+q+d-D) :
    2*(t-3*q+D-1) <= U-d := by omega

theorem plateau_budget (t q s D L h : Int)
    (hq : 1 <= q) (ht : 3*q+1 <= t) (ht' : 2*q+5 <= t)
    (hs : s = 3*t-2*q) (hD : D = 2*t-4*q-1) (hDt : D <= t)
    (hL : L = t-3*q+D-1) (hh : h = t-D) :
    0 <= h ∧ 2*h < L+1 ∧ 0 < L ∧ L <= s ∧ 2*t+2 <= s := by omega

theorem same_sign_bridge (s t a b : Int)
    (hs : 2*t+2 <= s) (ht : 0 <= t) (hab : a+b <= t+1) :
    2*t < 2*s-(a+b)+1 := by omega

theorem pair_same_plateau (s L z : Int)
    (hL : 0 <= L ∧ L <= s) (hz : -s <= z ∧ z <= 0) :
    L+1 <= min (s+L+1) (min (z+2*s+1) (2*L-z+1)) := by omega

theorem pair_mixed_plateau (s L z : Int)
    (hL : 0 <= L ∧ L <= s) (hz : -s <= z ∧ z <= 0) :
    L+1 <= min (s+L+1) (min (z+s+L+1) (s+L-z+1)) := by omega

theorem full_extension (t q r s a : Int)
    (hq : 1 <= q) (ht : 3*q+1 <= t) (hr : r = 3*t-q) (hs : s = r-q)
    (ha : -r <= a ∧ a <= r) : 2*t < 2*s+1-max a (-a) := by omega

#print axioms sign_half_budgets
#print axioms outside_count
#print axioms small_far
#print axioms core_neighbor
#print axioms core_triple
#print axioms short_cutoff
#print axioms enough_good
#print axioms near_outer_raw
#print axioms short_exclude_outer
#print axioms outer_same_sign
#print axioms refined_far
#print axioms long_exclude_outer
#print axioms long_localize
#print axioms plateau_budget
#print axioms same_sign_bridge
#print axioms pair_same_plateau
#print axioms pair_mixed_plateau
#print axioms full_extension
end LongGapResilience73
