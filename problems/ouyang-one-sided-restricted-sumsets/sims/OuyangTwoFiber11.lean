import Std

namespace OuyangTwoFiber11

theorem no_long_fiber (D L s v w e c2 cost : Int)
    (hD : 3 <= D) (hs : 0 <= s) (hv : 0 <= v) (hw : 0 <= w)
    (he : e = D + s + v)
    (hc2 : L + 1 - s - 2*w <= c2)
    (hlower : e*w + c2 <= cost)
    (hupper : cost <= L - (D-1)*(1+s)) : False := by
  have hE : 2 <= e := by omega
  have hW := Int.mul_le_mul_of_nonneg_right hE hw
  have hD' : 2 <= D-1 := by omega
  have hS : 0 <= 1+s := by omega
  have hP := Int.mul_le_mul_of_nonneg_right hD' hS
  omega

def overlap (a p ell t : Int) : Int :=
  max 0 (min (a+ell-1) (p+t-1) - max a p + 1)

theorem overlap_bound (a p ell t h : Int)
    (hell : 0 < ell) (ht : 0 < t) (hh : 0 <= h)
    (hstrict : h < min ell t) :
    min ell t - overlap a p ell t <= h <->
    min 0 (t-ell)-h <= a-p /\ a-p <= max 0 (t-ell)+h := by
  unfold overlap
  omega

theorem degree_four_slack (L s : Int) :
    4*L - 3*(L+1+s) = L-3-3*s := by omega

theorem pivot_bound (L s : Int) (h : 3*(L+1+s) <= 4*(L-4)) :
    3*s <= L-19 := by omega

theorem two_fiber_extra (L s v q m e : Int)
    (hq : q = L-3-v) (hm : m = L+1+s) (he : e = m-q) :
    e = 4+s+v := by omega

theorem target_counts (L s w z : Int)
    (h : w + 2*(L-3-w-z) + 3*z = 2*L-10+s) :
    z = w+s-4 := by omega

theorem endpoint_count (D ell t lo hi : Int)
    (h : t = ell+1-lo-hi) : lo+hi = ell+1-t := by omega

#print axioms no_long_fiber
#print axioms overlap_bound
#print axioms degree_four_slack
#print axioms pivot_bound
#print axioms two_fiber_extra
#print axioms target_counts
#print axioms endpoint_count
end OuyangTwoFiber11
