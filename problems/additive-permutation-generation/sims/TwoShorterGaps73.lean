import Lean

namespace TwoShorterGaps73

-- The all-abelian graph and plateau proof is analytic; these are the scalar bounds.
theorem parameters (t q r s D : Int)
    (hq : 1 <= q) (ht : 8*q+6 <= 3*t) (ht' : 2*q+5 <= t)
    (hr : r = 3*t-q) (hs : s = r-q)
    (hD : D = min (t+1) (2*t-4*q-1)) :
    2*t+2 <= s ∧ 2*t > 5*q+1 ∧ 3*t > 5*q+4 ∧
    2*D > t+2 ∧ t+6 <= 4*t-8*q ∧ D+1 <= 2*t-4*q ∧
    3*t < 2*s-1 := by omega

theorem short_halves (t q r a b : Int)
    (hq : 1 <= q) (ht' : 2*q+5 <= t) (hr : r = 3*t-q)
    (ha : r-1-2*t <= a) (hb : r-1-t <= b) :
    0 < a ∧ t < b ∧ 2*t+2 < a+b ∧ 2*(q+2) < b := by omega

theorem short_far (t q r d N : Int)
    (hq : 1 <= q) (ht : 8*q+6 <= 3*t) (hr : r = 3*t-q)
    (hd : 1 <= d ∧ d <= 2) (hnear : 3*r+2-d <= 2*N)
    (hbad : N <= 3*t+q+2) : False := by omega

theorem core_neighbor (t q r d x : Int)
    (hq : 1 <= q) (ht' : 2*q+5 <= t) (hr : r = 3*t-q)
    (hd : 1 <= d ∧ d <= t+1)
    (hx : -r+q <= x ∧ x+d <= r-q) :
    3*t+1 <= 2*r+1-d-max 0 (-x-d)-max 0 x := by omega

theorem enough_good (t q r d k g : Int)
    (hr : r = 3*t-q) (hdk : d+k <= 2*t-4*q)
    (hg : 2*r+1-d-2*t-2*q-k <= g) : 2*t < g := by omega

theorem short_exclude_outer (t q r d k N : Int)
    (hq : 1 <= q) (ht : 8*q+6 <= 3*t) (hr : r = 3*t-q)
    (hdk : d+k <= t+2) (hnear : 2*r+2-q-d <= N)
    (hbad : N <= 3*t+2*q+k) : False := by omega

theorem refined_far (t q r d k N : Int)
    (hq : 1 <= q) (ht : 8*q+6 <= 3*t) (hr : r = 3*t-q)
    (hdk : d+2*k <= t+3) (hnear : 3*r+2-d <= 2*N)
    (hbad : N <= 3*t+q+k) : False := by omega

theorem shorter_exclude_outer (t q r d N : Int)
    (hq : 1 <= q) (ht : 8*q+6 <= 3*t) (hr : r = 3*t-q)
    (hd : d <= t+1) (hnear : 2*r+2-q-d <= N)
    (hbad : N <= 3*t+2*q+1) : False := by omega

-- U=2*x+d > d is the positive orientation; reflection covers the negative one.
theorem shorter_localize (t q r d U N : Int)
    (hr : r = 3*t-q) (hraw : 2*N = 4*r+2-d-U)
    (hbad : N <= 3*t+q+1) : 2*(3*t-3*q-d) <= U-d := by omega

theorem plateau_budget (t q s d e L h j : Int)
    (hq : 1 <= q) (ht : 8*q+6 <= 3*t) (ht' : 2*q+5 <= t)
    (hs : s = 3*t-2*q)
    (hd : 2*t-4*q <= d ∧ d <= t+1)
    (he : 2*t-4*q <= e ∧ e <= t+1)
    (hL : L = 3*t-3*q-d) (hh : h = t-d+1) (hj : j = t-e+1) :
    0 <= h ∧ 0 <= j ∧ h+j < L+1 ∧ 0 < L ∧ L <= s := by omega

theorem combined_reach (t q d e L M h j R : Int)
    (hq : 1 <= q) (ht : 8*q+6 <= 3*t)
    (he : 2*t-4*q <= e ∧ e <= t+1)
    (hL : L = 3*t-3*q-d) (hR : R = 3*t-3*q-e)
    (hh : h = t-d+1) (hj : j = t-e+1) (hM : M = L+R-h-j) :
    M = 4*t-6*q-2 ∧ t+1+j <= M := by omega

theorem longest_negative (t d M a b h j : Int)
    (hd : b-a = d) (ha : a < -M) (hM : t+1+j <= M)
    (hh : h = t-d+1) : b < -(h+j) := by omega

theorem mixed_pair_full (s L R H z : Int)
    (hL : H <= L ∧ L <= s) (hR : H <= R ∧ R <= s)
    (hH : 0 <= H) (hz : -s <= z ∧ z <= s) :
    H+1 <= min (s+L+1) (min (s+R+1) (min (z+s+R+1) (s+L-z+1))) := by omega

theorem same_pair_extended (s L R H z : Int)
    (hL : H <= L ∧ L <= s) (hR : H <= R ∧ R <= s)
    (hH : 0 <= H) (hz : -s <= z ∧ z <= L+R-H) :
    H+1 <= min (s+L+1) (min (s+R+1) (min (z+2*s+1) (L+R-z+1))) := by omega

theorem final_mixed_pair (s L H z : Int)
    (hL : 0 <= L ∧ L <= s) (hH : 0 <= H ∧ H <= s)
    (hz : -s <= z ∧ z <= 0) :
    H+1 <= min (s+L+1) (min (s+H+1) (min (z+s+H+1) (s+L-z+1))) := by omega

theorem core_expand (t q r s s1 s2 : Int)
    (hq : 1 <= q) (ht : 8*q+6 <= 3*t) (ht' : 2*q+5 <= t)
    (hr : r = 3*t-q) (hs : s = r-q)
    (hs1 : s1 = min r (2*s-2*t))
    (hs2 : s2 = min r (2*s1-2*t)) :
    s < s1 ∧ s1 <= r ∧ s2 = r := by omega

theorem expansion_pair (s t a : Int)
    (ha : -(2*s-2*t) <= a ∧ a <= 2*s-2*t) :
    2*t < 2*s+1-max a (-a) := by omega

#print axioms parameters
#print axioms short_halves
#print axioms short_far
#print axioms core_neighbor
#print axioms enough_good
#print axioms short_exclude_outer
#print axioms refined_far
#print axioms shorter_exclude_outer
#print axioms shorter_localize
#print axioms plateau_budget
#print axioms combined_reach
#print axioms longest_negative
#print axioms mixed_pair_full
#print axioms same_pair_extended
#print axioms final_mixed_pair
#print axioms core_expand
#print axioms expansion_pair
end TwoShorterGaps73
