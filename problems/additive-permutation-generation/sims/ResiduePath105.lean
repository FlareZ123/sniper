import Lean

namespace ResiduePath105

-- At d<=D (all core shifts of this length good), every deficiency
-- component is charged to a core gap in the other tag and one residue.
theorem minGapLower (t c r s x p d L n k : Int)
    (hr : r=2*t+c) (hs : s=t+2*c) (hc : 2<=c)
    (hL : L=min (2*r-p+1) (r+s-d+1)) (hpr : p<=r)
    (hd : 1<=d) (hdmax : d<=t+1) (hpx : p=x+d)
    (hdef : L<=2*t+n) (hcharge : n<=d*k) : d*k>=c+1 := by omega

-- The contact term is at most the number of minimum-length core gaps.
theorem generalGapLower (t c r s p d L n k m : Int)
    (hr : r=2*t+c) (hs : s=t+2*c) (hc : 2<=c)
    (hL : L=min (2*r-p+1) (r+s-d+1)) (hpr : p<=r)
    (hdmax : d<=t+1) (hdef : L<=2*t+n) (hcharge : n<=d*k+m) :
    d*k+m>=c+1 := by omega

theorem twoBlockLower (c d k : Int) (hd : 1<=d) (hk : k<=2)
    (hcharge : c+1<=d*k) : 2*d>=c+1 := by
  have h := Int.mul_nonneg (show 0<=d by omega) (show 0<=2-k by omega)
  rw [Int.mul_sub] at h
  rw [Int.mul_comm d 2] at h
  omega

theorem oneBlockLower (c d k : Int) (hd : 1<=d) (hk : k<=1)
    (hcharge : c+1<=d*k) : d>=c+1 := by
  have h := Int.mul_nonneg (show 0<=d by omega) (show 0<=1-k by omega)
  rw [Int.mul_sub, Int.mul_one] at h
  omega

theorem aboveShortRange (c d : Int) (hc : 2<=c) (hd : d>=2*c-1) :
    d>=c+1 ∧ 2*d>=c+1 := by omega

-- When 9c>2t+9, two long core gaps leave fewer than d-1 other holes.
theorem twoCoreConsumesBudget (t c d : Int)
    (hc : 9*c>2*t+9) (hd : 2*d>=c+1) :
    2*(2*c-2)+(d-1)>t := by omega

-- At a core-crossing minimum gap, the common-window excess increases.
theorem crossingExcess (t c r s x p d L : Int)
    (hr : r=2*t+c) (hs : s=t+2*c) (hc : 2<=c)
    (hx : x<=s) (hp : p=x+d) (hL : L=min (2*r-p+1) (r+s-d+1)) :
    L>=3*t-d+1 := by omega

theorem crossingTwoCoreImpossible (t c d : Int)
    (hc : 6*c>=t+12) (hd : 3*d>=t-1) :
    2*(2*c-2)+(d-1)>t := by omega

end ResiduePath105

#print axioms ResiduePath105.minGapLower
#print axioms ResiduePath105.generalGapLower
#print axioms ResiduePath105.twoBlockLower
#print axioms ResiduePath105.oneBlockLower
#print axioms ResiduePath105.aboveShortRange
#print axioms ResiduePath105.twoCoreConsumesBudget
#print axioms ResiduePath105.crossingExcess
#print axioms ResiduePath105.crossingTwoCoreImpossible
