import Std
namespace ZigzagMixed77

-- All statements are cleared-denominator integer identities or inequalities.
theorem pairedConstant (j k m : Int) (h : j+k=m-1) :
    4*m*(j+1)*(k+1) - (m+1)*((2*k+1)*(j+1)+(2*j+1)*(k+1)) =
      (j-k)*(j-k) := by grind

theorem pairedCross (m k : Int) (hm : 1 ≤ m) (hk : 0 ≤ k) :
    0 ≤ 4*m*(k+1)-(m+1)*(2*k+1) := by
  have h : 0 ≤ (2*k+1)*(m-1) := Int.mul_nonneg (by omega) (by omega)
  grind

theorem comparisonU (m : Int) :
    m*(3*m-1)-(m+1)*(2*m-1)=(m-1)*(m-1) := by grind

theorem comparisonConstant (m : Int) :
    m*(4*m*m-m-1)-(m+1)*2*(2*m-1)*(m-1)=m*m+3*m-2 := by grind

theorem evenMultiplier (m : Int) :
    2*(2*m-1)*(m-1)+m=4*m*m-5*m+2 := by grind

theorem dominanceConstantBound (m : Int) (hm : 2 ≤ m) :
    m*m+3*m-2 ≤ 8*(m-1)*(m-1) := by
  have h : 0 ≤ (m-2)*(7*m-5) := Int.mul_nonneg (by omega) (by omega)
  grind

theorem derivativeEvenEndpoint (m : Int) :
    2*(3*m-1)*(2*m-1)-6*(2*m-1)*(m-1)-3*m = 5*m-4 := by grind

theorem derivativeOddEndpoint (m : Int) : 2*(2*m-1)-3*m=m-2 := by omega

theorem tConversion (t a : Int) :
    (t+a)*(2*t+1)=2*t*(t+1)+(2*a-1)*t+a := by grind

theorem quadraticEndpoint (t a b : Int) :
    a*a*(t*t+t+b) = b*(t+a)*(t+a)+(a-2*b)*t*(t+a)+(a*a-a+b)*t*t := by grind

#print axioms pairedConstant
#print axioms pairedCross
#print axioms comparisonU
#print axioms comparisonConstant
#print axioms evenMultiplier
#print axioms dominanceConstantBound
#print axioms derivativeEvenEndpoint
#print axioms derivativeOddEndpoint
#print axioms tConversion
#print axioms quadraticEndpoint
end ZigzagMixed77
