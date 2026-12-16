import Std

set_option maxHeartbeats 800000

-- Eliminate the deletion order in the common-divisor congruence.
theorem commonDivisorIdentity (B D k s t J c : Int)
    (hD : B*D=k*s+1) (hH : D*D*t=J*s*s+c) :
    B*B*c=(t*k*k-B*B*J)*s*s+2*t*k*s+t := by
  grind

-- Exact resonant product. The divisor of F(D) then divides a
-- constant depending only on the rank, not on the prime or digits.
theorem resonantIdentity (B D k s : Int) (hD : B*D=k*s+1) :
    4*B*B*(D-1)*(D-2) - (1-2*B)*(1-4*B) =
      (2*k*s+1)*(2*k*s+3-6*B) := by
  grind

-- Inequality in the negative coefficient case, using t*k^2 <= X-1.
theorem negativeCoefficientBound (X s tk t : Int)
    (hX : 1 <= X) (hs : 2*X <= s) (htk : tk <= X-1)
    (ht : t <= X-1) : s*s >= 2*tk*s+t := by
  have h1 : 0 <= s := by omega
  have h2 : 0 <= s-2*X := by omega
  have h3 : 0 <= s-2*X+2 := by omega
  have h4 : 0 <= s*(s-2*X) := Int.mul_nonneg h1 h2
  have h5 : 0 <= 2*(X-1-tk)*s := Int.mul_nonneg (by omega) h1
  grind

-- Rank two: the two signed coordinate bounds and the cubic bound
-- yield the numerical contradiction with the inherited denominator barrier.
theorem rankTwoTerminal (L s : Int)
    (hL1 : 1 <= L) (hL : L < 11) (hs : s < 8*L*L)
    (hbar : 1862 <= s) : False := by
  have h1 : 0 <= 10-L := by omega
  have h2 : 0 <= 10+L := by omega
  have h3 := Int.mul_nonneg h1 h2
  grind

#print axioms commonDivisorIdentity
#print axioms resonantIdentity
#print axioms negativeCoefficientBound
#print axioms rankTwoTerminal
