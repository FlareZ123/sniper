import Std

namespace TruncatedCore58

-- All quantities are integer parameters. The accompanying proof handles the
-- combinatorial graph, hole-covering, and abelian-group assertions.
def Range (t r : Int) : Prop := 1000 <= t ∧ 7*t+60 <= 3*r ∧ 3*r <= 7*t+63

theorem setup (t r : Int) (hr : Range t r) :
    let q := 3*t-r; let s := 2*r-3*t; let D := t/20
    0 < q ∧ t+1 <= s ∧ s < r ∧ 2*t < r ∧ s-t > q ∧
    2*s+1-t > 2*t ∧ 1 <= D ∧ 21*D > t := by
  unfold Range at hr
  omega

theorem shortShift (t r d : Int) (hr : Range t r) (hd : 1 <= d ∧ d <= t/20) :
    let s := 2*r-3*t; let q := 3*t-r
    0 < r-d/2-2*t ∧ 2*t+2 < 2*r+1-d-2*t ∧
    2*r+1-d > 3*t+q+d/2+1 ∧
    3*r-6*t-d-d/2 > q ∧ 2*s+1-d > 3*t ∧ d < 2*r-4*t := by
  unfold Range at hr
  omega

theorem outsideLocalization (t r d x b N : Int)
    (hb : b > 3*t-r) (hN : N = 2*r+1-x-d)
    (hcover : N <= 3*t+(r-x-d-b+1)) : False := by omega

theorem longShift (t r d k : Int) (hr : Range t r)
    (hd : 1 <= d ∧ d <= t+1) (hk : 0 <= k ∧ k <= 20) :
    let s := 2*r-3*t
    2*r+1-d > 3*t+k ∧ 2*(s+1-k)-d > r ∧
    2*r-4*t-k > 0 ∧ r+s+1-d > 3*t+k ∧
    r+s-4*t-k > 0 := by
  unfold Range at hr
  omega

theorem crossTag (t r d h u : Int) (hr : Range t r)
    (hd : 2*r-4*t <= d ∧ d <= t+1)
    (hh : 2*r-3*t+1 <= h ∧ h <= r) (hu : u=t-d+1) :
    0 <= u ∧ h > d ∧ 2*(h-d-2*u) > h-(2*r-3*t)-1 := by
  unfold Range at hr
  omega

theorem disjointGapBudget (t r d d0 v : Int) (hr : Range t r)
    (hd : 2*r-4*t <= d ∧ d <= t+1)
    (hd0 : 1 <= d0 ∧ d0 <= t-d+2) (hv : v=t-d-d0+2) :
    0 <= v ∧ t-d+2 < d := by
  unfold Range at hr
  omega

theorem coreBounds (t r d d0 ell v L S p : Int) (hr : Range t r)
    (hd : 2*r-4*t <= d ∧ d <= t+1)
    (hd0 : 1 <= d0 ∧ d0 <= t-d+2)
    (he : ell=(d0+1)/2) (hv : v=t-d-d0+2)
    (hL : 2*r-3*t+1-d <= L ∧ L <= r-d)
    (hS : 2*r-3*t+1-d0 <= S ∧ S <= 2*r-3*t)
    (hp : 0 <= p ∧ 2*p <= 3*t-r+d0/2) :
    1 <= ell ∧ 0 < L ∧ 0 < S ∧
    ell+p+v <= L+1 ∧ L+1 <= r ∧
    S+ell <= r ∧ S+ell > t+2*v ∧
    S+L-2*ell-2*t > v := by
  unfold Range at hr
  omega

theorem extensionBounds (t r d d0 ell v L S pB pC h : Int) (hr : Range t r)
    (hd : 2*r-4*t <= d ∧ d <= t+1)
    (hd0 : 1 <= d0 ∧ d0 <= t-d+2)
    (he : ell=(d0+1)/2) (hv : v=t-d-d0+2)
    (hL : 2*r-3*t+1-d <= L ∧ L <= r-d)
    (hS : 2*r-3*t+1-d0 <= S ∧ S <= 2*r-3*t)
    (hpB : 0 <= pB ∧ 2*pB <= 3*t-r+d0/2)
    (hpC : 0 <= pC ∧ 2*pC <= 3*t-r+d0/2)
    (hh : r-(t-d+1) <= h ∧ h <= r) :
    let R0 := S+ell+L-t-v
    let U := pB+pC
    h-2*ell+1 > U ∧ r-ell+1 > U ∧
    R0-ell+1 > t ∧ 2*R0 > r ∧ 2*(r-t) > r ∧
    R0 >= L+1 := by
  unfold Range at hr
  omega

theorem mergeLengths (S L ell U nB nC v : Int)
    (hc : nB+nC+U <= 2*0 + S+L-2*ell-v-1) :
    (S-nB-nC-1)+(L-2*ell-U+1) > v := by omega

end TruncatedCore58
