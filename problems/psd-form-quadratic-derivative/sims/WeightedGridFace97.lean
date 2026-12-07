import Lean

namespace WeightedGridFace97

-- All declarations below check polynomial or scalar parts over integers;
-- the real polynomial, Bezout, and convex cone proof is in the manuscript.
def F (a b c d e u v : Int) : Int :=
  e^2*((a-c)*u-(b-d)*v) + 2*e*((a+c)*u^2-(b+d)*v^2) +
  (u^2-v^2)*((a-c)*u+(b-d)*v)

theorem rowOne (a b c d u v : Int) :
  F a b c d (u+v) u v = 4*(u+v)*(a*u^2-b*v^2) := by grind [F]

theorem rowTwo (a b c d u v : Int) :
  F a b c d (-(u+v)) u v = -4*(u+v)*(c*u^2-d*v^2) := by grind [F]

theorem oppositeOne (a b c d u v : Int) :
  F a b c d (u-v) u v = 4*(u-v)*(a*u^2-d*v^2) := by grind [F]

theorem oppositeTwo (a b c d u v : Int) :
  F a b c d (v-u) u v = -4*(u-v)*(c*u^2-b*v^2) := by grind [F]

theorem sameColOne (a b c d x y : Int) :
  F a b c d (x-y) (x+y) 0 = 4*(x+y)*(a*x^2-c*y^2) := by grind [F]

theorem sameColTwo (a b c d x y : Int) :
  F a b c d (x-y) 0 (x+y) = -4*(x+y)*(b*x^2-d*y^2) := by grind [F]

theorem leadingCoefficients (e L Q K : Int) :
  (e^2*L+2*e*Q+K)^2 = e^4*L^2+4*e^3*L*Q+e^2*(4*Q^2+2*L*K)+4*e*Q*K+K^2 := by grind

theorem pairHessian (d1 d2 y1 y2 : Int) :
  2*(d1^2*y1^2+d2^2*y2^2)-(d1*y1+d2*y2)^2 = (d1*y1-d2*y2)^2 := by grind

theorem oppositeCoefficient (A q : Int) (hA : 0 < A) (h1 : q = -A) (h2 : q = A) : False := by omega

theorem threeDifferences : (2 : Int)*3-3^2 = -3 := by decide

theorem evenQuarticContradiction : (4 : Int)*(3-2*3) = -12 := by decide

#print axioms rowOne
#print axioms rowTwo
#print axioms oppositeOne
#print axioms oppositeTwo
#print axioms sameColOne
#print axioms sameColTwo
#print axioms leadingCoefficients
#print axioms pairHessian
#print axioms oppositeCoefficient
#print axioms threeDifferences
#print axioms evenQuarticContradiction

end WeightedGridFace97
