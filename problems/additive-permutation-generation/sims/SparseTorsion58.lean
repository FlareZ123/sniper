import Std

namespace SparseTorsion58

-- Dense stability: two central half-intervals and opposite-half attachments.
theorem centralPair (r m d x y : Int) (hr : 8 <= r) (hm : m = r/4)
    (hd : 1 <= d ∧ d <= m) (hx : -m-d <= x ∧ x <= m)
    (hy : -m-d <= y ∧ y <= m) :
    -r <= x ∧ x+d <= r ∧ -r <= y ∧ y+d <= r ∧
    -r <= -x-y-d ∧ -x-y-d <= r := by omega

theorem positiveToNegative (r m d x y : Int) (hr : 8 <= r) (hm : m = r/4)
    (hd : 1 <= d ∧ d <= m) (hx : -r <= x ∧ x+d <= r)
    (hs : 0 <= 2*x+d) (hy : -m-d <= y ∧ y <= -d) :
    -r <= -x-y-d ∧ -x-y-d <= r := by omega

theorem negativeToPositive (r m d x y : Int) (hr : 8 <= r) (hm : m = r/4)
    (hd : 1 <= d ∧ d <= m) (hx : -r <= x ∧ x+d <= r)
    (hs : 2*x+d <= 0) (hy : 0 <= y ∧ y <= m) :
    -r <= -x-y-d ∧ -x-y-d <= r := by omega

theorem halfSize (r m n : Int) (hr : 8 <= r) (hm : m=r/4) (hn : n=2*r+1) :
    10*(m+1) >= n ∧ 16*m >= 2*r ∧ m < n := by omega

theorem comparisonIdentity (a b c d : Int) (h : c = -a-b-d) :
    (a+d)+b+c=0 ∧ a+(b+d)+c=0 := by omega

theorem comparisonInjective (a b a' b' d : Int)
    (h1 : a+d=a'+d) (h2 : b=b') : a=a' ∧ b=b' := by omega

theorem denseModeBridge (n bad : Int) (hn : 0 < n) (hb : 1000*bad <= n) :
    3*40*bad < n := by omega

theorem stoppingEdge (k : Int) (hk : k=0 ∨ k=2 ∨ k=3) :
    k*(k-1) >= k := by rcases hk with h | h | h <;> subst k <;> decide

theorem stoppingContradiction (s scale low upper : Int) (hs : 0 < s)
    (ht : 0 < scale) (hl : 5*scale*s <= 20*low)
    (hu : 20*upper <= 3*scale*s) (hle : low <= upper) : False := by
  have hp : 0 < scale*s := Int.mul_pos ht hs
  have h1 : 5*scale*s = 5*(scale*s) := Int.mul_assoc 5 scale s
  have h2 : 3*scale*s = 3*(scale*s) := Int.mul_assoc 3 scale s
  rw [h1] at hl
  rw [h2] at hu
  omega

theorem labelMapThird (a b c : Int) (h : a+b+c=0) :
    1+0+(-1)=0 ∧ 0+1+(-1)=0 ∧ a+b+c=0 := by omega

theorem adjacentMoment (a b : Int) (h : b=a+1) : b-a=1 := by omega

theorem affineExtension (alphaA alphaB alphaC beta a b c : Int)
    (ha : alphaA+alphaB+alphaC=0) (hx : a+b+c=0) :
    -(alphaB+beta*b)-(alphaC+beta*c)=alphaA+beta*a := by
  have h := congrArg (fun t : Int => beta*t) hx
  simp [Int.mul_add] at h
  omega

#print axioms centralPair
#print axioms positiveToNegative
#print axioms negativeToPositive
#print axioms halfSize
#print axioms comparisonIdentity
#print axioms comparisonInjective
#print axioms denseModeBridge
#print axioms stoppingEdge
#print axioms stoppingContradiction
#print axioms labelMapThird
#print axioms adjacentMoment
#print axioms affineExtension

end SparseTorsion58
