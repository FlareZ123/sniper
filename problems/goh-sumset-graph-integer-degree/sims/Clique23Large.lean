import Lean
import Std

namespace Clique23Large

-- All numbers are normalized by the ambient order q >= 1000.
private theorem k_small (x y z : Rat) (hx : 0 < x)
    (hy : 0 < y) (hs : x ≤ z) (hk : 2*x+y-1/1000 ≤ z)
    (h : y ≤ 1467/10000) (hp : 2*x+4*y ≤ 1003/1000) :
    92*x*y < 5*z := by
  by_cases h0 : y ≤ 1/1000
  · have hmul := Rat.mul_le_mul_of_nonneg_left h0 (show 0 ≤ 92*x by grind)
    grind
  by_cases h1 : y ≤ 5/46
  · have hmul := Rat.mul_nonneg (show 0 ≤ 10-92*y by grind) (show 0 ≤ x by grind)
    grind
  have hmul := Rat.mul_nonneg (show 0 ≤ 92*y-10 by grind)
    (show 0 ≤ (1003/1000-4*y)/2-x by grind)
  have hfac := Rat.mul_nonneg (show 0 ≤ 1467/10000-y by grind)
    (show 0 ≤ 30569/500-184*(y+1467/10000) by grind)
  grind

private theorem overlap (x y z : Rat) (hx : 0 < x)
    (hy : 0 < y) (hs : x ≤ z) (hk : 2*x+y-1/1000 ≤ z)
    (ho : 3*x+4*y-2/23 ≤ 2*z) (hp : 2*x+4*y ≤ 1003/1000) :
    92*x*y < 5*z := by
  by_cases h : y ≤ 1467/10000
  · exact k_small x y z hx hy hs hk h hp
  have hmul := Rat.mul_nonneg (show 0 ≤ 184*y-15 by grind)
    (show 0 ≤ (1003/1000-4*y)/2-x by grind)
  have hfac := Rat.mul_nonneg (show 0 ≤ y-1467/10000 by grind)
    (show 0 ≤ 368*(y+1467/10000)-25569/250 by grind)
  grind

private theorem disjoint (x y z : Rat) (hx : 0 < x)
    (hy : 0 < y) (hs : x ≤ z) (hk : 2*x+y-1/1000 ≤ z)
    (hd : 3*x+y-2/23 ≤ z) (hp : 2*x+4*y ≤ 1003/1000) :
    92*x*y < 5*z := by
  by_cases h : y ≤ 1467/10000
  · exact k_small x y z hx hy hs hk h hp
  by_cases h1 : y ≤ 15/92
  · have hmul := Rat.mul_nonneg (show 0 ≤ 15-92*y by grind) (show 0 ≤ x by grind)
    grind
  have hmul := Rat.mul_nonneg (show 0 ≤ 92*y-15 by grind)
    (show 0 ≤ (1003/1000-4*y)/2-x by grind)
  have hsq2 : 0 ≤ (368*y-35569/500)*(368*y-35569/500) := by
    by_cases h : 0 ≤ 368*y-35569/500
    · exact Rat.mul_nonneg h h
    · have h' : 0 ≤ -(368*y-35569/500) := by grind
      have hm := Rat.mul_nonneg h' h'
      grind
  grind

theorem leading (x y z : Rat) (hx : 0 < x)
    (hy : 0 < y) (hs : x ≤ z) (hk : 2*x+y-1/1000 ≤ z)
    (hp : 2*x+4*y ≤ 1003/1000)
    (hd : 3*x+y-2/23 ≤ z ∨ 3*x+4*y-2/23 ≤ 2*z) :
    92*x*y < 5*z := by
  cases hd with
  | inl h => exact disjoint x y z hx hy hs hk h hp
  | inr h => exact overlap x y z hx hy hs hk h hp

theorem affine (x y z e : Rat) (hx : 0 < x) (hy : e ≤ y)
    (he : 0 < e) (hE : e ≤ 1/1000) (hs : x ≤ z)
    (hk : 2*x+y-e ≤ z) (hp : 2*x+4*y ≤ 1+3*e)
    (hd : 3*x+y-2/23 ≤ z ∨ 3*x+4*y-2/23 ≤ 2*z) :
    92*x*(y-e) < (5-23*e)*z := by
  have hlead := leading x y z hx (by grind) hs (by grind) (by grind) hd
  by_cases h1 : z ≤ 4*x
  · have hh := Rat.mul_nonneg (show 0 ≤ e by grind) (show 0 ≤ 92*x-23*z by grind)
    grind
  by_cases h2 : y ≤ 5/23
  · have hprod := Rat.mul_nonneg (show 0 ≤ y-e by grind) (show 0 ≤ z-4*x by grind)
    have hprod2 := Rat.mul_nonneg (show 0 ≤ z by grind) (show 0 ≤ 5-23*y by grind)
    have hz : 0 < z := by grind
    by_cases hz2 : y=e
    · have hpositive := Rat.mul_pos (show 0 < 5-23*e by grind) hz
      grind
    have hstrict := Rat.mul_pos (show 0 < y-e by grind) (show 0 < z-4*x by grind)
    grind
  have hxhi : x ≤ 1/14 := by grind
  have hyhi : y-e ≤ 1/3 := by grind
  have hm1 := Rat.mul_nonneg (show 0 ≤ 1/14-x by grind) (show 0 ≤ 1/3-(y-e) by grind)
  have hm2 := Rat.mul_nonneg (show 0 ≤ x by grind) (show 0 ≤ 1/3-(y-e) by grind)
  have hm3 := Rat.mul_nonneg (show 0 ≤ y-e by grind) (show 0 ≤ 1/14-x by grind)
  -- 20*x*(y-e) <= 2*x+(y-e) on the box [0,1/14]x[0,1/3].
  have h20 : 20*x*(y-e) ≤ 2*x+(y-e) := by
    have h4 := Rat.mul_nonneg (show 0 ≤ 1/14-x by grind) (show 0 ≤ y-e by grind)
    have h5 := Rat.mul_nonneg (show 0 ≤ x by grind) (show 0 ≤ 1/3-(y-e) by grind)
    grind
  have hz : 0 < z := by grind
  have hm := Rat.mul_pos hz (show 0 < 5-23*e-92/20 by grind)
  grind

end Clique23Large
#print axioms Clique23Large.leading
#print axioms Clique23Large.affine
