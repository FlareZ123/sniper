import Std

namespace Agent107

-- The actual two-variable assignment switch in any integer polynomial specialization.
theorem pair_switch (a b z : Int) :
    (a-z)*b - a*(b-z) = z*(a-b) := by
  grind

theorem singleton_switch (a z : Int) : a - (a-z) = z := by omega

-- All-A incidence accounting, in the identified complete-graph quotient.
theorem matching_counts (p k d l b c e u x y : Nat)
    (hp : p = 2*l+b+c+u) (hk : k=p+d)
    (hm : k=l+b+c+e) (hx : b+e<=x) (hy : c+e<=y) :
    e=d+l+u ∧ d+b+l+u<=x ∧ k<=y+b+l := by omega

-- Simultaneous paired changes and unmatched changes are feasible for both block sizes.
theorem switch_counts (p d c e a b l u x y : Nat)
    (hp : p=c+e+a+b) (hl : l=min a b)
    (hu : l+u=max a b)
    (hx1 : d+c+a<=x) (hx2 : d+c+b<=x)
    (hy1 : d+e+a<=y) (hy2 : d+e+b<=y) :
    c+d+l+u<=x ∧ e+d+l+u<=y := by omega

-- The permitted interval has no gap when the order is at least 2k.
theorem interval_nonempty (p d x y : Nat)
    (hx : d<=x) (hy : d<=y) (hn : p+2*d<=x+y) :
    p+d-y <= min p (x-d) := by omega

-- At most s Y-deficient A vertices after deleting a block of size d+s.
theorem hall_deficiency_bound (d s a nx ny : Nat)
    (h : a+d<=nx+ny) (hx : nx<=d+s) : a<=ny+s := by omega

-- For s=2 and Y-deficiency one, every pair of X vertices has a neighbor
-- in the minimal deficient A-set, because at most one X vertex is absent.
theorem one_deficient_pair (d a nx ny : Nat)
    (h : a+d<=nx+ny) (hy : ny+1=a) : d+1<=nx := by omega

#print axioms pair_switch
#print axioms singleton_switch
#print axioms matching_counts
#print axioms switch_counts
#print axioms interval_nonempty
#print axioms hall_deficiency_bound
#print axioms one_deficient_pair
end Agent107
