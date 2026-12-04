import Std

/-! Scalar arithmetic used in the two-residue packing theorem.
    The finite-set geometry, residue-group argument and inverse theorems
    are mathematical dependencies, not formalized by these statements. -/
namespace TwoResidueArithmeticAgent43

-- y and z are the two possible noncentral fibers when 2p is the cross residue.
-- Their doubles lie outside the three main residues.  z crosses x into
-- the smaller anchor self-sum residue.
theorem middleRootImpossible
    (t r s x y z e1 e2 o : Int)
    (ht : 11 <= t) (hsize : t = r+s) (hrs : s <= r) (hs : 1 <= s)
    (hpop : x+y+z = t) (hx : 4 <= x)
    (hy : 0 <= y ∧ y <= 2) (hz : 0 <= z ∧ z <= 2)
    (he : 0 <= e1 ∧ 0 <= e2 ∧ 0 <= o ∧ e1+e2+o <= 2)
    (hsingle : s = 1 → e1+e2+o <= 1)
    (hself : 2*x-3 <= t-1+e1)
    (hout : y = 2 ∨ z = 2 → 1 <= o)
    (hcross : 2 <= s → 0 < z → x+z-1 <= 2*s-3+e2) : False := by
  omega

-- Q=4, small second anchor fiber.  The two opposite same-double phases
-- are a,c; b,d are the two small-double phases.  The two forbidden
-- cross pairs are (a,d) and (b,c).
theorem fourSmall
    (t r s a b c d o : Int)
    (ht : 11 <= t) (hsize : t = r+s) (hrs : s <= r)
    (hs : 1 <= s ∧ s <= 4)
    (hpop : a+b+c+d=t)
    (ha : 0 <= a ∧ a <= r+1) (hc : 0 <= c ∧ c <= r+1)
    (hb : 0 <= b ∧ b <= s+1) (hd : 0 <= d ∧ d <= s+1)
    (ho : 0 <= o ∧ o <= 2) (hsingle : s=1 → o<=1)
    (hf1 : 0<a → 0<d → a+d<=o+1)
    (hf2 : 0<b → 0<c → b+c<=o+1)
    (hac : 0<a → 0<c → a+c-1<=2*s-1) :
    r-1 <= a ∨ r-1 <= c := by
  omega

-- Q=4, large second fiber, and neither of the first two fibers can
-- occupy more than four labels because those phases meet the anchor hulls.
theorem fourLarge
    (t r s a b c d o : Int)
    (ht : 11 <= t) (hsize : t = r+s) (hrs : s <= r) (hs : 5 <= s)
    (hpop : a+b+c+d=t)
    (ha : 0 <= a ∧ a <= r+1 ∧ a<=4)
    (hc : 0 <= c ∧ c <= r+1)
    (hb : 0 <= b ∧ b <= s+1 ∧ b<=4)
    (hd : 0 <= d ∧ d <= s+1)
    (ho : 0 <= o ∧ o <= 2)
    (hf1 : 0<a → 0<d → a+d<=o+1)
    (hf2 : 0<b → 0<c → b+c<=o+1)
    (hac : 0<a → 0<c → a+c-1<=2*s-1) :
    r-1 <= c := by
  omega

-- Q>=5, a third residue (z) has a double outside the main residues.
theorem largeDouble
    (t r s x y z o : Int)
    (ht : 11<=t) (hsize : t=r+s) (hs : 1<=s)
    (hpop : x+y+z=t) (hy : 0<=y) (hz : 0<=z)
    (ho : 0<=o ∧ o<=2) (hsingle : s=1 → o<=1)
    (hsmall : z=0 → y<=s+1)
    (hpair : 0<z → y+z<=o+1) : r-1<=x := by
  omega

theorem smallDoubleNoThird
    (t r s x y z o : Int)
    (ht : 11<=t) (hsize : t=r+s) (hrs : s<=r)
    (hpop : x+y+z=t) (hy : 0<=y) (hz : 0<=z)
    (hx : x<=s+1) (ho : 0<=o ∧ o<=2)
    (hpair : 0<z → y+z<=o+1) : z=0 ∧ r-1<=y := by
  omega

theorem oppositePackingImpossible (r k e : Int)
    (hr : 6<=r) (hk : 0<=k) (he : 0<=e) (hke : k+e<=2)
    (hpack : 2*r-2<=r+k+1+e) : False := by
  omega

#print axioms middleRootImpossible
#print axioms fourSmall
#print axioms fourLarge
#print axioms largeDouble
#print axioms smallDoubleNoThird
#print axioms oppositePackingImpossible
end TwoResidueArithmeticAgent43
