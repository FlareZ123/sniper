import Std

namespace QuadrilateralWidth140

-- Moving the two side cutpoints above their midpoints makes the top
-- triangle strictly narrower than the target bottom corner height.
theorem top_width_below_target (H beta : Rat) (hH : 0 < H)
    (hb : 1/2 < beta) : (1-beta)*H < beta*H := by
  have h := Rat.mul_pos (show 0 < 2*beta-1 by grind) hH
  grind

-- A strip on homothetic triangles has thickness strictly less than
-- its width in either slanted side-normal direction.
theorem strip_side_normal_margin (H h t s : Rat) (hH : 0 < H)
    (hh : H ≤ h) (hs : 0 < s) (hst : s < t) : H*(t-s) < t*h := by
  have h1 := Rat.mul_pos hH hs
  have h2 := Rat.mul_nonneg (show 0 ≤ t by grind) (show 0 ≤ h-H by grind)
  grind

-- Algebra of the exact common-width scale.
theorem scale_balance (H W k t : Rat) (ht : t*(H+k*W)=H) :
    H*(1-t)=k*t*W := by grind

theorem scale_positive (H W k t : Rat) (hH : 0 < H)
    (hW : 0 < W) (hk : 0 ≤ k) (ht : t*(H+k*W)=H) : 0 < t := by
  have hp := Rat.mul_nonneg hk (show 0 ≤ W by grind)
  by_cases hn : 0 < t
  · exact hn
  · exfalso
    have h := Rat.mul_nonneg (show 0 ≤ -t by grind) (show 0 ≤ H+k*W by grind)
    grind

theorem scale_strictly_below_one (H W k t : Rat) (hH : 0 < H)
    (hW : 0 < W) (hk : 0 < k) (ht : t*(H+k*W)=H) : t < 1 := by
  have hp := Rat.mul_pos hk hW
  have htp := scale_positive H W k t hH hW (by grind) ht
  have h := Rat.mul_pos htp hp
  by_cases hn : t < 1
  · exact hn
  · exfalso
    have h2 := Rat.mul_nonneg (show 0 ≤ t-1 by grind) (show 0 ≤ H by grind)
    grind

-- Successive scale increments are exactly the common physical width.
theorem successive_strip_width (H W t r s : Rat)
    (hstep : H*(s-r)=t*W) : H*s-H*r=t*W := by grind

end QuadrilateralWidth140
#print axioms QuadrilateralWidth140.top_width_below_target
#print axioms QuadrilateralWidth140.strip_side_normal_margin
#print axioms QuadrilateralWidth140.scale_balance
#print axioms QuadrilateralWidth140.scale_positive
#print axioms QuadrilateralWidth140.scale_strictly_below_one
#print axioms QuadrilateralWidth140.successive_strip_width
