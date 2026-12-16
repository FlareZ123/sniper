import Lean
set_option warningAsError true

-- Algebraic core only; no Fourier or logarithm calculus is formalized here.
namespace QuotientFourierCritic

theorem factorExpand (p c : Rat) :
    1 - c * p * (1-p) = 1 - c*p + c*p*p := by grind

theorem factorSecondDifference (p c h : Rat) :
    (1-c*(p+h)*(1-p-h)) + (1-c*(p-h)*(1-p+h)) -
      2*(1-c*p*(1-p)) = 2*c*h*h := by grind

theorem pairedCurvature (p c d : Rat) :
    c*(1-d*p*(1-p)) + d*(1-c*p*(1-p)) +
      c*d*(1-2*p)*(1-2*p) =
      c+d+c*d*(1-6*p+6*p*p) := by grind

theorem squareSplit (k : Rat) : k + k*(k-1) = k*k := by grind

theorem smallBiasCross (p : Rat) (hp : p ≤ 1/4) :
    1/2 ≤ 1-2*p := by grind

theorem lowModeBudget (m L M : Rat) (h : L*M = m) :
    2*L*M = 2*m := by grind

theorem errorDominates (q e h : Rat) (_hq : 0 ≤ q)
    (he : e ≤ q/2) (hh : h = -q + e) : h ≤ -q/2 := by grind

theorem negativeCurvature (q h : Rat) (hq : 0 < q)
    (hh : h ≤ -q/2) : h < 0 := by grind

#print axioms factorExpand
#print axioms factorSecondDifference
#print axioms pairedCurvature
#print axioms squareSplit
#print axioms smallBiasCross
#print axioms lowModeBudget
#print axioms errorDominates
#print axioms negativeCurvature
end QuotientFourierCritic
