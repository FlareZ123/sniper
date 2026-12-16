import Lean

namespace CoreResilience73

-- The arithmetic certificate accompanies a mathematical (finite-set) proof.
-- t is the omission budget, q = 3*t-r is the improved radius deficit.

theorem unit_half_budgets (t q r a b : Int)
    (hq : 1 <= q) (ht : 4*q+2 <= t) (hr : r = 3*t-q)
    (ha : r-2*t <= a) (hb : r-t <= b) :
    0 < a ∧ t < b ∧ 2*t+2 < a+b ∧ 2*(q+1) < b := by omega

theorem unit_outer_count (t q r a o : Int)
    (hr : r = 3*t-q) (ha : r-2*t <= a) (h : o+a-1 <= t) :
    o <= q+1 := by omega

theorem unit_outer_start (t q r x o : Int)
    (hr : r = 3*t-q) (ho : o <= q+1) (h : 2*r-x <= 3*t+o) :
    r-2*q-1 <= x := by omega

theorem unit_outer_no_edge (t q r x y : Int)
    (hq : 1 <= q) (ht : 4*q+2 <= t) (hr : r = 3*t-q)
    (hx : r-2*q-1 <= x) (hy : r-2*q-1 <= y) :
    r < x+y+1 := by omega

theorem isolated_outer_start (t q r x : Int)
    (hr : r = 3*t-q) (h : 2*r-x <= 3*t) : r-q <= x := by omega

theorem enough_good (t q r d k g : Int)
    (ht : 4*q+2 <= t) (hr : r = 3*t-q)
    (hdk : d+k <= t+2) (hg : 2*r+1-d-2*t-2*q-k <= g) :
    2*t < g := by omega

theorem sign_count_two (t q r a b : Int)
    (hr : r = 3*t-q) (ha : r-1-2*t <= a) (h : b+a-1 <= t) :
    b <= q+2 := by omega

theorem far_two (t q r N : Int)
    (hq : 1 <= q) (ht : 4*q+2 <= t) (hr : r = 3*t-q)
    (hnear : 3*r <= 2*N) (hbad : N <= 3*t+q+2) : False := by omega

theorem far_long (t q r d k N : Int)
    (hq : 1 <= q) (ht : 4*q+2 <= t) (hr : r = 3*t-q)
    (hdk : d+2*k <= t+3) (hnear : 3*r+2-d <= 2*N)
    (hbad : N <= 3*t+2*q+k) : False := by omega

-- Use twice-centered coordinates, U = 2*x+d, V = 2*y+d.
theorem same_sign_far_incompatible (r U V : Int)
    (hU : r < U ∨ U < -r) (hV : r < V ∨ V < -r)
    (hs : (0 < U ∧ 0 < V) ∨ (U <= 0 ∧ V <= 0)) :
    2*r < U+V ∨ U+V < -2*r := by omega

theorem opposite_sign_compatible (r d U V : Int)
    (hd : 0 <= d) (hu : -2*r+d <= U ∧ U <= 2*r-d)
    (hv : -2*r+d <= V ∧ V <= 2*r-d)
    (hs : (0 < U ∧ V <= 0) ∨ (U <= 0 ∧ 0 < V)) :
    -2*r <= U+V ∧ U+V <= 2*r := by omega

theorem core_raw_neighbor (t q r d x : Int)
    (hq : 1 <= q) (ht : 4*q+2 <= t) (hr : r = 3*t-q)
    (hd : 1 <= d ∧ d <= t+1)
    (hx : -r+q <= x ∧ x+d <= r-q) :
    3*t+1 <= 2*r+1-d-max 0 (-x-d)-max 0 x := by
  omega

theorem near_raw_neighbor (r d x : Int)
    (hd : 1 <= d ∧ d <= r)
    (hx : -r <= 2*x+d ∧ 2*x+d <= r) :
    3*r+2-d <= 2*(2*r+1-d-max 0 (-x-d)-max 0 x) := by
  omega

theorem full_extension_count (t q r s a : Int)
    (hq : 1 <= q) (ht : 4*q+2 <= t) (hr : r = 3*t-q) (hs : s = r-q)
    (ha : -r <= a ∧ a <= r) :
    2*t < 2*s+1-max a (-a) := by
  omega

#print axioms unit_half_budgets
#print axioms unit_outer_count
#print axioms unit_outer_start
#print axioms unit_outer_no_edge
#print axioms isolated_outer_start
#print axioms enough_good
#print axioms sign_count_two
#print axioms far_two
#print axioms far_long
#print axioms same_sign_far_incompatible
#print axioms opposite_sign_compatible
#print axioms core_raw_neighbor
#print axioms near_raw_neighbor
#print axioms full_extension_count
end CoreResilience73
