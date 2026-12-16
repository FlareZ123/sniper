import Std
namespace ScherbakFixedGaps146

-- General limiting elimination polynomial, with all absent indices interpreted as zero.
def coeff (k l j : Int) : Int :=
  if j < 0 then 0 else if j < k then -l * (j+1)
  else if j < k+l-1 then -k * (k+l-1-j) else 0

set_option maxHeartbeats 0 in
theorem triangularSecondDifference (k l j : Int) (hk : 0 < k) (hl : 0 < l) :
    coeff k l j - 2*coeff k l (j-1) + coeff k l (j-2) =
      (if j=0 then -l else if j=k then k+l else if j=k+l then -k else 0) := by
  unfold coeff
  repeat' (first | omega | split)
  all_goals
    first
    | have hj : j = k+1 := by omega
      have hl2 : l = 2 := by omega
      grind
    | have hj : j = k+l-1 := by omega
      grind
    | grind

-- Elimination's first-order numerator before cancellation of the two geometric sums.
theorem firstOrderNumerator (k l X Y : Int) :
    -l*(1-X)*(1-Y) + ((1-X)*(-l*Y)-(1-Y)*(-k*X)) =
      -l+(k+l)*X-k*X*Y := by grind

-- Exact second-difference decomposition used in the weighted variation lemma.
theorem adjacentDifference (j x y : Int) :
    (j+1)*x*y-2*j*x+j-1 = (j+1)*x*(y-x)-2*(1-x)+(j+1)*(1-x)^2 := by grind

-- Rational inequalities in the exponential exclusion lemma; all comparisons are exact.
theorem exponentialConstants :
    (65:Int)^2 * (4*7^2) > 22^2 * 24^2 ∧
    ((65:Int)^2-24^2)^2 > 40 * 24^4 ∧
    (4:Int)*22^2 < 48*7^2 := by decide

-- Coefficient identity for the shifted quartic, used for the complete (3,3) case.
theorem quarticShift (a b c d e z : Int) :
    a*(3*z-1)^4+3*b*(3*z-1)^3+9*c*(3*z-1)^2+27*d*(3*z-1)+81*e =
    81*a*z^4+(81*b-108*a)*z^3+(54*a-81*b+81*c)*z^2+
    (-12*a+27*b-54*c+81*d)*z+(a-3*b+9*c-27*d+81*e) := by grind

#print axioms triangularSecondDifference
#print axioms firstOrderNumerator
#print axioms adjacentDifference
#print axioms exponentialConstants
#print axioms quarticShift
end ScherbakFixedGaps146
