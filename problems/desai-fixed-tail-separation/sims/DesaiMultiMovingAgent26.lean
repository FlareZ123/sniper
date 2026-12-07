import Std

namespace DesaiMultiMovingAgent26

set_option maxHeartbeats 2000000 in
theorem pureUContribution (p l : Rat) :
    -l*p+(p-1)*l+l=0 := by grind

theorem cubicNumerator (p b m l : Rat) :
    -b^2*m*l^3 + b*m*l*(b*m*l^2) = b^2*m*(m-1)*l^3 := by grind

theorem eliminatedQuadratic (p : Rat) :
    3*(2*p-1)*(p-3)^2+48*(p-1)^2-4*(p-3)*(p+1)^2 =
      2*p^3+13*p^2-4*p+33 := by grind

theorem firstPositiveShift (x : Rat) :
    2*(x+2)^3+13*(x+2)^2-4*(x+2)+33 =
      2*x^3+25*x^2+72*x+93 := by grind

set_option maxHeartbeats 2000000 in
theorem secondPositiveShift (x : Rat) :
    3*(x+2)^7+171*(x+2)^6+83*(x+2)^5-361*(x+2)^4+
      273*(x+2)^3+3489*(x+2)^2-4935*(x+2)+1341 =
    3*x^7+213*x^6+2387*x^5+11569*x^4+29745*x^3+
      46159*x^2+41561*x+15819 := by grind

set_option maxHeartbeats 2000000 in
theorem eliminatedNumerator (p E F : Rat)
    (hE : E=2*p^3+13*p^2-4*p+33)
    (hF : F=(p-3)*(p+1)*(3*p+5)) :
    (p-3)^2*F^2-2*(p+1)^2*F*E-4*(p+1)*E^2 =
    -(p+1)*(3*p^7+171*p^6+83*p^5-361*p^4+
      273*p^3+3489*p^2-4935*p+1341) := by
  rw [hE,hF]
  grind

theorem psiSecond (c0 c1 h20 b0 th l : Rat)
    (hb : b0=c0-th*l) :
    c1*l+h20-c0*b0-th*c0*l+th*l^2 =
      h20-c0^2+c1*l+th*l^2 := by grind

theorem psiThird (c0 c1 c2 h20 h21 h30 b0 th l D2 D3 : Rat)
    (hb : b0=c0-th*l) (hd2 : D2=h20-c0^2) (hd3 : D3=h30-c0^3) :
    c2*l^2+(h21-c1*b0)*l+h30-2*h20*b0+c0*b0^2-
      th*(c1*l^2+(h20-c0*b0)*l)+th*c0*l^2-th*l^3 =
    -2*D2*c0+D2*l*th+D3-c0*c1*l+c0*l^2*th+c2*l^2+h21*l-l^3*th := by grind

theorem psiThirdAfterSecond (c0 c1 c2 h21 th l D2 D3 : Rat)
    (hd2 : D2= -c1*l-th*l^2) :
    -2*D2*c0+D2*l*th+D3-c0*c1*l+c0*l^2*th+c2*l^2+h21*l-l^3*th =
    D3+c0*c1*l+3*c0*th*l^2-c1*th*l^2+c2*l^2+h21*l-th^2*l^3-th*l^3 := by grind

theorem quotientThirdWithDefect (g1 g2 g3 f1 f2 f3 c h2 h3 D2 D3 : Rat)
    (hc : c=g1-f1) (hh2 : h2=g2-f2-c*f1)
    (hh3 : h3=g3-f3-c*f2-h2*f1) (hd2 : D2=h2-c^2) (hd3 : D3=h3-c^3) :
    D3=g3-f3-c*g2+(c-f1)*D2 := by grind

#print axioms pureUContribution
#print axioms cubicNumerator
#print axioms eliminatedQuadratic
#print axioms firstPositiveShift
#print axioms secondPositiveShift
#print axioms eliminatedNumerator
#print axioms psiSecond
#print axioms psiThird
#print axioms psiThirdAfterSecond
#print axioms quotientThirdWithDefect
end DesaiMultiMovingAgent26
