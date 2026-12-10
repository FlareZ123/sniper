import Std

namespace LocalHoleEconomy58

-- Arithmetic side conditions for the asymmetric-core proof at 12/5.
def Range (t r : Int) : Prop := 1000 <= t ∧ 12*t+100 <= 5*r ∧ 5*r <= 12*t+105

theorem setup (t r : Int) (hr : Range t r) :
    let q := 3*t-r; let s := 2*r-3*t
    0 < q ∧ t+1 <= s ∧ s < r ∧ 2*t < r ∧
    s-t > q ∧ 2*s+1-t > 2*t := by
  unfold Range at hr
  omega

theorem shortShift (t r d : Int) (hr : Range t r) (hd : 1 <= d ∧ d <= 20) :
    let s := 2*r-3*t; let q := 3*t-r
    0 < r-d/2-2*t ∧ 2*t+2 < 2*r+1-d-2*t ∧
    5*r-12*t > d+2*(d/2) ∧ 2*s+1-d > 3*t ∧
    d < 2*r-4*t ∧ 2*r+1-d > 3*t+q+d/2+1 := by
  unfold Range at hr
  omega

theorem longShift (t r d k : Int) (hr : Range t r)
    (hd : 1 <= d ∧ d <= t+1) (hk : 0 <= k ∧ 20*k <= t) :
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

theorem localEconomy (t r d d0 ell U h : Int) (hr : Range t r)
    (hd : 2*r-4*t <= d ∧ d <= t+1)
    (hd0 : 1 <= d0 ∧ d0 <= t-d+2)
    (he : ell = (d0+1)/2)
    (hU : 0 <= U ∧ U <= 3*t-r+d0/2)
    (hh : 2*r-3*t+1 <= h ∧ h <= r) :
    let s := 2*r-3*t; let q := 3*t-r
    1 <= ell ∧ U+2 <= d ∧ h-2*ell+1 > U ∧ 2*s-h+1 > U ∧
    2*(s-2*ell)-U-2*(q+d0+d0/2) > 0 ∧
    s-ell-1-U-q-d0-d0/2 > 0 ∧
    d+ell-(h-s)-1 >= 0 := by
  unfold Range at hr
  omega

-- One-hole-localization algebra: the total endpoint-union loss bound
-- converts directly into a local bound, without any division or rounding.
theorem localHoleBound (raw t lower holes m d0 sigma : Int)
    (hs : sigma = 2*lower-(raw-t))
    (hl : raw-t <= m+d0+2*(lower-holes)) :
    2*holes <= m+d0+sigma := by omega

theorem wingCountCase1 (h ell d kL kR U q d0 : Int)
    (hk : 0 <= kL ∧ 0 <= kR ∧ kL+kR <= U)
    (_hd : U+2 <= d)
    (hslack : 2*(h-2*ell-1)-U-2*(q+d0+d0/2) > 0) :
    2*(h-2*ell+1+d-2-kL-kR) >
      (d-1-kL)+(d-1-kR)+2*(q+d0+d0/2) := by omega

theorem wingCountCase2 (h s ell d kL kR U q d0 : Int)
    (hk : 0 <= kL ∧ 0 <= kR ∧ kL+kR <= U)
    (hslack : s-ell-1-U-q-d0-d0/2 > 0) :
    2*(2*s-h+1+d-2-kL-kR) >
      2*(d+ell-(h-s)-1)+2*(q+d0+d0/2) := by omega

end LocalHoleEconomy58
