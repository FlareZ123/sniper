import Lean

namespace TranslatedHoles73

-- Scalar certificate; the finite-set translated-hole argument is analytic.
theorem parameters (t q r s : Int)
    (hq : 1 <= q) (ht : 5*q+6 <= 2*t) (ht' : 2*q+5 <= t)
    (hr : r = 3*t-q) (hs : s = r-q) :
    2*t+2 <= s ∧ 3*t > 5*q+5 ∧ 2*t > 5*q+1 ∧
    3*t > 4*q+2 ∧ 3*t >= 7*q ∧ t+1 <= r := by omega

theorem short_halves (t q r a b : Int)
    (hq : 1 <= q) (ht' : 2*q+5 <= t) (hr : r = 3*t-q)
    (ha : r-1-2*t <= a) (hb : r-1-t <= b) :
    0 < a ∧ t < b ∧ 2*t+2 < a+b ∧ 2*(q+2) < b := by omega

theorem short_far (t q r d N : Int)
    (hq : 1 <= q) (ht : 5*q+6 <= 2*t) (hr : r = 3*t-q)
    (hd : 1 <= d ∧ d <= 3) (hnear : 3*r+2-d <= 2*N)
    (hbad : N <= 3*t+q+2) : False := by omega

theorem short_triple (t q s d : Int)
    (hq : 1 <= q) (ht : 5*q+6 <= 2*t) (hs : s = 3*t-2*q)
    (hd : d <= 3) : 3*t < 2*s+1-d := by omega

theorem core_neighbor (t q r d x : Int)
    (hq : 1 <= q) (ht' : 2*q+5 <= t) (hr : r = 3*t-q)
    (hd : 1 <= d ∧ d <= t+1)
    (hx : -r+q <= x ∧ x+d <= r-q) :
    3*t+1 <= 2*r+1-d-max 0 (-x-d)-max 0 x := by omega

theorem short_exclude_outer (t q r d k N : Int)
    (hq : 1 <= q) (ht : 5*q+6 <= 2*t) (hr : r = 3*t-q)
    (hdk : d+k <= t+2) (hnear : 2*r+2-q-d <= N)
    (hbad : N <= 3*t+2*q+k) : False := by omega

theorem refined_far (t q r d k N : Int)
    (hq : 1 <= q) (ht : 5*q+6 <= 2*t) (hr : r = 3*t-q)
    (hdk : d+2*k <= t+3) (hnear : 3*r+2-d <= 2*N)
    (hbad : N <= 3*t+q+k) : False := by omega

theorem enough_good (t q r d k g : Int)
    (hr : r = 3*t-q) (hdk : d+k <= 2*t-4*q)
    (hg : 2*r+1-d-2*t-2*q-k <= g) : 2*t < g := by omega

theorem difficult_range (t q d k : Int)
    (hdk : d+k <= t+2) (hfail : 2*t-4*q < d+k) :
    t <= 4*q+1 := by omega

theorem convex_endpoint_three (t q : Int)
    (hq : 1 <= q) (ht : 5*q+6 <= 2*t) :
    12+t <= 3*(2*t-4*q) := by omega

theorem convex_endpoint_q (t q k : Int)
    (ht : 5*q+6 <= 2*t) (hk : k <= 5) :
    q+1+k <= 2*t-4*q := by omega

theorem quotient_bound (t q e k : Int)
    (hq : 1 <= q) (he : q <= e) (hk0 : 0 <= k)
    (ht : t <= 4*q+1) (hm : k*e <= t) : k <= 5 := by
  by_cases h : k <= 5
  · exact h
  · have hk : 6 <= k := by omega
    have h1 := Int.mul_le_mul_of_nonneg_right hk (show 0 <= e by omega)
    have h2 := Int.mul_le_mul_of_nonneg_left he (show 0 <= (6:Int) by decide)
    omega

theorem reflection_coordinates (t q r s d x y : Int)
    (hq : 1 <= q) (ht : 5*q+6 <= 2*t) (hr : r = 3*t-q)
    (hs : s = r-q) (hd : q+1 <= d ∧ d <= t+1)
    (hx : r < 2*x+d ∧ x+d <= s)
    (hy : 2*y+d < -r ∧ -r <= y) :
    q <= x ∧ -s <= y+d ∧ y+d <= 0 := by omega

theorem third_coordinates (r s q d x y j c : Int)
    (hq : 1 <= q) (hs : s = r-q)
    (hx : q <= x ∧ x+d <= s)
    (hy : -r <= y ∧ y+d <= 0)
    (hj : 0 <= j ∧ j <= d) (hc : c = -x-y-d) :
    -s <= c-j ∧ c-j <= s := by omega

theorem overlapping_holes (t q r d k g w : Int)
    (ht : 5*q+6 <= 2*t) (hr : r = 3*t-q) (hk : k <= 5)
    (hw : d-1-q <= w) (hgood : 2*r+1-d-2*t-2*q-k <= g)
    (hcover : g <= 2*t-w) : False := by omega

theorem core_expand (t q r s s1 s2 : Int)
    (hq : 1 <= q) (ht : 5*q+6 <= 2*t) (ht' : 2*q+5 <= t)
    (hr : r = 3*t-q) (hs : s = r-q)
    (hs1 : s1 = min r (2*s-2*t))
    (hs2 : s2 = min r (2*s1-2*t)) :
    s < s1 ∧ s1 <= r ∧ s2 = r := by omega

theorem finite_threshold (t q : Int)
    (ht : 13 <= t) (hq : 5*q+6 <= 2*t) : 2*q+5 <= t := by omega

#print axioms parameters
#print axioms short_halves
#print axioms short_far
#print axioms short_triple
#print axioms core_neighbor
#print axioms short_exclude_outer
#print axioms refined_far
#print axioms enough_good
#print axioms difficult_range
#print axioms convex_endpoint_three
#print axioms convex_endpoint_q
#print axioms quotient_bound
#print axioms reflection_coordinates
#print axioms third_coordinates
#print axioms overlapping_holes
#print axioms core_expand
#print axioms finite_threshold
end TranslatedHoles73
