import Lean
namespace FullBoundedHub18

-- The strict connected-pair comparison even when two omissions hit an anchor.
theorem pair_margin (D A z L : Int) (hD : 4 <= D)
    (hA : A <= D+1) (hz : 2*z <= A) (hL : L <= 2) :
    0 < D*(D-1) - (D-1)*L - 2*z := by
  have p := Int.mul_nonneg (show 0 <= D by omega) (show 0 <= D-4 by omega)
  have t := Int.mul_nonneg (show 0 <= D-1 by omega) (show 0 <= 2-L by omega)
  grind

theorem pair_margin_D3 (z : Int) (hz : z <= 1) : 0 < (3:Int)*(3-1)-(3-1)-2*z := by omega

theorem loss_small_strict (D s : Int) (hD : 5 <= D) (hs : 4 <= s) (h : s <= D) :
    2*(2*D-2) < (s-1)*(2*D-s) := by
  have p := Int.mul_nonneg (show 0 <= s-4 by omega) (show 0 <= 2*D-s-3 by omega)
  grind

theorem loss_large_strict (D s : Int) (hD : 5 <= D) (hs : D <= s) (h : s <= 2*D-2) :
    2*(2*D-2) < 2*D+(s-3)*(2*D-s) := by
  have p := Int.mul_nonneg (show 0 <= s-D by omega) (show 0 <= 2*D-2-s by omega)
  have t := Int.mul_nonneg (show 0 <= D-5 by omega) (show 0 <= 2*D-2-s by omega)
  grind

theorem loss_large_endpoint (D : Int) :
    2*D+((2*D-1)-3)*(2*D-(2*D-1))=2*(2*D-2) := by omega

theorem triangle_capacity (D A t : Int) (hD : 4 <= D) (hA : D+2 <= A) (ht : t <= 3) :
    2*D < 3*(A-t) := by omega

theorem core_deletion_jump (D b L : Int) (hD : 4 <= D) (hb : 1 <= b) (hL : L <= b) :
    0 < b*((D-1)*(2*D-1)-2*D) - (D-1)*(D-1)*L := by
  have p := Int.mul_pos (show 0 < D by omega) (show 0 < D-3 by omega)
  have t := Int.mul_pos (show 0 < b by omega) p
  have u := Int.mul_nonneg (show 0 <= (D-1)*(D-1) by exact Int.mul_nonneg (by omega) (by omega)) (show 0 <= b-L by omega)
  grind

theorem omit_star_difference (d : Int) (hd : 4 <= d) :
    (d-3)*(2*(d-2)*(d-2) - (2*(1+2*(d-3))+6*(d-3)+4*(d-3)*(d-4)))
      = -2*(d-2)*(d-3)*(d-3) := by grind

theorem omit_star_strict (d : Int) (hd : 4 <= d) :
    -2*(d-2)*(d-3)*(d-3) < 0 := by
  have p := Int.mul_pos (show 0 < d-2 by omega) (show 0 < d-3 by omega)
  have t := Int.mul_pos p (show 0 < d-3 by omega)
  grind

#print axioms pair_margin
#print axioms pair_margin_D3
#print axioms loss_small_strict
#print axioms loss_large_strict
#print axioms loss_large_endpoint
#print axioms triangle_capacity
#print axioms core_deletion_jump
#print axioms omit_star_difference
#print axioms omit_star_strict
end FullBoundedHub18
