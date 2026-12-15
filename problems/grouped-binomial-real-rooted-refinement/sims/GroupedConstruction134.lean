import Std

/-! Algebraic components of the large-input-width rational construction.
    Entropy, real logarithms, binomial sums and real-root existence are not formalized. -/
namespace GroupedConstruction134

def rate (V s eps ell t : Rat) : Rat :=
  V + s*t + eps*t*(ell-t)

theorem slopeFormula (V s eps ell t : Rat) :
    rate V s eps ell t - rate V s eps ell (t-1) =
      s + eps*(ell-2*t+1) := by
  unfold rate
  grind

theorem interiorGap (V s eps ell t : Rat) :
    2*rate V s eps ell t -
      rate V s eps ell (t-1) - rate V s eps ell (t+1) = 2*eps := by
  unfold rate
  grind

theorem junctionGap (sL sR dL dR g B : Rat)
    (hs : g ≤ sL-sR) (hl : dL ≤ B) (hr : dR ≤ B) :
    g-2*B ≤ (sL-dL)-(sR+dR) := by grind

theorem errorSecondDifference (x y z lo hi : Rat)
    (hy : lo ≤ y) (hx : x ≤ hi) (hz : z ≤ hi) :
    -2*(hi-lo) ≤ 2*y-x-z := by grind

theorem combinedGap (a b c g L h : Rat)
    (ha : g ≤ a) (hb : -2*L ≤ b) (hc : -2*h ≤ c)
    (strict : 2*L+4*h < g) :
    2*h < a+b+c := by grind

theorem finalBudget (a b : Rat) (ha : 0 ≤ a) (hb : 0 < b) :
    14*a+54*b < 32*a+128*b := by grind

#print axioms slopeFormula
#print axioms interiorGap
#print axioms junctionGap
#print axioms errorSecondDifference
#print axioms combinedGap
#print axioms finalBudget

end GroupedConstruction134
