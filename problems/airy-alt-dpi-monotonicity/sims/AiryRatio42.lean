import Std
set_option maxHeartbeats 0
namespace AiryRatio42

theorem cone_rank_arith (n : Int) (hn : 1 ≤ n) :
 (2*n-1)*(n+1)^2 > (2*n+1)*n^2 := by
 have hp : 0 ≤ (n-1)*(n+1) := Int.mul_nonneg (by omega) (by omega)
 have he : (2*n-1)*(n+1)^2 - (2*n+1)*n^2 = 2*((n-1)*(n+1))+1 := by grind
 omega

theorem mixed_ratio_polynomial (m : Int) (hm : 2 ≤ m) :
 (m+1)^2*(m^2-1)-m^4 = 2*m^3-2*m-1 ∧ 0 < 2*m^3-2*m-1 := by
 constructor
 · grind
 · have hm0 : 0 ≤ m := by omega
   have hs : 0 ≤ m^2 := by simpa [Int.pow_succ] using Int.mul_nonneg hm0 hm0
   have hp : 0 ≤ m^2+2*m+3 := by omega
   have h1 : 0 ≤ (m-2)*(m^2+2*m+3) := Int.mul_nonneg (by omega) hp
   have he : 2*m^3-2*m-1 = 2*((m-2)*(m^2+2*m+3))+11 := by grind
   omega

theorem mixed_ratio_squares (m x y z : Rat) (hx : x^2=m-1) (hy : y^2=m+1) (hz : z^2=m+3) :
 ((m+1)*x+y)^2-(m*z)^2=2*((m+1)*x*y-m^2) := by grind

theorem product_square (m x y : Rat) (hx : x^2=m-1) (hy : y^2=m+1) :
 ((m+1)*x*y)^2-m^4=2*m^3-2*m-1 := by grind

#print axioms cone_rank_arith
#print axioms mixed_ratio_polynomial
#print axioms mixed_ratio_squares
#print axioms product_square
end AiryRatio42
