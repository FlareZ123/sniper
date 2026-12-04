import Std

namespace LiftBlowupAgent42

-- x=a-v, y=c-u, where a,c are hub sizes, v,u the private leaf sizes.
-- M=max(0,x-1,y-1), p=max of the six path-cover cut terms.
def defect (x y : Int) : Int := max 0 (max (x-1) (y-1))
def pathCover (x y k : Int) : Int :=
  max 1 (max (1-x) (max (1-y) (max (k-x-y) (max (x-y-k) (y-x-k)))))

theorem threshold (x y k : Int) (hk : k >= 1) :
    pathCover x y k > 3 + 2 * defect x y - x - y ↔
    k >= 4 + 2 * defect x y := by
  unfold pathCover defect
  omega

theorem failure_saturates_cover (x y k : Int) (hk : k >= 1)
    (hf : k >= 4 + 2 * defect x y) :
    pathCover x y k = k - x - y := by
  unfold pathCover defect at *
  omega

theorem hub_OCT_lift (a v y k : Int) (ha : a >= 1) (hv : v >= 0)
    (hk : k >= a) :
    pathCover (a-v) y k <= max (y-k) (k-y) + v + 1 := by
  unfold pathCover
  omega

theorem all_failure_order (a c u v k : Int)
    (ha : a >= k) (hc : c >= k) (hk : k >= 1)
    (hf : k >= 4 + 2 * defect (a-v) (c-u)) :
    a+c+u+v+k >= 18 := by
  unfold defect at hf
  omega

theorem unique_failure_order (a c u v k : Int)
    (ha : a > k) (hc : c > k) (hk : k >= 1)
    (hf : k >= 4 + 2 * defect (a-v) (c-u)) :
    a+c+u+v+k >= 22 := by
  unfold defect at hf
  omega

theorem sharp_cover_mechanism (n d r k tauB : Int)
    (hr : r >= 0) (hpartition : d >= 2*k-r)
    (hfvs : tauB <= d-r-2) (horder : n-k >= 2*tauB+2)
    (hfail : 2*d < 2*tauB+k+1) : n >= 18+6*r := by omega

theorem sharp_unique_cover_mechanism (n d r k tauB : Int)
    (hr : r >= 0) (hpartition : d >= 2*k+2-r)
    (hfvs : tauB <= d-r-2) (horder : n-k >= 2*tauB+2)
    (hfail : 2*d < 2*tauB+k+1) : n >= 22+6*r := by omega

#print axioms threshold
#print axioms failure_saturates_cover
#print axioms hub_OCT_lift
#print axioms all_failure_order
#print axioms unique_failure_order
#print axioms sharp_cover_mechanism
#print axioms sharp_unique_cover_mechanism
end LiftBlowupAgent42
