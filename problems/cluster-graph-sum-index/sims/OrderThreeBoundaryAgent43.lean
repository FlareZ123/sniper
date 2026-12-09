import Std

/-! Arithmetic kernel for the t=11,12 order-three boundary.
    Population estimates, interval spans, and the geometric vacancy charge
    are supplied by the accompanying mathematical proof. -/
namespace OrderThreeBoundaryAgent43

-- The smaller anchor fiber cannot have <=3 vertices and permit a third
-- residue in any clique. The s=1 self-palette baseline is zero.
theorem tinyThirdImpossible
    (t r s x y z e1 e2 o : Int)
    (ht : 11<=t) (hsize : t=r+s) (hrs : s<=r)
    (hs : 1<=s ∧ s<=3) (hpop : x+y+z=t)
    (hn : 0<=x ∧ 0<=y ∧ 0<=z)
    (he : 0<=e1 ∧ 0<=e2 ∧ 0<=o ∧ e1+e2+o<=2)
    (hsing : s=1 → e1+e2+o<=1)
    (hy1 : s=1 → 2*y-3<=e2)
    (hy2 : 2<=s → 2*y-3<=2*s-3+e2)
    (hz : 2*z-3<=t-1+e1)
    (hc1 : s=1 → 0<x → 0<z → x+z-1<=e2)
    (hc2 : 2<=s → 0<x → 0<z → x+z-1<=2*s-3+e2) : z=0 := by
  omega

-- m is the number of nonempty exterior sides of X,Y. Two occupied
-- low sides or two occupied high sides force a cross-hull extra color;
-- hence e >= m-2. The z capacity uses the cross hull length.
theorem samePhaseZeroExtras
    (t h x y z m : Int)
    (ht : 11<=t ∧ t<=12) (hh : 0<=h ∧ h<=1)
    (hn : 0<=x ∧ 0<=y ∧ 0<=z ∧ 0<=m)
    (hpop : x+y+z=t) (hm : m<=2)
    (hxy : x+y<=h+m) (hz : 2*z<=t+h+2) : False := by
  omega

theorem fullAnchorSamePhase
    (t E e x y z m : Int)
    (ht : 11<=t ∧ t<=12)
    (he : 0<=e ∧ e<=E ∧ E<=2)
    (hn : 0<=x ∧ 0<=y ∧ 0<=z ∧ 0<=m ∧ m<=4)
    (hpop : x+y+z=t) (hxy : x+y<=m+E-e)
    (hz : 2*z<=t+2+e) (hcross : m-2<=e) :
    E=2 ∧ ((e=1 ∧ t=11 ∧ 3<=m ∧ 6<=z) ∨
      (e=2 ∧ m=4 ∧ x+y=4 ∧ 7<=z)) := by
  omega

-- One hole in the smaller four-point anchor, whose restricted palette
-- has size five; the three extra-color classes have total <=1.
theorem smallHoleSamePhase
    (t x y z eX eY e : Int)
    (ht : 11<=t ∧ t<=12)
    (he : 0<=eX ∧ 0<=eY ∧ 0<=e ∧ eX+eY+e<=1)
    (hn : 0<=x ∧ 0<=y ∧ 0<=z)
    (hpop : x+y+z=t) (hx : x<=2+eX) (hy : y<=3+eY)
    (hz : 2*z<=t+3+e)
    (hc : 0<x → 0<z → x+z<=6+eY) :
    t=11 ∧ y=4 ∧ eX=0 ∧ eY=1 ∧ e=0 ∧ x+z=7 := by
  omega

theorem smallTwoHoleSamePhase
    (t x y z : Int) (ht : 11<=t ∧ t<=12)
    (hn : 0<=x ∧ 0<=y ∧ 0<=z)
    (hpop : x+y+z=t) (hx : x<=2) (hy : y<=4)
    (hz : 2*z<=t+4)
    (hc : 0<x → 0<z → x+z<=6) :
    x=0 ∧ y=4 ∧ z=t-4 := by
  omega

-- Global slack after the six two-set side charges.  The integer bound
-- floor(3*(t+h)/2) is encoded by doubling.
theorem oppositeSlack
    (t h E D : Int) (ht : 11<=t ∧ t<=12)
    (hh : 0<=h ∧ 0<=E ∧ h+E<=2)
    (hd : 0<=D) (hpack : 2*(2*t+D-5-E)<=3*(t+h)) :
    D<=2 ∧ (E=2 → D<=1) ∧ (E=1 ∧ D=2 → t=11 ∧ h=1) := by
  omega

-- Minima deficits are nonnegative integers, pairwise distinct between
-- the two disjoint cliques in each residue. Cross confinement bounds
-- each clique's sum by one, so each residue's minima use just 0 and 1.
theorem confinedMinima
    (a b c d : Int)
    (hn : 0<=a ∧ 0<=b ∧ 0<=c ∧ 0<=d)
    (hd : a≠c ∧ b≠d)
    (hc : a+b<=1 ∧ c+d<=1) : a+c=1 ∧ b+d=1 := by
  omega

#print axioms tinyThirdImpossible
#print axioms samePhaseZeroExtras
#print axioms fullAnchorSamePhase
#print axioms smallHoleSamePhase
#print axioms smallTwoHoleSamePhase
#print axioms oppositeSlack
#print axioms confinedMinima
end OrderThreeBoundaryAgent43
