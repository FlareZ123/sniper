import Std

namespace RegularShell96

-- All quantities integral: W bounds the short sides of dominant pentagons.
theorem dominant_area_window (b n W x y s K : Int)
    (hb : 1 <= b) (hW : 1 <= W) (hxlo : n-(b-1)*W <= x)
    (hxhi : x <= n+W) (hy0 : 0 <= y) (hy : y <= W)
    (hs0 : 0 <= s) (hs : s <= W) (hK : K = 2*x*y-s*s) :
    2*n*y-(2*b+1)*W*W <= K ∧ K <= 2*n*y+(2*b+1)*W*W := by
  have hB : 0 <= b*W := Int.mul_nonneg (by omega) (by omega)
  have h1 : (n-b*W)*y <= x*y := by
    apply Int.mul_le_mul_of_nonneg_right _ hy0
    grind
  have h2 : x*y <= (n+b*W)*y := by
    apply Int.mul_le_mul_of_nonneg_right _ hy0
    have hbW := Int.mul_le_mul_of_nonneg_right hb (show 0<=W by omega)
    grind
  have h3 := Int.mul_le_mul_of_nonneg_left hy hB
  have h4 := Int.mul_self_le_mul_self hs0 hs
  have h5 := Int.mul_nonneg hs0 hs0
  grind

-- If the area windows overlap at width less than one lattice layer, all
-- clean-side dominant pentagons have exactly the same short acute side.
theorem equal_width (n y z K K' D E : Int)
    (hn : 0 < n) (hKlo : 2*n*y-E <= K) (hKhi : K <= 2*n*y+E)
    (hLlo : 2*n*z-E <= K') (hLhi : K' <= 2*n*z+E)
    (hd1 : K <= K'+D) (hd2 : K' <= K+D) (hgate : D+2*E < 2*n) : y=z := by
  by_cases he : y=z
  · exact he
  · by_cases h : y<z
    · have hp := Int.mul_le_mul_of_nonneg_left (show y+1<=z by omega) (show 0<=2*n by omega)
      grind
    · have hp := Int.mul_le_mul_of_nonneg_left (show z+1<=y by omega) (show 0<=2*n by omega)
      grind

-- Transition after the corner: the two rays have lengths u and w.
-- An acute pentagon whose sides do not overrun Delta=w-u and L<=x
-- is too small, losing at least 2*x-W^2 from the boundary tile's area.
theorem after_corner_gap (x w u s W K Delta L : Int)
    (hx : 0 <= x) (hu : 1 <= u) (huw : u <= w)
    (hs0 : 0 <= s) (hs : s <= W) (hL : L <= x)
    (hD : Delta=w-u) (hK : K=2*x*w-s*s) :
    2*x-W*W <= K-2*Delta*L := by
  have h1 := Int.mul_le_mul_of_nonneg_left hL (show 0<=Delta by omega)
  have h2 := Int.mul_le_mul_of_nonneg_left hu hx
  have h3 := Int.mul_self_le_mul_self hs0 hs
  subst Delta
  subst K
  grind

-- Transition before the corner: x' is the long incoming acute side of the
-- next tile, and the short adjacent side of the previous tile is w-u.
theorem before_corner_gap (b x x' w u s W K Delta L : Int)
    (hb : 1<=b) (hW : 1<=W) (hx : 0<=x)
    (hu : 1<=u) (huw : u<=w) (hw : w<=W)
    (hs0 : 0<=s) (hs : s<=W)
    (hxx : x'-x<=b*W) (hD0 : 0<=Delta)
    (hD : Delta=x'-u) (hL : L<=w-u) (hK : K=2*x*w-s*s) :
    2*x-(2*b+1)*W*W <= K-2*Delta*L := by
  have hB : 0<=b*W := Int.mul_nonneg (by omega) (by omega)
  have hU : 0<=w-u := by omega
  have h1 := Int.mul_le_mul_of_nonneg_left hL hD0
  have h2 := Int.mul_le_mul_of_nonneg_right hxx hU
  have h3 := Int.mul_le_mul_of_nonneg_left (show w-u<=W by omega) hB
  have h4 := Int.mul_le_mul_of_nonneg_left hu hx
  have h5 := Int.mul_self_le_mul_self hs0 hs
  have h6 := Int.mul_nonneg (show 0<=u by omega) hU
  subst Delta
  subst K
  grind

-- The width-equality gate is also strong enough to turn either area gap
-- into a contradiction with the full allowed defect D.
theorem gap_exceeds_defect (b n W x D : Int)
    (hb : 1<=b) (hW : 1<=W) (hx : n-(b-1)*W<=x)
    (hgate : D+(4*b+2)*W*W<2*n) : D < 2*x-(2*b+1)*W*W := by
  have h1 := Int.mul_le_mul_of_nonneg_left hW (show 0<=W by omega)
  have h2 := Int.mul_le_mul_of_nonneg_left (show W<=W*W by grind) (show 0<=b-1 by omega)
  have h3 := Int.mul_nonneg (show 0<=W by omega) (show 0<=W by omega)
  grind

-- Scalar count once the two distinct interior acute corners per clean
-- adjacency have been charged injectively.
theorem six_boundary_gate (b q h k clean e0 e1 : Nat)
    (hb : b=6+e0+e1) (hk : k=b+q+h) (hh : 1<=h)
    (hc : 6<=clean+2*e0+3*e1) (hq : 2*clean<=q) :
    (b=6 → 19<=k) ∧ (b=7 → 14<=k) ∧
    (b=7 ∧ e1=0 → 16<=k) := by omega

end RegularShell96
#print axioms RegularShell96.dominant_area_window
#print axioms RegularShell96.equal_width
#print axioms RegularShell96.after_corner_gap
#print axioms RegularShell96.before_corner_gap
#print axioms RegularShell96.gap_exceeds_defect
#print axioms RegularShell96.six_boundary_gate
