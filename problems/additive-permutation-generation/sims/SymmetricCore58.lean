import Std

namespace SymmetricCore58

-- Symmetric-hole theorem. The graph and finite-set arguments are in the manuscript.
def Range (t r : Int) : Prop := 7 <= t ∧ 13*t+6 <= 6*r

def cutoff (t : Int) : Int := if t <= 12 then 3 else 5

theorem shortShift (t r d : Int) (hr : Range t r)
    (hd : 1 <= d ∧ d <= cutoff t) :
    r-d/2-t >= t+2 ∧ 2*r+1-d > 3*t := by
  unfold Range at hr
  unfold cutoff at hd
  split at hd <;> omega

theorem longShift (t r d k : Int) (hr : Range t r)
    (hd : cutoff t < d ∧ d <= t+1)
    (hk : 0 <= k ∧ cutoff t*k <= t) :
    2*r+1-d > 3*t+k ∧ 2*r-4*t > k ∧
    3*r-6*t+1 > 2*k := by
  unfold Range at hr
  unfold cutoff at hd hk
  by_cases h : t <= 12 <;> simp [h] at hd hk <;> omega

theorem sameSignSaving (t r d k p pp : Int)
    (hsep : 3*r-6*t+1 > 2*k)
    (hp : p >= 2*r-3*t+1-k)
    (hpp : pp >= 2*r-3*t+1-k)
    (hcount : 2*r+1-pp <= 3*t+k-(p+pp-r-1)) : False := by omega

theorem overlapSaving (t r d k : Int)
    (hsep : 2*r-4*t > k)
    (hcount : 2*r+1-d-2*t-k <= 2*t-(d-1)) : False := by omega

theorem mirroredGap (t r d x p v : Int) (hr : Range t r)
    (hd : d >= 2*r-4*t ∧ d <= t+1)
    (hp : p=x+d ∧ p>=2*r-3*t+1 ∧ p<=r)
    (hv : v=t-2*(d-1) ∧ v>=0) :
    v+1<d ∧ x>=1 ∧ x+1<=r ∧ r-p<x ∧ p-1>t := by
  unfold Range at hr
  omega

theorem baseRectangle (t r d x p v P : Int) (hr : Range t r)
    (hd : d>=2*r-4*t ∧ d<=t+1)
    (hp : p=x+d ∧ p>=2*r-3*t+1 ∧ p<=r)
    (hv : v=t-2*(d-1) ∧ v>=0)
    (hP : 0<=P ∧ 2*P<=t) :
    P+v<=x ∧ x+1-P>=v+2 ∧ P+v+1<=r := by
  unfold Range at hr
  omega

theorem outsideHoleBudget (t R lB lC oB oC : Int)
    (hB : R <= 2*oB+lC) (hC : R <= 2*oC+lB)
    (ht : lB+lC+oB+oC <= t) : lB+lC <= 2*t-2*R := by omega

theorem merge (t r d x p v R L : Int) (hr : Range t r)
    (hp : p=x+d ∧ R=r-p)
    (hv : v=t-2*(d-1) ∧ v>=0)
    (hL : L<=t ∧ L<=2*t-2*R) : 2*x>2*L+v+2 := by
  unfold Range at hr
  omega

theorem extension (t r d x p v : Int) (hr : Range t r)
    (hd : d>=2*r-4*t)
    (hp : p=x+d ∧ p>=2*r-3*t+1 ∧ p<=r)
    (hv : v=t-2*(d-1)) :
    let R0 := 2*x+1-t-v
    2*R0>t ∧ 2*R0>p := by
  unfold Range at hr
  omega

theorem tailRepresentations (t r p R0 PB PC MB MC : Int)
    (ht : 0<=PB ∧ 0<=PC ∧ 2*PB<=t ∧ 2*PC<=t)
    (hr : r>t ∧ p<=r ∧ p-1>t)
    (hR : 2*R0>t ∧ 2*R0>p)
    (hB : MB-PC>=min (r-PC) R0)
    (hC : MC-PB>=min (r-PB) R0) :
    p-1>PB+PC ∧ MB>PB+PC ∧ MC>PB+PC ∧
    MB+MC-p+1>PB+PC := by omega

end SymmetricCore58
