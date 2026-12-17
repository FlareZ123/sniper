import Std

namespace ScherbakTailSum39

-- The exact rational right-endpoint lower Riemann sum:
-- (1/16) sum_{i=1}^{31}(1-(10*(i/16)^2/9+(i/16)/13)/16)^16 > 3/4.
-- Cleared common denominator 16*479232^16, all numerators positive.
def gridNumerator (i : Nat) : Nat := 479232 - 130*i*i - 144*i
set_option maxRecDepth 10000 in
set_option maxHeartbeats 1000000 in
theorem riemann_margin :
    12*479232^16 < ((List.range 31).map (fun i => gridNumerator (i+1)^16)).sum := by decide

theorem grid_positive (i : Nat) (hi : i ≤ 31) : 0 < gridNumerator i := by
  have h1 : i*i ≤ 31*31 := Nat.mul_le_mul hi hi
  have h2 := Nat.mul_le_mul_left 130 h1
  have h3 := Nat.mul_le_mul_left 144 hi
  unfold gridNumerator
  rw [Nat.mul_assoc]
  omega

-- b>=360 implies sqrt(2(b+1))/b < 1/13.
theorem b_scale (b : Int) (hb : 360 ≤ b) : 338*(b+1) < b*b := by
  have h : 0 ≤ (b-360)*(b+22) := Int.mul_nonneg (by omega) (by omega)
  have he : b*b-338*(b+1) = (b-360)*(b+22)+7582 := by grind
  omega

-- Small tail scales and large tail scales both contradict beta lower bound.
theorem small_scale : (37:Nat)+1280 < 47*37 := by decide
theorem sqrt_eighteen : (106:Nat)^2 < 18*25^2 := by decide
theorem large_scale : (159+100*45:Nat)*72 < 47*45*159 := by decide

-- a=5 residual b=6..359 and b<c<5(b+4).
set_option maxRecDepth 10000 in
theorem a5_count : (List.range 354).foldl (fun s i => s+4*(i+6)+19) 0 = 265146 := by decide

theorem a5_cutoff : max (72*5) (9*5^2) = (360:Nat) := by decide
theorem a5_max_c : 5*(5+359-1)-1 = (1814:Nat) := by decide

#print axioms riemann_margin
#print axioms grid_positive
#print axioms b_scale
#print axioms small_scale
#print axioms sqrt_eighteen
#print axioms large_scale
#print axioms a5_count
#print axioms a5_cutoff
#print axioms a5_max_c
end ScherbakTailSum39
