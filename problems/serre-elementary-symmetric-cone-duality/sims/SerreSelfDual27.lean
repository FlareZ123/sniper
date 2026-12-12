import Std

namespace SerreSelfDual27

def s1 (a b c d : Rat) : Rat := a+b+c+d
def s2 (a b c d : Rat) : Rat := a*b+a*c+a*d+b*c+b*d+c*d
def s3 (a b c d : Rat) : Rat := a*b*c+a*b*d+a*c*d+b*c*d

theorem sharpWitness :
    s1 (-1) 3 3 3 = 8 ∧ s2 (-1) 3 3 3 = 18 ∧ s3 (-1) 3 3 3 = 0 := by decide +kernel

theorem dualNotPrimal :
    s1 (-1) 5 1 3 = 8 ∧ s3 (-1) 5 1 3 = -8 ∧
    (-1 : Rat) + (1/8)*8 = 0 ∧
    (5 : Rat) + (1/8)*8 = 6 ∧
    (1 : Rat) + (1/8)*8 = 2 ∧
    (3 : Rat) + (1/8)*8 = 4 ∧
    (2 : Rat)^2 + (-2 : Rat)^2 ≤ (4 : Rat)^2 := by decide +kernel

-- Deletion to Gamma_2: Newton inequality controls the deleted third coefficient.
-- Here S=deleted first sum, T=deleted second sum, U=deleted third sum.
-- The standard Newton inequality implies S*U <= T*T when S>0.
theorem deletionContradiction (a S T U : Rat)
    (hS : 0 < S) (hT : T < 0) (h2 : 0 ≤ a*S+T)
    (hN : S*U < T*T) : a*T+U < 0 := by
  have h := Rat.mul_nonneg h2 (show 0 ≤ -T by grind)
  have h3 : S*(a*T+U) < 0 := by grind
  by_cases hn : a*T+U < 0
  · exact hn
  · have h4 := Rat.mul_nonneg (show 0 ≤ S by grind) (show 0 ≤ a*T+U by grind)
    grind

-- Hessian coefficient identity, in cross-multiplied form.
theorem hessianCoeff (n k S T D : Rat) :
    k*k*(n-1)*S*T-k*(k-1)*n*(S*T-D) =
      k*(k-1)*n*D+k*(n-k)*S*T := by grind

#print axioms sharpWitness
#print axioms dualNotPrimal
#print axioms deletionContradiction
#print axioms hessianCoeff
end SerreSelfDual27
