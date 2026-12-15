import Lean

-- Scalar budgets only; the analytic probability theorem is not formalized.
theorem lowerMixedBudget (a s c l : Nat)
    (hs : 2 <= s) (_hcs : c <= s) (hca : 2*c <= s+a) :
    2*(c+1) <= 2*s+a+l := by omega

theorem midpointBudget (a b l s c : Nat)
    (horder : 3 <= a+b+l) (hs : 2*s = a+2*b)
    (hc : c+1 <= a+b)
    (hnear : c+1 = a+b -> a+2*b <= s+2)
    (hpure : b=0 -> c+1=a+b -> a<=s+1) :
    2*(c+1) < 2*(a+b)+l ∨ (a=2 ∧ b=1 ∧ l=0 ∧ s=2 ∧ c=2) := by omega

theorem fullRankSharedBudget (a b l v e z loss : Nat)
    (hsize : v+loss=4*a+6*b)
    (hshared : 2*(a+b)<=e+z) (hmarks : z<=l)
    (hloss : e<=2*loss) :
    2*v <= 2*(3*a+5*b)+l := by omega

theorem pureQuadLowBudget (s v : Nat) (hs : 1<=s)
    (hv : v<=3*s+1) : v<=4*s := by omega

theorem positiveGapBudget (a b l s c v : Nat)
    (hc : c+1<=a+b) (hv : v<=2*s+c+1) :
    2*v <= 4*s+2*(a+b)+l := by omega

theorem exceptionalSixBudget (v : Nat) (hv : v<=6) :
    2*v < 4*2+2*(2+1) := by omega

#print axioms lowerMixedBudget
#print axioms midpointBudget
#print axioms fullRankSharedBudget
#print axioms pureQuadLowBudget
#print axioms positiveGapBudget
#print axioms exceptionalSixBudget
