import Lean

/- Exact algebraic cores for real-quintic convex-root topology.
   These rational polynomial identities support, but do not formalize, the
   real-analytic root geometry and topological argument in the manuscript. -/
namespace QuinticConvex63

def p (A r : Rat) : Rat := A + 5*r^2/8
def q (A B r : Rat) : Rat := B + A*r/2 + 5*r^3/8
def shift (A B r : Rat) : Rat := 13*A*r^2/16 + 3*B*r/4 + 205*r^4/256

theorem centeredQuotient (A B C r y : Rat) :
  let x := y-r/4
  x^4 + r*x^3 + (A+r^2)*x^2 + (B+A*r+r^3)*x + (C+B*r+A*r^2+r^4)
    = y^4 + p A r*y^2 + q A B r*y + C + shift A B r := by
  dsimp [p,q,shift]
  grind

theorem pairedQuartic (t b d y : Rat) :
  ((y+t)^2+b)*((y-t)^2+d) =
  y^4+(b+d-2*t^2)*y^2+2*t*(d-b)*y+(t^2+b)*(t^2+d) := by grind

theorem pairedConstant (t b d : Rat) :
  (t^2+b)*(t^2+d) = ((b+d-2*t^2)/2+2*t^2)^2-(d-b)^2/4 := by grind

theorem upperBoundary (A B : Rat) :
  (p A 1/2+2*(5/4:Rat)^2)^2-(q A B 1)^2/25-shift A B 1
    = (6*A^2-A*B-B^2+65*A-20*B+275)/25 := by
  unfold p q shift
  grind

theorem lineBoundary (k t M : Rat) :
  let b := M*(k+t)^2
  let d := M*(k-t)^2
  let P := b+d-2*t^2
  (t^2+b)*(t^2+d) = (P/2-2*M*t^2)^2+4*M*k^2*t^2 := by
  dsimp
  grind

-- The collinear-support bound, multiplied by r^2 to clear divisions.
theorem collinearFormula (A B r : Rat) :
  (r*p A r/2+q A B r/5)^2-(5*r^3/8)*q A B r-r^2*shift A B r
    = (3*A*r+B)^2/25-3*A*r^4/5-6*B*r^3/5-r^6 := by
  unfold p q shift
  grind

theorem negativeDerivativeBoundary (b V x : Rat) :
  5*(x+b)*(x-3*b)*((x+b)^2+V) =
  5*x^4+3*(5*V/3-10*b^2)*x^2+2*(-5*V*b-20*b^3)*x-15*V*b^2-15*b^4 := by
  grind

def D (r V : Rat) : Rat :=
  (r-1)^2*V^2+(r^3*(6-r)+3*r^2+4*r+8)*V-(r-4)*(r+1)^3*(r^2+r+4)

theorem compareBoundary (r V : Rat) :
  let A := 5*V/3-10
  let B := -5*V-20
  let C := -15*V-15
  (3*A*r+B)^2/25-3*A*r^4/5-6*B*r^3/5-r^6-C*r^2 = D r V := by
  dsimp [D]
  grind

theorem qAtBoundary (r V : Rat) :
  q (5*V/3-10) (-5*V-20) r = 5*(r^3/8-r-4+V*(r/6-1)) := by
  unfold q
  grind

theorem numeratorFactor (r : Rat) :
  r^3-8*r-32 = (r-4)*(r^2+4*r+8) := by grind

theorem thresholdFactor (r : Rat) :
  let N := 3*(r-4)*(r^2+4*r+8)
  let d := 6-r
  (r-1)^2*N^2+4*d*N*(r^3*(6-r)+3*r^2+4*r+8)
    -16*d^2*(r-4)*(r+1)^3*(r^2+r+4)
    = 5*r^2*(r-4)^2*(r+4)*(r+11)*(r^2-r+4) := by
  dsimp
  grind

theorem positiveFactor (r : Rat) : r^2-r+4 = (r-1/2)^2+15/4 := by grind

theorem quadraticCoefficientBound (A B : Rat) :
  A^2/4-(6*A^2-A*B-B^2)/25 = (B+A/2)^2/25 := by grind

theorem shrinkUpper (A B l : Rat) :
  (6*(l*A)^2-(l*A)*(l*B)-(l*B)^2+65*l*A-20*l*B+275)/25
  - l*((6*A^2-A*B-B^2+65*A-20*B+275)/25)
  = (1-l)*(11-l*(6*A^2-A*B-B^2)/25) := by grind

theorem shrinkQ (A B l : Rat) :
  q (l^2*A) (l^3*B) 1-l^3*q A B 1 =
  (1-l)*(A*l^2/2+(5/8)*(1+l+l^2)) := by
  unfold q
  grind

-- Exact rational witness: fixed derivative, good r=1/3 and bad r=1.
def Aex : Rat := 24
def Bex : Rat := -101/8
def Cex : Rat := 2272499/20736

theorem witnessNumbers :
  p Aex (1/3) = 1339/72+205/36-2*(1/3:Rat)^2 ∧
  q Aex Bex (1/3) = 2*(1/3:Rat)*(205/36-1339/72) ∧
  Cex+shift Aex Bex (1/3) = ((1/3:Rat)^2+1339/72)*((1/3:Rat)^2+205/36) ∧
  (205/36:Rat)*(5/12+1/3)^2-(1339/72:Rat)*(5/12-1/3)^2 = 31871/10368 ∧
  q Aex Bex 1 = 0 ∧
  p Aex 1 = 197/8 ∧
  Cex+shift Aex Bex 1 = 312139/2592 ∧
  (p Aex 1)^2-4*(Cex+shift Aex Bex 1) = 646417/5184 ∧
  4*Bex^2-12*Aex*Cex = -4453189/144 := by
  unfold p q shift Aex Bex Cex
  grind

#print axioms centeredQuotient
#print axioms pairedQuartic
#print axioms pairedConstant
#print axioms upperBoundary
#print axioms lineBoundary
#print axioms collinearFormula
#print axioms negativeDerivativeBoundary
#print axioms compareBoundary
#print axioms qAtBoundary
#print axioms numeratorFactor
#print axioms thresholdFactor
#print axioms positiveFactor
#print axioms quadraticCoefficientBound
#print axioms shrinkUpper
#print axioms shrinkQ
#print axioms witnessNumbers
end QuinticConvex63
