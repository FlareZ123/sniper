import Std
open Lean.Grind Std
namespace SecantValuation25
set_option linter.unusedVariables false
set_option linter.unusedSectionVars false
set_option maxHeartbeats 0
section Field
variable {R : Type} [Field R] [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R]

-- Cubic identity on the half-sum graph, with q_v proportional to Q.
theorem cubicReduction (alpha h gamma x y z A C E : R) :
    (alpha+x)^3+(alpha-x)^3+(h+y)^3+(h-y)^3+
      (gamma+z)^3+(gamma-z)^3 -
      3*h*(A*((alpha+x)^2+(alpha-x)^2)+(h+y)^2+(h-y)^2+
        (C+E)*(gamma+z)^2+(C-E)*(gamma-z)^2) =
    2*(3*(alpha-A*h)*x^2+3*(gamma-C*h)*z^2+
       alpha^3+gamma^3-2*h^3-3*h*(A*alpha^2+C*gamma^2+2*E*gamma*z)) := by grind

-- The zero-middle intercept b0 induces the zero quadratic on W.
theorem zeroPencil (a c e p q r s x z : R) :
    (a+1)*((p*x+q*z)+x)^2+(a-1)*((p*x+q*z)-x)^2+
      (c+e)*((r*x+s*z)+z)^2+(c-e)*((r*x+s*z)-z)^2 =
    2*((a*(1+p^2)+c*r^2+2*p)*x^2+
      2*(q*(1+a*p)+r*(c*s+e))*x*z+
      (c*(1+s^2)+a*q^2+2*e*s)*z^2) := by grind

-- Linear moment along the slope graph; H,D are intercept coordinates.
theorem linearMoment (p q l m r s x y z A C E H D : R) :
    ((p*x+q*z)+x)*(A+D)^2+((p*x+q*z)-x)*(A-D)^2+
      ((l*x+m*z)+y)*H^2+((l*x+m*z)-y)*H^2+
      ((r*x+s*z)+z)*(C+E)^2+((r*x+s*z)-z)*(C-E)^2 =
    2*(x*(p*(A^2+D^2)+l*H^2+r*(C^2+E^2)+2*A*D)+
       z*(q*(A^2+D^2)+m*H^2+s*(C^2+E^2)+2*C*E)) := by grind

-- Three coefficients of a binary quadratic after changing intercept basis.
theorem momentExpansion (p l r A a C c E e H D : R) :
    p*((A*H+a*D)^2+D^2)+l*H^2+
      r*((C*H+c*D)^2+(E*H+e*D)^2)+2*(A*H+a*D)*D =
    (p*A^2+l+r*(C^2+E^2))*H^2+
      2*(p*A*a+r*(C*c+E*e)+A)*H*D+
      (p*(1+a^2)+r*(c^2+e^2)+2*a)*D^2 := by grind

theorem lastMomentExpansion (q m s A a C c E e H D : R) :
    q*((A*H+a*D)^2+D^2)+m*H^2+
      s*((C*H+c*D)^2+(E*H+e*D)^2)+2*(C*H+c*D)*(E*H+e*D) =
    (q*A^2+m+s*(C^2+E^2)+2*C*E)*H^2+
      2*(q*A*a+s*(C*c+E*e)+C*e+c*E)*H*D+
      (q*(1+a^2)+s*(c^2+e^2)+2*c*e)*D^2 := by grind

-- Coefficient at D^2, simplified using the first zero-pencil equation.
theorem simplifyX2 (p r a c e : R) (h : a*(1+p^2)+c*r^2+2*p=0) :
    p*(1+a^2)+r*(c^2+e^2)+2*a =
    -3*p+p*a^2-2*c*r^2-2*a*p^2+r*(c^2+e^2) := by grind

-- Polar along the double-root direction b0+k*v.
theorem doubleRootPolar (A a C c E e k : R) :
    A*(1+(a+k*A)^2)+k^2+C*((c+k*C)^2+(e+k*E)^2)+
      2*E*(c+k*C)*(e+k*E) =
    A*(1+a^2)+C*(c^2+e^2)+2*E*c*e+
      2*k*(A^2*a+(C^2+E^2)*c+2*C*E*e)+
      k^2*(A^3+1+C^3+3*C*E^2) := by grind

-- Mixed coefficient of the determinant of the binary pencil.
theorem discriminantPencil (X0 X1 X2 Z0 Z1 Z2 x z : R) :
    (x*X0+z*Z0)*(x*X2+z*Z2)-(x*X1+z*Z1)^2 =
    (X0*X2-X1^2)*x^2+
      (X0*Z2+Z0*X2-2*X1*Z1)*x*z+(Z0*Z2-Z1^2)*z^2 := by grind

-- The final mixed coefficient modulo 3 forces both moment forms
-- to have the same repeated reduced projective root.
end Field

theorem mixedResidue (z e : Int) (h : (2*(-e)+2*z-2*e)%3=0) : (z+e)%3=0 := by omega

theorem repeatedRoot (z e S T : Int) (h : (z+e)%3=0) :
    (z*S^2+2*e*S*T-e*T^2)%3=(z*(S-T)^2)%3 := by
  have he : z*S^2+2*e*S*T-e*T^2-z*(S-T)^2=(z+e)*(2*S*T-T^2) := by grind
  have hd : ((z+e)*(2*S*T-T^2))%3=0 := by
    rw [Int.mul_emod, h, Int.zero_mul]; decide
  omega

#print axioms cubicReduction
#print axioms zeroPencil
#print axioms linearMoment
#print axioms momentExpansion
#print axioms lastMomentExpansion
#print axioms simplifyX2
#print axioms doubleRootPolar
#print axioms discriminantPencil
#print axioms mixedResidue
#print axioms repeatedRoot
end SecantValuation25
