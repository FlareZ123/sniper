import Lean

/-! Exact rational polynomial identities for the independent endpoint analysis.
    These prove coefficient calculations, not the real-analysis estimates. -/
namespace MouadenEndpoint11

def p (M M1 t : Rat) : Rat := t^3/6 - t^2 + (M+4)*t-M1-13/3
def p1 (M t : Rat) : Rat := t^2/2 - 2*t+M+4
def p2 (t : Rat) : Rat := t-2
def p3 : Rat := 1

theorem firstHarmonicThird (M M1 t : Rat) :
    p3 - 3*p2 t + 3*p1 M t - p M M1 t =
      -t^3/6 + 5*t^2/2 - (M+13)*t + (70/3+3*M+M1) := by
  unfold p p1 p2 p3
  grind

theorem firstHarmonicSecond (M M1 t : Rat) :
    p2 t - 2*p1 M t + p M M1 t =
      t^3/6 - 2*t^2 + (M+9)*t - (43/3+2*M+M1) := by
  unfold p p1 p2
  grind

theorem rationalPoleTaylor (x : Rat) :
    (1+x)^2*(1-2*x+3*x^2-4*x^3+5*x^4) = 1+6*x^5+5*x^6 := by grind

theorem rationalCorrection (x : Rat) :
    (1+x^2/12)*(1-2*x+3*x^2-4*x^3+5*x^4) =
      1-2*x+37*x^2/12-25*x^3/6+21*x^4/4-x^5/3+5*x^6/12 := by grind

theorem largeSquare (b y M : Rat) :
    b^2/6 - (b+15/2+y)^2/6 + 5*(b+15/2+y)/2 - (M+13) =
      -(2*b*y+y^2)/6-(M+29/8) := by grind

-- The coefficient of z=1/b in the negative terminal profile after
-- removing exp(-y), with the residual C0/t term omitted (order z^2).
theorem largeProfile (y M z : Rat) :
    (1+(15/2+y)*z)^2*(y/3+(y^2/6+M+29/8)*z) =
    y/3 + (5*y+5*y^2/6+M+29/8)*z +
      ((15/2+y)^2*y/3+2*(15/2+y)*(y^2/6+M+29/8))*z^2 +
      (15/2+y)^2*(y^2/6+M+29/8)*z^3 := by grind

theorem largeLocationCoefficient (M : Rat) :
    3*(5/6-(M+29/8)) = -(67/8+3*M) := by grind

theorem largeDegreeCoefficient (M : Rat) :
    3*(35/6+M+29/8)-2 = 211/8+3*M := by grind

-- Small-a inversion with r=M1/M, s=M2/M, z=1/t.
def u (r : Rat) := r-1
def v (r s : Rat) := s-3-2*r

theorem smallInverse (r s z : Rat) :
    (1+u r*z+v r s*z^2)*(1-u r*z+((u r)^2-v r s)*z^2) =
    1+((u r)^3-2*u r*v r s)*z^3 + v r s*((u r)^2-v r s)*z^4 := by
  grind

theorem smallInverseCoefficient (r s : Rat) : (u r)^2-v r s = r^2+4-s := by
  unfold u v
  grind

theorem smallLocationCoefficient (r : Rat) : (15+2*r)-u r = 16+r := by
  unfold u
  grind

theorem smallDegreeCoefficient (r s : Rat) :
    -(16+r)+(u r)^2-v r s = -12-r+r^2-s := by
  unfold u v
  grind

#print axioms firstHarmonicThird
#print axioms firstHarmonicSecond
#print axioms rationalPoleTaylor
#print axioms rationalCorrection
#print axioms largeSquare
#print axioms largeProfile
#print axioms largeLocationCoefficient
#print axioms largeDegreeCoefficient
#print axioms smallInverse
#print axioms smallInverseCoefficient
#print axioms smallLocationCoefficient
#print axioms smallDegreeCoefficient
end MouadenEndpoint11
