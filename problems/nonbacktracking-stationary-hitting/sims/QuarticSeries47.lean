import Std
set_option maxHeartbeats 1000000
namespace QuarticSeries47

-- The three-terminal reduction has terminal resistance 2/3 and
-- middle arm 2/15. With u=5r+3k, the exact correction to J0 is
-- (12*r*u+29*r+27*k)/(9*u*u).
theorem correction_num (r k : Int) (hr : 2 ≤ r) (hk : 1 ≤ k) :
  0 ≤ 99*(5*r+3*k)^2 - 39*(12*r*(5*r+3*k)+29*r+27*k) := by
  let x := r-2
  let y := k-1
  have hx : 0 ≤ x := by omega
  have hy : 0 ≤ y := by omega
  have hxx : 0 ≤ x*x := Int.mul_nonneg hx hx
  have hxy : 0 ≤ x*y := Int.mul_nonneg hx hy
  have hyy : 0 ≤ y*y := Int.mul_nonneg hy hy
  have he : 99*(5*r+3*k)^2 - 39*(12*r*(5*r+3*k)+29*r+27*k) =
      135*(x*x)+1566*(x*y)+975*x+891*(y*y)+3861*y+1248 := by
    dsimp [x,y]
    grind
  rw [he]
  omega

-- Scale by the positive denominator 5733000. This verifies
-- A(s,k)-(s-1)/1000 - (388*r/225+2*k/3-1+11/39) >= 0.
theorem affine_margin (r k : Int) (hr : 2 ≤ r) (hk : 1 ≤ k) :
  0 ≤ 956345*r + 208767*k - 1777017 := by
  omega

end QuarticSeries47
#print axioms QuarticSeries47.correction_num
#print axioms QuarticSeries47.affine_margin
