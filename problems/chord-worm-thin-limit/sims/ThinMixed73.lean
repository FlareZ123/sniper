import Std
namespace ThinMixed73

def H : Rat := 5671 / 20000
def h : Rat := 269 / 1000
def cut : Rat := 21 / 100
def tangentSlope (x : Rat) : Rat := 1 / (4*x) - x
def slope : Rat := tangentSlope H + (H-h)/cut

theorem parameters : 1/4 < h ∧ h < H ∧ 0 < cut ∧ cut < 1/2 ∧
    tangentSlope h ≤ slope := by decide +kernel

theorem exact_saving : (H-h)*cut/2 = (6111 : Rat)/4000000 := by decide +kernel

theorem improvement : (H-h)*cut/2 - (2961 : Rat)/8000000 = (9261 : Rat)/8000000 := by
  decide +kernel

theorem delta_slope : ((H-h)/cut)*cut = H-h := by decide +kernel

theorem shave_line (hi lo m a x k : Rat) (hk : k*a=hi-lo) :
    (hi+m*x)-(lo+(m+k)*x)=k*(a-x) := by grind

theorem tangent_square (x k t : Rat) (hk : 4*x*k=1) :
    (x*(1-t)+k*t)^2-t*(1-t)=(x*(1-t)-k*t)^2 := by grind

-- L/R denote roofs, not the signs of bridge deviations. Any opposite-sign
-- pair obeys the three orientation exclusions if all corresponding tests pass.
theorem four_witness_impossible (pL pR nL nR : Rat)
    (good1 : nL < pR) (good2 : pL < nR)
    (bad1 : pL < 1/2 ∧ 1/2 < nR)
    (bad2 : nL < 1/2 ∧ 1/2 < pR)
    (same : 1/2 ≤ pL ∨ 1/2 ≤ nL) : False := by grind

-- More abstract orientation lemma: hypotheses are consequences of the three
-- pair certificates. Equal apices are excluded by the closed good domain.
theorem mixed_orientation (pL pR nL nR : Rat)
    (good1 : ¬ pR ≤ nL) (good2 : ¬ nR ≤ pL)
    (bad1 : pL ≤ nR → pL < 1/2 ∧ 1/2 < nR)
    (bad2 : nL ≤ pR → nL < 1/2 ∧ 1/2 < pR)
    (same : ¬ (pL ≤ 1/2 ∧ nL ≤ 1/2)) : False := by grind

theorem denominator_identity (A B p r h k U V : Rat) :
    (h+k)*A*B + p*(U-h)*B + r*(V-k)*A =
    ((A-p)*h+p*U)*B + ((B-r)*k+r*V)*A := by grind

#print axioms parameters
#print axioms exact_saving
#print axioms improvement
#print axioms delta_slope
#print axioms shave_line
#print axioms tangent_square
#print axioms four_witness_impossible
#print axioms mixed_orientation
#print axioms denominator_identity
end ThinMixed73
