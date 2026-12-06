import Std

/-! Algebraic core of the rational interior-SOS independent-axis construction.
The monomial indexing/counting, finite absorbing chain, and real Gram-continuity
arguments are in the written proof; these lemmas certify its local identities. -/

theorem midpointSquare (a b : Rat) :
    a*a + b*b - 2*a*b = (a-b)*(a-b) := by grind

theorem redistributionPotential (a b : Int) :
    (a+1)*(a+1)+(b-1)*(b-1)+(a-1)*(a-1)+(b+1)*(b+1)
      = 2*(a*a+b*b)+4 := by grind

theorem redistributionMean (a : Int) : (a+1)+(a-1)=2*a := by omega

theorem lastMixedCount (s : Int) : -2*s+s = -s := by omega

theorem lastSquarefreeCount (s k c : Int) (h : 2*c=k*(k-1)) :
    2*s*c=s*k*(k-1) := by grind

theorem lastBlend (u v w s C beta theta : Rat) :
    u-beta*s*v+theta*C*w =
      (1-theta)*u+theta*(u-s*v+C*w)+(theta-beta)*s*v := by grind

theorem layerBudget (c d A e : Rat) :
    c+d*e = (c-d*A)+d*(A+e) := by grind

#print axioms midpointSquare
#print axioms redistributionPotential
#print axioms redistributionMean
#print axioms lastMixedCount
#print axioms lastSquarefreeCount
#print axioms lastBlend
#print axioms layerBudget
