import Std
namespace RobustCross124

-- Constant clique-replacement gap.
theorem replacementGap (p p' : Rat) (h : p' <= p) :
    p'*(1-2*p')^2/8 <= p/8-p'^2*(1-p')/2 := by grind

-- Approximate clique comparison from the integrated split and star bounds.
theorem cliqueComparison (p S T e root : Rat)
    (hs : S <= p/2+root) (ht : -e <= p-3*S+2*T) :
    p/8-(root+e)/4 <= (p-2*S+T)/2 := by grind

-- Mixed-triple comparison from testing the doubled cross row.
theorem mixedComparison (A Q e root : Rat)
    (ha : -root <= A) (hq : 4*Q <= 2*A+e) :
    -root/2-3*e/4 <= 2*A-3*Q := by grind

-- Normalized cost of the new graphon is asymptotically correct.
theorem editError (h hp h' sigma kap cap x : Rat)
    (hs : hp-h=sigma) (hk : -kap <= x) (hk' : x <= kap)
    (hc : 0 <= cap) (hc' : cap <= sigma/4)
    (he : h'=hp+2*x-2*cap) :
    -(3*sigma/2+2*kap) <= h'-h /\ h'-h <= 3*sigma/2+2*kap := by grind

-- Sum error bound from the squared-mass-weighted local gaps.
theorem errorSum (s r E : Rat) (_hs : 0 <= s) (_hr : 0 <= r)
    (he : E <= (3/8)*r+(7/16)*s) (h1 : s <= 1/4) (h2 : r <= 1/2) :
    E <= 3/16+7/64 := by grind

-- Three-coordinate constrained stationarity obstruction at distinct sizes.
theorem stationaryObstruction (a b c l m : Rat)
    (hab : a < b) (hbc : b < c)
    (ha : 3*a^2=l+2*m*a) (hb : 3*b^2=l+2*m*b)
    (hc : 3*c^2=l+2*m*c) : False := by
  have h1 : (b-a)*(3*(a+b)-2*m)=0 := by grind
  have h2 : (c-b)*(3*(b+c)-2*m)=0 := by grind
  have h3 : b-a ≠ 0 := by grind
  have h4 : c-b ≠ 0 := by grind
  have h5 := (Rat.mul_eq_zero.mp h1).resolve_left h3
  have h6 := (Rat.mul_eq_zero.mp h2).resolve_left h4
  grind

-- Negative second variation at two smaller masses.
theorem smallerMassHessian (a b m : Rat) (h : b < a)
    (hm : 2*m=3*(a+b)) : 2*(6*b-2*m) < 0 := by grind

#print axioms replacementGap
#print axioms cliqueComparison
#print axioms mixedComparison
#print axioms editError
#print axioms errorSum
#print axioms stationaryObstruction
#print axioms smallerMassHessian
end RobustCross124
