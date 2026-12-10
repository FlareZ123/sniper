import Std
open Lean.Grind Std
namespace AlignedConic25
set_option linter.unusedVariables false
set_option linter.unusedSectionVars false
set_option maxHeartbeats 0
set_option maxRecDepth 10000
section Field
variable {R : Type} [Field R] [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R]

-- Half-sums and half-differences after the intercept pair equality.
-- h = l*x + m*z, slope half-sums a*h,h,c*h.
theorem pairPencilCoefficients (a c l m H D A C E K : R)
    (hl : l ≠ 0) (hm : m ≠ 0)
    (hx : A-H*a+2*a*D*l+K*l^2=0)
    (hz : C-H*c+2*c*E*m+K*m^2=0)
    (hmix : a*D*m+c*E*l+K*l*m=0) :
    (A-H*a)*m = -a*D*l*m+c*E*l^2 /\
    (C-H*c)*l = a*D*m^2-c*E*l*m := by
  grind

-- The single remaining coefficient identity is
-- a(2-P)D*m+c E P l+(2/3)H S l*m=0.
theorem pairPencilLast (a c l m H D A C E K S P : R)
    (hP : P=1+a^2*l^2-c^2*m^2)
    (hK : 3*K=3*a^2*(A-H*a)+3*c^2*(C-H*c)+2*H*S)
    (hA : (A-H*a)*m = -a*D*l*m+c*E*l^2)
    (hC : (C-H*c)*l = a*D*m^2-c*E*l*m)
    (hmix : a*D*m+c*E*l+K*l*m=0) :
    3*a*(2-P)*D*m+3*c*E*P*l+2*H*S*l*m=0 := by
  grind

-- Coefficient-scale polynomial identity: prove the mixed determinant
-- condition after clearing a common denominator 3*c*l*P.
-- H1 and H2 are auxiliary scalars, not intercept coordinates.
theorem determinantMixed (a c l m : R) :
    let S := a^3+c^3+1
    let P := 1+a^2*l^2-c^2*m^2
    let P' := 2-P
    let d := 3*c*l*P
    let A1 := 3*c*l*P*a-2*c*l^3*S
    let A0 := -6*c*a*l^2
    let C1 := 3*c^2*l*P+2*c*l*m^2*S
    let C0 := 6*c*a*m^2
    let E1 := -2*l*m*S
    let E0 := -3*a*P'*m
    let M1 := a*A1^2+d^2+c*(C1^2+E1^2)
    let M2 := a*A1*A0+c*(C1*C0+E1*E0)
    let M3 := a*(A0^2+d^2)+c*(C0^2+E0^2)
    let X1 := l*M1
    let X2 := l*M2+A1*d
    let X3 := l*M3+2*A0*d
    let Z1 := m*M1+2*C1*E1
    let Z2 := m*M2+C1*E0+C0*E1
    let Z3 := m*M3+2*C0*E0
    let G := 3*a*c+S*(a*m^2+c*l^2)
    let H1 := 3+a^4*l^4+6*a^2*c^2*l^2*m^2+c^4*m^4+4*a*(c^3+1)*l^4+4*c*(a^3+1)*m^4
    let V := 3*c^2*H1+S*m^2*(6*c*P+4*S*m^2)
    ((X1*Z3+Z1*X3-2*X2*Z2)*(3*c+S*m^2)-2*(Z1*Z3-Z2^2)*S*l*m)
      = 18*a*c^2*l^3*m*P^2*G*V := by
  dsimp
  grind

-- Exact a=0 degeneration: intercept H=0 is the pure first
-- opposite pair; the z-linear moment is a scalar times H^2.
theorem degenerateZ (h d c m C1 E1 : R) :
    m*(h^2+c*((C1*h)^2+(E1*h)^2))+2*(C1*h)*(E1*h)
      = (m*(1+c*(C1^2+E1^2))+2*C1*E1)*h^2 := by grind
end Field
#print axioms pairPencilCoefficients
#print axioms pairPencilLast
#print axioms determinantMixed
#print axioms degenerateZ
end AlignedConic25
