import Std
namespace Fisk84

def k (c : Rat) := c*(c+2)
def a (c : Rat) := (c+1)*(c+3)
def d (c : Rat) := (c+2)*(c+6)
def g (c : Rat) := c*(c+1)
def j (c : Rat) := c*(c+1)^2*(c+2)
def b (c : Rat) := 2*c*(c+1)*(c+2)*(c+4)
def h (c : Rat) := c*(c+1)^2*(c+2)^2*(c+3)
def base (c p : Rat) := h c - b c * p + g c*p^2
def t (c r : Rat) := -j c + 2*a c*r-r^2
def f (c r : Rat) := 9*r^2-(d c+9*k c)*r+k c*a c
def sextic (c : Rat) := 128*c^6+768*c^5+1824*c^4+2176*c^3+1314*c^2+108*c-189

theorem baseReduce (c p : Rat) :
  base c p - 2*c*(c+1)*(c+2)*(4*c-1)*(p-a c) =
  g c*(p^2-(d c+9*k c)*p+9*k c*a c) := by
  simp [base,h,b,g,a,d,k]; grind

theorem endpointA (c : Rat) :
  base c (a c) = -c*(c+1)^2*(c+3)*(4*c+9) := by
  simp [base,h,b,g,a]; grind

theorem lowBoundIdentity (c : Rat) :
  3*(c+3)*base c (a c) - (a c)^2*(c+1)*(7*c^2+10*c-9) =
  -(c+1)^2*(c+3)^2*(7*c^3+29*c^2+28*c-9) := by
  simp [base,h,b,g,a]; grind

theorem upperTIdentity (c : Rat) :
  2*a c*k c*a c - j c*(d c+9*k c-a c) =
  -c*(c+1)^2*(c+2)*(7*c^2+10*c-9) := by
  simp [a,k,j,d]; grind

theorem monotoneNumerator (c r s : Rat) :
  s*t c r - r*t c s = (s-r)*(r*s-j c) := by
  simp [t]; grind

theorem jMinusK (c : Rat) : j c-(k c)^2=k c := by
  simp [j,k]; grind

theorem upperRootBound (c : Rat) :
  f c (2*a c-k c)=28*c^3+215*c^2+426*c+252 := by
  simp [f,a,k,d]; grind

theorem highT (c : Rat) : t c (k c)=c*(c+2)*(4*c+5) := by
  simp [t,j,a,k]; grind

theorem highEndpoint (c : Rat) :
  base c (d c) + 3*d c*t c (k c) = c*(c+2)^2*(8*c^2+74*c+81) := by
  simp [base,h,b,g,t,j,a,k,d]; grind

theorem tDifference (c r : Rat) : t c r-t c (k c)=(r-k c)*(2*a c-r-k c) := by
  simp [t]; grind

theorem upperBaseIncrease (c p : Rat) :
  base c p-base c (d c)=g c*(p-d c)*(p-(c+2)^2) := by
  simp [base,h,b,g,d]; grind

theorem lowerBracket : 128*(13:Int)^6+768*13^5*50+1824*13^4*50^2+2176*13^3*50^3+1314*13^2*50^4+108*13*50^5-189*50^6 < 0 := by decide

theorem upperBracket : 128*(3:Int)^6+768*3^5*10+1824*3^4*10^2+2176*3^3*10^3+1314*3^2*10^4+108*3*10^5-189*10^6 > 0 := by decide

theorem endpointMargin : 7*(13:Int)^3+29*13^2*50+28*13*50^2-9*50^3 > 0 := by decide

#print axioms baseReduce
#print axioms endpointA
#print axioms lowBoundIdentity
#print axioms upperTIdentity
#print axioms monotoneNumerator
#print axioms jMinusK
#print axioms upperRootBound
#print axioms highT
#print axioms highEndpoint
#print axioms tDifference
#print axioms upperBaseIncrease
#print axioms lowerBracket
#print axioms upperBracket
#print axioms endpointMargin
end Fisk84
