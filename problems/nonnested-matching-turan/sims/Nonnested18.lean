import Std
set_option linter.unusedVariables false
namespace Nonnested18
-- Integer arithmetic cores of the rank-window argument. The graph-to-count
-- implications are proved in prose; this is not an end-to-end graph theorem.
theorem admissible_rank (k t a b : Int)
    (ha : 1 <= a) (hb : 1 <= b) (hs : a+b=t+1)
    (hk : k >= 3*t+2) :
    a+t+1 <= k-b-t := by omega
theorem disjoint_intervals (k t a b i : Int)
    (ha : 1 <= a) (hb : 1 <= b) (hs : a+b=t+1)
    (hi : a+t+1 <= i) (hj : i <= k-b-t) :
    a < i /\ i+t <= k-b /\
      k+t+a+1 <= k+i /\ k+i+t < 2*k+t-b+1 /\
      k-b < k+t+a+1 := by omega
theorem both_active_window (k t i l r u v : Int)
    (hu : 0 <= u) (hv : 0 <= v) (hst : u+v <= t)
    (hl : l=i+u) (hr : r=k+t+i-v) :
    i <= l /\ l <= i+t /\ k+i <= r /\ r <= k+i+t /\
    l-i <= r-(k+i) := by omega
theorem leading_inactive_window (k t a i l r w m z v : Int)
    (ha : 1 <= a) (hw : 0 <= w) (hm : a <= m)
    (hmw : m+w <= t) (hz : 0 <= z) (hzw : z <= a+w)
    (hv : 0 <= v) (hva : v+a <= t)
    (hl : l=i-a+m+z) (hr : r=k+t+i-a-v) :
    i <= l /\ l <= i+t /\ k+i <= r /\ r <= k+i+t := by omega
theorem leading_inactive_rank (k t a i w : Int)
    (hi : a+t+1 <= i) (hw : 0 <= w) (hwt : a+w <= t) :
    i-a >= k-(k-a-w)+1 := by omega
theorem both_active_rank (k t a b i u v : Int)
    (hi : a+t+1 <= i) (hj : i <= k-b-t)
    (hu : 0 <= u) (hv : 0 <= v) (hut : u <= t) (hvt : v <= t) :
    i <= k-b-u /\ i >= k-(k-a-v)+1 := by omega
theorem reflected_rank (k t a b i : Int)
    (hi : a+t+1 <= i) (hj : i <= k-b-t) :
    b+t+1 <= k+1-i /\ k+1-i <= k-a-t := by omega
theorem reflected_rectangle (k t i l r : Int)
    (hl : i <= l) (hlt : l <= i+t)
    (hr : k+i <= r) (hrt : r <= k+i+t) :
    k+1-i <= 2*k+t+1-r /\ 2*k+t+1-r <= k+1-i+t /\
    2*k+1-i <= 2*k+t+1-l /\ 2*k+t+1-l <= 2*k+1-i+t := by omega
theorem deletion_surplus_twice (k a b : Int) :
    (2*k+a+b-1)*(a+b) -
      (2*a*(k-b)-a*(a+1) + 2*b*(k-a)-b*(b+1) + 2*(a+b)*(a+b))
      = 2*a*b := by
  simp only [Int.add_mul, Int.mul_add, Int.sub_mul, Int.mul_sub,
    Int.mul_comm, Int.mul_left_comm]
  have h1 : a * (a * 2) = 2 * (a*a) := by ac_rfl
  have h2 : b * (b * 2) = 2 * (b*b) := by ac_rfl
  have h3 : a * (b * 2) = 2 * (a*b) := by ac_rfl
  omega
#print axioms admissible_rank
#print axioms disjoint_intervals
#print axioms both_active_window
#print axioms leading_inactive_window
#print axioms leading_inactive_rank
#print axioms both_active_rank
#print axioms reflected_rank
#print axioms reflected_rectangle
#print axioms deletion_surplus_twice
end Nonnested18
