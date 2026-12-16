import Std

namespace CorrelatedSparse58

-- All band limits are multiplied through by 8 or 16; this avoids
-- rounding conventions. The analytic probability argument is separate.
theorem separatedBands (r d x y : Int) (hr : 160 <= r)
    (hd : 1 <= d ∧ 16*d <= r)
    (hx : 4*r <= 8*x ∧ 8*x <= 5*r)
    (hy : -6*r <= 8*y ∧ 8*y <= -5*r) :
    let z := -x-y-d;
    -r <= x ∧ x+d <= r ∧ 0 < 2*x+d ∧
    -r <= y ∧ y+d <= r ∧ 2*y+d < 0 ∧
    -r <= z ∧ z <= r ∧ y < z ∧ y+d < z ∧ z < x ∧ z < x+d := by
  omega

theorem oppositeCompatibility (r d x y : Int) (hr : 0 <= r)
    (hd : 1 <= d) (hx : -r <= x ∧ x+d <= r)
    (hy : -r <= y ∧ y+d <= r)
    (hs : 0 <= 2*x+d ∧ 2*y+d <= 0) :
    -r <= -x-y-d ∧ -x-y-d <= r := by omega

theorem degenerateFirst (x d y y' : Int)
    (h : -x-y-d=y) (h' : -x-y'-d=y') : y=y' := by omega

theorem degenerateSecond (x d y y' : Int)
    (h : -x-y-d=y+d) (h' : -x-y'-d=y'+d) : y=y' := by omega

theorem distinctThird (x d y y' : Int)
    (h : -x-y-d = -x-y'-d) : y=y' := by omega

theorem bandCardinality (r : Int) (hr : 160 <= r) :
    3*(r/32) <= (5*r)/8-(4*r+7)/8+1 ∧
    3*(r/32) <= (-5*r)/8-(-6*r+7)/8+1 ∧
    40*(r/32) >= r := by omega

theorem attachmentFamily (r L k : Int) (hr : 320 <= r)
    (hL : L=r/32) (hk : 4*k >= L-2) : 200*k >= r := by omega

theorem rectangleCut (x1 x2 y1 y2 m k : Int)
    (hm : 1 <= m) (hx1 : 0 <= x1) (hx2 : 0 <= x2)
    (hy1 : 0 <= y1) (hy2 : 0 <= y2)
    (hx : m <= x1+x2 ∧ x1+x2 <= 4*m)
    (hy : m <= y1+y2 ∧ y1+y2 <= 4*m)
    (hk : k=x1+y1 ∧ 1 <= k ∧ 2*k <= x1+x2+y1+y2) :
    (8*x1 >= k ∧ 2*y2 >= m) ∨ (8*y2 >= k ∧ 2*x1 >= m) ∨
    (8*y1 >= k ∧ 2*x2 >= m) ∨ (8*x2 >= k ∧ 2*y1 >= m) := by omega

theorem uniqueThird (a b c c' : Int) (h : a+b+c=0) (h' : a+b+c'=0) : c=c' := by omega

theorem uniqueShift (a a' b c : Int) (h : a+b+c=0) (h' : a'+b+c=0) : a=a' := by omega

theorem isolatedKernelWitness (v u w : Int) (h : u≠w) :
    (u-w)+(w-v)+(v-u)=0 ∧ v*(u-w)+u*(w-v)+w*(v-u)=0 ∧ u-w≠0 := by
  constructor
  · omega
  constructor
  · simp [Int.mul_sub, Int.mul_comm]
    omega
  · omega

#print axioms separatedBands
#print axioms oppositeCompatibility
#print axioms degenerateFirst
#print axioms degenerateSecond
#print axioms distinctThird
#print axioms bandCardinality
#print axioms attachmentFamily
#print axioms rectangleCut
#print axioms uniqueThird
#print axioms uniqueShift
#print axioms isolatedKernelWitness

end CorrelatedSparse58
