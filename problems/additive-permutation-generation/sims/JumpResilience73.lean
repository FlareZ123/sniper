import Lean

namespace JumpResilience73

-- Arithmetic and interval geometry for the central-core/one-jump proof.
-- The finite-set graph and abelian-group portions are mathematical.

theorem unit_budgets (t q r : Int)
    (hq : 1 <= q) (ht : 3*q+2 <= t) (hr : r = 3*t-q) :
    0 < r-2*t ∧ 2*t+2 < (r-2*t)+(r-t) ∧
    2*(q+1) < r-t ∧ 4*q+1 < r := by omega

theorem two_good_count (t q r g : Int)
    (ht : 3*q+2 <= t) (hr : r = 3*t-q)
    (hg : 2*r-1-2*t-(q+t) <= g) : 2*t < g := by omega

theorem first_short_endpoint (t q : Int)
    (hq : 1 <= q) (ht : 3*q+2 <= t) :
    6+t <= 2*(2*t-4*q) := by omega

theorem last_short_endpoint (t q : Int)
    (ht : 3*q+2 <= t) : 2*q+4 <= 2*t-4*q := by omega

theorem short_good_count (t q r d k g : Int)
    (hr : r = 3*t-q) (hdk : d+k <= 2*t-4*q)
    (hg : 2*r+1-d-2*t-2*q-k <= g) : 2*t < g := by omega

theorem opposite_half_nonempty (t q r d j : Int)
    (hq : 1 <= q) (ht : 3*q+2 <= t) (hr : r = 3*t-q)
    (hd : 1 <= d ∧ d <= 2*q+2) (hj : 2*j <= d) :
    0 < r-j-2*t := by omega

theorem short_same_sign_count (t q r j a b : Int)
    (hr : r = 3*t-q) (ha : r-j-2*t <= a) (h : a+b-1 <= t) :
    b <= q+j+1 := by omega

theorem near_short_impossible (t q r d j N : Int)
    (ht : 3*q+2 <= t) (hr : r = 3*t-q)
    (hd : d <= 2*q+2) (hj : 2*j <= d)
    (hnear : 3*r+2-d <= 2*N) (hbad : N <= 3*t+q+j+1) : False := by omega

theorem core_geometry (t q r s D M R : Int)
    (hq : 1 <= q) (ht : 3*q+2 <= t ∧ t <= 4*q+1)
    (hr : r = 3*t-q) (hs : s = r-q) (hD : D = 2*q+2)
    (hM : M = t+1) (hR : R = s-(t-D)) :
    2*t+3 <= s ∧ 2*M = R ∧ s <= 2*R ∧
    t < 2*D ∧ D <= t ∧ 2*(t-D) < s-M+1 := by omega

theorem at_most_one_long_gap (t q d1 d2 : Int)
    (ht : t <= 4*q+1) (hd1 : 2*q+2 < d1) (hd2 : 2*q+2 < d2) :
    t < (d1-1)+(d2-1) := by omega

theorem eroded_gap_budget (t a b l u : Int)
    (hl : 0 <= l) (hu : 0 <= u) (hab : a < b)
    (hbudget : b-a-1+l+u <= t) :
    0 < (b+u)-(a-l) ∧ (b+u)-(a-l) <= t+1 := by omega

theorem left_case (M A1 A2 A3 B1 B2 B3 : Int)
    (h1 : B1-A1 <= M) (h2 : B2-A2 <= M) (h3 : B3-A3 <= M)
    (ho12 : A1+B1 <= A2+B2) (ho23 : A2+B2 <= A3+B3)
    (h : 2*M < A1+B1+A2+B2) :
    0 < A2 ∧ 0 < A3 ∧ 0 < A1+A2+A3 := by omega

theorem right_case (M A1 A2 A3 B1 B2 B3 : Int)
    (h1 : B1-A1 <= M) (h2 : B2-A2 <= M) (h3 : B3-A3 <= M)
    (ho12 : A1+B1 <= A2+B2) (ho23 : A2+B2 <= A3+B3)
    (h : A2+B2+A3+B3 < -2*M) :
    B1 < 0 ∧ B2 < 0 ∧ B1+B2+B3 < 0 := by omega

theorem mixed_case (M A1 A2 A3 B1 B2 B3 : Int)
    (h1 : B1-A1 <= M) (h2 : B2-A2 <= M) (h3 : B3-A3 <= M)
    (ho12 : A1+B1 <= A2+B2) (ho23 : A2+B2 <= A3+B3)
    (hlo : A1+B1+A2+B2 <= 2*M) (hhi : -2*M <= A2+B2+A3+B3) :
    B1+B2 <= 2*M ∧ -2*M <= A2+A3 ∧ B1 <= M ∧ -M <= A3 := by omega

theorem raw_pair_count (l1 u1 l2 u2 w h : Int)
    (h1 : h < u1-l1+1) (h2 : h < u2-l2+1)
    (hlo : l1+l2+h <= w) (hhi : w <= u1+u2-h) :
    h < min u1 (w-l2)-max l1 (w-u2)+1 := by omega

theorem opposite_component_bridge (s t hA hB : Int)
    (hs : 2*t+3 <= s) (h : hA+hB <= t) :
    t < s-hA-hB-1 := by omega

theorem final_extension (t q r s a : Int)
    (ht : 3*q+2 <= t) (hr : r = 3*t-q) (hs : s = r-q)
    (ha : -r <= a ∧ a <= r) :
    2*t < 2*s+1-max a (-a) := by omega

#print axioms unit_budgets
#print axioms two_good_count
#print axioms first_short_endpoint
#print axioms last_short_endpoint
#print axioms short_good_count
#print axioms opposite_half_nonempty
#print axioms short_same_sign_count
#print axioms near_short_impossible
#print axioms core_geometry
#print axioms at_most_one_long_gap
#print axioms eroded_gap_budget
#print axioms left_case
#print axioms right_case
#print axioms mixed_case
#print axioms raw_pair_count
#print axioms opposite_component_bridge
#print axioms final_extension
end JumpResilience73
