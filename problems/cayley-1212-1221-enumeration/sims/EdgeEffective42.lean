import Std

namespace EdgeEffective42

-- Exact scalar identities underlying the finite-total cancellation estimates.
theorem boundaryRatioNumerator (t h : Int) :
    (2*t-h+1)*(2*t-h+2)*(t+2)*(t+h+1)
      - (2*t+h+1)*(2*t+h+2)*(t+1)*(t-h+2)
    = -h*(-2*h*h*t-3*h*h+4*h*t+3*h+6*t*t+12*t+6) := by
  grind

theorem decrementRatioNumerator (t i : Int) :
    (2*t-i)*(2*t-i+1)*(t+1)*(t+i+1)
      - (2*t+i+1)*(2*t+i+2)*t*(t-i+1)
    = -i*(-2*i*i*t-i*i+i*t+4*t*t+5*t+1) := by
  grind

theorem ratioDifference (x y q : Int) :
    (2*y+q)*(2*y+q+1)*x*(x+q+1)
      - (2*x+q)*(2*x+q+1)*y*(y+q+1)
    = (y-x)*(2*(x+q+1)*(y+q+1)-(q+1)*(q+2)*(x+y+q+1)) := by
  grind

theorem symmetricProductDifference (p r ux uy vx vy : Int) :
    2*(p*vy+r*uy-p*ux-r*vx)
    = (p+r)*(vy-vx+uy-ux)+(p-r)*(vy+vx-uy-ux) := by
  grind

theorem centralLowerRatio (t : Int) :
    (2*t+1)*(2*t+1)-4*t*(t+1)=1 := by
  grind

theorem centralUpperRatio (t : Int) (ht : 0 ≤ t) :
    (2*t+1)*(2*t+1)*(t+2) ≤ 4*(t+1)*(t+1)*(t+1) := by
  have hid : 4*(t+1)*(t+1)*(t+1)-(2*t+1)*(2*t+1)*(t+2)=3*t+2 := by grind
  omega

theorem baseGapNumerator (m b : Int) :
    (2*b-1)*(m+1)-b*(2*m+1)=b-m-1 := by
  grind

theorem baseGapLower (m d : Int) (hm : 0 ≤ m) (hd : 1 ≤ d) :
    2*(m+d+1)-1 ≤ d*(2*m+3) := by
  have h : 0 ≤ (d-1)*(2*m+1) := Int.mul_nonneg (by omega) (by omega)
  grind

theorem modeCorrectionLower (i : Int) (hi : 4 ≤ i) :
    i*i ≤ 4*(i-1)*(i-2) := by
  have h : 0 ≤ (i-4)*(3*i) := Int.mul_nonneg (by omega) (by omega)
  grind

theorem lowerShiftNumerator (x y i : Int) (hxy : x ≤ y) (hi : 2*i ≤ x) :
    3*(x+y) ≤ 4*(x+y-i+1) := by omega

theorem upperShiftDenominator (x i : Int) (hx : 10 ≤ x) (hi : 2*i ≤ x) :
    10*(x+1) ≤ 11*x ∧ 5*(x+i+1) ≤ 8*x := by omega

theorem positiveGapFactor (x d : Int) (hx : 0 ≤ x) (hd : 1 ≤ d) :
    x+d ≤ d*(x+1) := by
  have h : 0 ≤ (d-1)*x := Int.mul_nonneg (by omega) hx
  grind

-- Coarse rational-height cutoff: the geometric factor (3/4)^4 is <1/3.
theorem geometricFourth : 3*3^4 < (4:Nat)^4 := by decide

theorem cutoffPower (n : Nat) : 4*(n+2)*(2*(n+2)+1) < 3^(3*(n+2)) := by
  induction n with
  | zero => decide
  | succ n ih =>
    have he : 3*(n.succ+2)=3*(n+2)+3 := by omega
    rw [he, Nat.pow_add]
    have h1 : 4*(n.succ+2)*(2*(n.succ+2)+1) ≤ 27*(4*(n+2)*(2*(n+2)+1)) := by grind
    have h2 := Nat.mul_lt_mul_of_pos_left ih (show 0 < 27 by decide)
    grind

theorem bandConstants : 4^2*32 < (24:Nat)^2 ∧ 9^2*32 < (64:Nat)^2 ∧
    2000 < (49:Nat)^2 ∧ 28*26^2 < (20000:Nat) := by decide

-- Nonasymptotic separated-edge estimates: all are denominator-cleared.
theorem lowerSmallProductSum (i a : Int) (hi : 2 ≤ i) (ha : i*i ≤ a) :
    3*(i-1)*(i-2) ≤ 2*(2*a-i) := by
  have hp : 0 ≤ i*i := Int.mul_nonneg (by omega) (by omega)
  grind

theorem upperSmallProductSum (i a : Int) (hi : 2 ≤ i) (ha : i*i ≤ a) :
    2*i*(i+1) ≤ 3*a := by
  have hp : 0 ≤ i*(i-2) := Int.mul_nonneg (by omega) (by omega)
  grind

theorem lowerStepAtMostHalf (t i : Int) (hi : 1 ≤ i) :
    2*(t-i) ≤ 2*t-i-1 := by omega

theorem lowerStepSevenFifteenths (t i : Int) (hi : 8*i ≤ t) :
    7*(2*t-i-1) ≤ 15*(t-i) := by omega

theorem upperStepNineFifths (t i : Int) (ht : 8 ≤ t) (hi : 8*i ≤ t) :
    4*(t+i+1) ≤ 5*t := by omega

theorem separatedStepGap : 19*25 < (21:Nat)*24 := by decide

#print axioms boundaryRatioNumerator
#print axioms decrementRatioNumerator
#print axioms ratioDifference
#print axioms symmetricProductDifference
#print axioms centralLowerRatio
#print axioms centralUpperRatio
#print axioms baseGapNumerator
#print axioms baseGapLower
#print axioms modeCorrectionLower
#print axioms lowerShiftNumerator
#print axioms upperShiftDenominator
#print axioms positiveGapFactor
#print axioms geometricFourth
#print axioms cutoffPower
#print axioms bandConstants
#print axioms lowerSmallProductSum
#print axioms upperSmallProductSum
#print axioms lowerStepAtMostHalf
#print axioms lowerStepSevenFifteenths
#print axioms upperStepNineFifths
#print axioms separatedStepGap

end EdgeEffective42
