import Std

namespace AsymmetricCore58

-- Only the linear numerical obligations are mechanized here; the combinatorial
-- argument is in the accompanying manuscript. All quantities are integers.
def Range (t r : Int) : Prop := 1000 <= t ∧ 49*t+400 <= 20*r ∧ 20*r <= 49*t+420

theorem setup (t r : Int) (hr : Range t r) :
    let q := 3*t-r; let s := 2*r-3*t; let D := t/10
    0 < q ∧ t+1 <= s ∧ s < r ∧ 2*t < r ∧ 0 < D ∧
    2*t+1 <= r ∧ s-t > q ∧ 2*s+1-t > 2*t := by
  unfold Range at hr
  omega

theorem shortShift (t r d : Int) (hr : Range t r) (hd : 1 <= d ∧ d <= t/10) :
    let s := 2*r-3*t; let q := 3*t-r
    0 < r-d/2-2*t ∧ 2*t+2 < 2*r+1-d-2*t ∧
    5*r-12*t > d+2*(d/2) ∧ 2*s+1-d > 3*t ∧
    d < 2*r-4*t ∧ 2*r+1-d > 3*t+q+d/2+1 := by
  unfold Range at hr
  omega

theorem longShift (t r d k : Int) (hr : Range t r)
    (hd : 1 <= d ∧ d <= t+1) (hk : 0 <= k ∧ k <= 10) :
    let s := 2*r-3*t
    2*r+1-d > 3*t+k ∧ 2*(s+1-k)-d > r ∧
    2*r-4*t-k > 0 ∧ r+s+1-d > 3*t+k ∧
    r+s-4*t-k > 0 := by
  unfold Range at hr
  omega

theorem residualGap (t r d d0 : Int) (hr : Range t r)
    (hd : 2*r-4*t <= d ∧ d <= t+1)
    (hd0 : 1 <= d0 ∧ d0 <= t-d+2) :
    d0 <= d-1 ∧ 3*t-r+d0 < 2*r-4*t := by
  unfold Range at hr
  omega

theorem blockCompletion (t r d u L : Int) (hr : Range t r)
    (hd : 2*r-4*t <= d ∧ d <= t+1) (hu : u = t-d+1)
    (hL : 2*r-4*t <= L) :
    0 <= u ∧ u <= L ∧ t+u+1 <= r ∧
    r-2*t-1 > u ∧ r-u-1 > 2*t ∧
    r-(t+u+1-L)+1 > t+2*u ∧ r > t+2*u ∧
    r+L-t-u > t ∧ r+L-t-u >= r-t ∧
    r-(t+u-L+1)+1 > t+u ∧ r > t+u := by
  unfold Range at hr
  omega

theorem samePartSplit (t r d d0 ell U : Int) (hr : Range t r)
    (hd : 2*r-4*t <= d ∧ d <= t+1)
    (hd0 : 1 <= d0 ∧ d0 <= t-d+2)
    (he : ell = (d0+1)/2)
    (hU : 0 <= U ∧ U <= 3*t-r+d0/2) :
    let s := 2*r-3*t
    1 <= ell ∧ s-2*ell-3*U > 0 ∧ 2*s-r+1 > U ∧
    d-1 > U ∧ s+2-2*ell-d > U := by
  unfold Range at hr
  omega

end AsymmetricCore58
