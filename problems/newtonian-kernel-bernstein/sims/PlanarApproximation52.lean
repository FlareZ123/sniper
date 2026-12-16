import Std

namespace PlanarApproximation52

-- Algebra for the critical-line approximation space result. These are exact
-- rational identities/inequalities, not a formalization of Besov spaces.
-- a=1/p, b_i=1/tau_i.
theorem commonFrameWeight (a b0 b1 s0 s1 : Rat)
    (h0 : b0=a+s0) (h1 : b1=a+s1) :
    s0+1/2-b0=s1+1/2-b1 := by grind

theorem interpolationLine (a b0 b1 s0 s1 theta : Rat)
    (h0 : b0=a+s0) (h1 : b1=a+s1) :
    (1-theta)*b0+theta*b1=a+((1-theta)*s0+theta*s1) := by grind

theorem geometricGaps (s s0 s1 theta : Rat)
    (hs : s=(1-theta)*s0+theta*s1) :
    s-s0=theta*(s1-s0) ∧ s1-s=(1-theta)*(s1-s0) := by
  constructor <;> grind

theorem generalAbsorptionExponent (a b c theta : Rat)
    (h : c=theta*b+(1-theta)*a) :
    b-c=(1-theta)*(b-a) := by grind

theorem derivativeWeight (a b k s gamma : Rat)
    (hb : b=a+s) (hg : gamma=k+a) : gamma-b=k-s := by grind

theorem dyadicDictionaryBudget (j : Nat) :
    2^j + 2^(j+1) ≤ 2^(j+2) := by
  simp only [Nat.pow_succ]
  omega

#print axioms commonFrameWeight
#print axioms interpolationLine
#print axioms geometricGaps
#print axioms generalAbsorptionExponent
#print axioms derivativeWeight
#print axioms dyadicDictionaryBudget
end PlanarApproximation52
