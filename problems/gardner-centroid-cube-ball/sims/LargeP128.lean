import Std

namespace LargeP128

/-- Lower rational bounds for kappa_n sqrt(n!)/2^n, for n=3,4,
    obtained from pi>31/10, sqrt 6>61/25, sqrt 24>24/5. -/
theorem baseThree : (27/25 : Rat)^3 < (31/10)*(61/25)/6 := by grind

theorem baseFour : (27/25 : Rat)^4 < (31/10)^2*(24/5)/32 := by grind

theorem stepTwo : (27/25 : Rat)^2 < (31/20)*(4/5) := by grind

/-- For n>=3, (n+1)/(n+2)>=4/5, in cross-multiplied form. -/
theorem stepRatio (n : Nat) (hn : 3 ≤ n) : 4*(n+2) ≤ 5*(n+1) := by omega

/-- The selected near-vertex and ball-cap radii are both 1/50. -/
theorem geometricMargin : (209/200 : Rat) < (27/25)*(99/100)*(49/50) := by grind

/-- Exact integer certificate for the exponent 200n. -/
theorem powerMargin : 5000*200^200 < (209:Nat)^200 := by decide

#print axioms baseThree
#print axioms baseFour
#print axioms stepTwo
#print axioms stepRatio
#print axioms geometricMargin
#print axioms powerMargin
end LargeP128

namespace LargeP128

/-- Sharper two-cap slice bound uses (n+1)/(2n)<=2/3 for n>=3. -/
theorem capExponent (n : Nat) (hn : 3 ≤ n) : 3*(n+1) ≤ 4*n := by omega

theorem sharperMargin : (218313/204800 : Rat) = (27/25)*(127/128)*(191/192) := by grind

set_option exponentiation.threshold 512 in
theorem sharperPower : 64^3*384^2*204800^384 < (218313:Nat)^384 := by decide

#print axioms capExponent
#print axioms sharperMargin
#print axioms sharperPower
end LargeP128
