import Std
namespace OrbitGap5

-- At s=1, (b)_m/(2b)_m times the beta-tail increment ratio
-- simplifies to b/(2^(m-1)*(2*b+m-1)). Index k=m-1 below.
def gapTerm (b : Rat) (k : Nat) : Rat :=
  b / ((2:Rat)^k * (2*b+k)) *
    (1 + b/(b+1)*(1 + b*(k+1)/(2*b+k+1)))

def gapSum (b : Rat) : Nat → Rat
  | 0 => 0
  | n+1 => gapSum b n + gapTerm b n

def cutoff : Rat := 109/10

def p12 : Rat := gapSum (cutoff+1) 12

-- Exact squared inequality using pi < 22/7 and the gamma ratio lower bound.
theorem cutoffMargin :
    (cutoff*p12)^2 > (22/7:Rat)*(cutoff+3/2)*
       (2*(2+1/cutoff)*(1+1/cutoff))^2 := by decide +kernel

theorem cutoffMarginQuantitative :
    (cutoff*p12)^2 - (22/7:Rat)*(cutoff+3/2)*
       (2*(2+1/cutoff)*(1+1/cutoff))^2 > 3/5 := by decide +kernel

-- Cross-multiplied monotonicity of the factors in the real proof.
theorem bFractionMono (b B k : Rat) (hb : b ≤ B) (hk : 0 ≤ k) :
    b*(2*B+k) ≤ B*(2*b+k) := by
  have h := Rat.mul_nonneg (by grind : 0 ≤ B-b) hk
  grind

theorem scaledRootMono (a A : Rat) (ha : 0 ≤ a) (hA : a ≤ A) :
    a*a*(A+3/2) ≤ A*A*(a+3/2) := by
  have h := Rat.mul_nonneg (by grind : 0 ≤ A-a) (Rat.mul_nonneg ha (by grind : 0 ≤ A))
  have h2 := Rat.mul_nonneg (by grind : 0 ≤ A-a) (by grind : 0 ≤ A+a)
  grind

-- The s=1 cancellation in the two-stage hypoexponential integral.
theorem hypoexponentialNumerator (a m : Rat) :
    (a+2)*(2*a+2+m) - (a+1)*(2*a+2) = 2*a+2+(a+2)*m := by grind

#print axioms cutoffMargin
#print axioms cutoffMarginQuantitative
#print axioms bFractionMono
#print axioms scaledRootMono
#print axioms hypoexponentialNumerator
end OrbitGap5
