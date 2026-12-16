import Std
namespace Fisk84ShiftThree

def H (c : Rat) : Rat :=
  262144*c^16+8388608*c^15+124551168*c^14+1138622464*c^13+
  7168566272*c^12+32922624000*c^11+113914754048*c^10+
  302223265792*c^9+619278163584*c^8+978303051776*c^7+
  1177177161472*c^6+1049382171648*c^5+652644739044*c^4+
  241778327328*c^3+19541747988*c^2-23633351856*c-7713093375

def hom (a b : Int) : Int :=
  262144*a^16*b^0 + 8388608*a^15*b^1 + 124551168*a^14*b^2 + 1138622464*a^13*b^3 +
  7168566272*a^12*b^4 + 32922624000*a^11*b^5 + 113914754048*a^10*b^6 + 302223265792*a^9*b^7 +
  619278163584*a^8*b^8 + 978303051776*a^7*b^9 + 1177177161472*a^6*b^10 + 1049382171648*a^5*b^11 +
  652644739044*a^4*b^12 + 241778327328*a^3*b^13 + 19541747988*a^2*b^14 + (-23633351856)*a^1*b^15 +
  (-7713093375)*a^0*b^16

theorem lowerBracket : hom 28608 100000 < 0 := by decide
theorem upperBracket : hom 28609 100000 > 0 := by decide

theorem cramer (a b d e f g h j dc dr w v : Rat)
  (h1 : a*dc+b*dr+d*w+e*v=0)
  (h2 : f*dc+g*dr+h*w+j*v=0) :
  (a*g-b*f)*dc = -((d*g-b*h)*w+(e*g-b*j)*v) := by grind

theorem localMargins :
  0 < (650*3577-169*985 : Int) ∧
  0 < (288*3577-38*148 : Int) ∧
  0 < (288*3577-38*148-4*(12*3637+169*2) : Int) := by decide

theorem discriminant (s p r : Rat) :
  s^2*p^2-4*p^3-4*s^3*(r*s)-27*(r*s)^2+18*s*p*(r*s) =
  -4*r*(s^2)^2+(p^2+18*p*r-27*r^2)*s^2-4*p^3 := by grind

theorem eliminatedDiscriminant (r p u a b : Rat) (h : a+u*b=0) :
  b^2*(-4*r*u^2+(p^2+18*p*r-27*r^2)*u-4*p^3) =
  -4*r*a^2-(p^2+18*p*r-27*r^2)*a*b-4*p^3*b^2 := by grind

theorem deviationIdentity (r p u w v : Rat) (h1 : p=9*r+w) (h2 : u=3*p+v) :
  p^2-3*r*u = p*w-3*r*v := by grind

#print axioms lowerBracket
#print axioms upperBracket
#print axioms cramer
#print axioms localMargins
#print axioms discriminant
#print axioms eliminatedDiscriminant
#print axioms deviationIdentity
end Fisk84ShiftThree
