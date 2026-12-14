import Std
namespace DenseFour61

-- Algebra of the two outer refunds. No assumption about the central debt.
theorem refund_identity (F G C D r : Rat) :
    C*D = r*r*F*G-r*(r*F-C)*G-r*F*(r*G-D)+(r*F-C)*(r*G-D) := by
  grind

-- Explicit count after replacing the two debts by transported defects and
-- spending g copies of their disjoint positive double-merge term.
theorem refunded_sum (F G C D r d e g z : Rat) :
    z*F*G-d*C*G-e*F*D+g*C*D =
      (z-r*(d+e)+g*r*r)*F*G +
      (d-g*r)*(r*F-C)*G + (e-g*r)*F*(r*G-D) +
      g*(r*F-C)*(r*G-D) := by
  grind

-- The degree-two lift of both copies of the coarse debt has exactly the
-- required low coefficient and the indicated higher coefficient returns.
theorem first_lift (t s U V r K B C Q E H M : Rat)
    (h : B=2*M-r*K) :
    t*(K*s^2+C*t*s+Q*t^2)*(r*U-V)+t*(B*s^2+H*t*s+E*t^2)*U =
      t*s^2*(2*M*U-K*V)+t^2*s*((r*C+H)*U-C*V)+
      t^3*((r*Q+E)*U-Q*V) := by
  grind

-- Uniform scalar margins at m>=30, after monotonicity reduction.
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem merge_ratios :
    (27/256 : Rat)*(71/70)^3*(50/49)^4 < 1/8 ∧
    (4/27 : Rat)*(41/40)*(70/69)^3 < 1/6 ∧
    (4 : Rat)/(23/10)^3 < 1/3 := by decide +kernel

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem lifting_margins :
    (11/120 : Rat)<1/9 ∧
    (4/90 : Rat)+1/8+9/(2*30^2)+1/(8*30)+4/30^4 < 1/5 ∧
    (44/90 : Rat)+2+8/120 < 3 ∧
    (2/(9*30) : Rat)+1/16+2/30^3 < 1 ∧
    (1/(9*30) : Rat)+2/30^3 < 1/2 ∧
    ((1+16*30)/30^4 : Rat) < 1/100 ∧
    ((8/5 : Rat)+1/100+11/10+1/100)/3 < 1 ∧
    2*((8/5 : Rat)+1/100)/6 < 1 := by decide +kernel

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem final_margins :
    (3*30/(10*30-8) : Rat) < 31/100 ∧
    (2/7 : Rat)+31/200+1/(2*30^3)+(2/7)*(31/(100*30)+1/30^4) < 9/20 ∧
    (9/16 : Rat)*(31/100+4/30^3) < 9/50 := by decide +kernel

-- Clearing the final positive denominators for 3k<=2m-1 gives this
-- integer inequality. The shift by 30 exposes a positive quadratic.
theorem final_polynomial (m : Int) (hm : 30 ≤ m) :
    0 < 1872*m*m-16560*m-4032 := by
  have hy : 0 ≤ m-30 := by omega
  have hy2 := Int.mul_nonneg hy hy
  have h1 := Int.mul_nonneg (by decide : (0 : Int) ≤ 1872) hy2
  have h2 := Int.mul_nonneg (by decide : (0 : Int) ≤ 95760) hy
  have heq : 1872*m*m-16560*m-4032 = 1872*((m-30)*(m-30))+95760*(m-30)+1183968 := by
    grind
  rw [heq]
  omega

end DenseFour61
#print axioms DenseFour61.refund_identity
#print axioms DenseFour61.refunded_sum
#print axioms DenseFour61.first_lift
#print axioms DenseFour61.merge_ratios
#print axioms DenseFour61.lifting_margins
#print axioms DenseFour61.final_margins
#print axioms DenseFour61.final_polynomial
