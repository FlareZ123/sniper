import Std

/- Exact algebraic companions to the long-middle-block theorem.
   Gaussian quadrature, the critical-value argument, IFT, and real-root
   persistence remain mathematical prose. No native_decide or sorry. -/
namespace DPVMiddle110
set_option maxHeartbeats 0
set_option maxRecDepth 10000

-- The one-node AM-GM inequality and the two-node completed-square budget.
theorem oneNodeSquare (n y : Rat) :
    (n+(n-2)*y^2)^2-4*n*(n-2)*y^2 = (n-(n-2)*y^2)^2 := by grind

theorem pairTraceSquare (n a b y : Rat) :
    (n-3)*(a^2+b^2)+(a+b)^2 -
      (n-3)*(-2*a*b-2*(n-2)*y*(a+b)-(n-2)*(n-3)*y^2) =
    (n-2)*(a+b+(n-3)*y)^2 := by grind

theorem pairCriticalBudget (n y a b : Rat) :
    2*(y-a)*(b-y) - 2*(n-1)*y*(a+b-2*y) - n*(n-1)*y^2 =
      -2*a*b-2*(n-2)*y*(a+b)-(n-2)*(n-3)*y^2 := by grind

-- Centering the trace of the (K-4)-site Jacobi block.
theorem centerTrace (l s tr beta : Rat) :
    l*(s^2+tr+2*beta)-(l+1)*s^2 = l*(tr+2*beta)-s^2 := by grind

-- Critical-value comparison: at H=0 the derivative in C is x²-2g/B.
-- Here the identity checks the derivative of the reduced Wronskian numerator
-- after division by the nonzero p'' row, clearing the denominator.
theorem levelDerivativeNumerator (x g a b ap bp : Rat) :
    (x*a)*b^2 - (x*b*a + g*ap)*b + g*a*bp = g*(a*bp-ap*b) := by grind

theorem foldCoefficientMatrix (a c z : Rat) :
    (-2*(z^3+c))*6 - (6*z+2*a)*(-6*z^2) = 12*(2*z^3+a*z^2-c) := by grind

def foldg (a c x : Rat) := 2*x^3+a*x^2-c

theorem fold1Nonzero : foldg (-2) (1/4) 0 ≠ 0 := by simp [foldg]; grind

theorem fold3Nonzero : foldg 0 1 0 ≠ 0 := by simp [foldg]; grind

theorem fold5Nonzero : foldg (31/25) (1767/100000) (-3/10) ≠ 0 := by simp [foldg]; grind

-- Leading coefficient left after removal of the cubic term at K=7.
theorem effectiveQuintic (e2 e4 e6 : Rat) :
    e2*(e6-e2*e4)-e4*(e4-e2^2) = e2*e6-e4^2 := by grind

-- The first and third limiting equations imply s=5a/3 (e6>0).
theorem momentLimitBalance (e2 e4 e6 a s u5 : Rat)
    (h : u5 = -(5/3:Rat)*e4*a) :
    s*e6+e2*u5-a*(5/3:Rat)*(e6-e2*e4) = e6*(s-(5/3:Rat)*a) := by
  rw [h]; grind

-- Four-pair example: radii 1,2,3,4 with uniform paired mass.
def e2 : Rat := (1^2+2^2+3^2+4^2)/4
def e4 : Rat := (1^4+2^4+3^4+4^4)/4
def e6 : Rat := (1^6+2^6+3^6+4^6)/4
def h : Rat := e4-e2^2
def b0 : Rat := (5/3:Rat)*(e6-e2*e4)/h
def ell0 : Rat := 21*e2-35*e4/b0

theorem momentConstants : e2=15/2 ∧ e4=177/2 ∧ e6=2445/2 ∧ h=129/4 ∧
    b0>0 ∧ ell0>0 ∧ 35+(35*e4/b0)*(5*e2/(3*h))>0 := by simp [e2,e4,e6,h,b0,ell0]; grind

-- Escaping roots at K=7. The reduced Wronskian is 16 y^6 plus positive even terms.
theorem escapeScale (y c d : Rat) :
    (2*y^3+4*c*y^5)*(20*y^3+42*d*y^5) -
      (4*y^5+6*d*y^7)*(6*y+20*c*y^3) =
       16*y^6+48*d*y^8+48*c*d*y^10 := by grind

#print axioms oneNodeSquare
#print axioms pairTraceSquare
#print axioms pairCriticalBudget
#print axioms centerTrace
#print axioms levelDerivativeNumerator
#print axioms foldCoefficientMatrix
#print axioms fold1Nonzero
#print axioms fold3Nonzero
#print axioms fold5Nonzero
#print axioms effectiveQuintic
#print axioms momentLimitBalance
#print axioms momentConstants
#print axioms escapeScale
end DPVMiddle110
