import Std

namespace DoubleResonance81

-- A double swap yields the ordinary modular obstruction.
theorem doubleIdentity (a b i j k l : Int) :
    (b*(i+j)+k+a*l)-b*(i+a*j+b*(k+l)) =
      -(a-1)*b*j + (1-b*b)*(k+l)+(a-1)*l := by grind

-- Moving one unit choice to the a-class preserves the opposite count.
theorem evenTransfer (a b i j v : Int) :
    (i-1)+a*(j+1)+b*v = i+a*j+b*v+(a-1) := by grind

-- The digit invariant for a=b*m is an exact algebraic identity.
theorem digitIdentity (m i j k l : Int) :
    (m*k+i+j+m*l)-m*(m*i+m*j+k+l) =
      (1-m*m)*(i+j) := by grind

-- Quotient of each interior digit-swap pair under the modulus b^2-1.
theorem reflectionIdentity (b u v : Int) :
    b*(u+b*v)-(b*u+v) = (b*b-1)*v := by grind

-- Adjacent representatives at distance b^2-1 have a common opposite count.
theorem digitShift (b u v : Int) :
    (u-1)+b*(v+b) = u+b*v+(b*b-1) ∧
    b*(u-1)+(v+b) = b*u+v := by grind

-- Missing d-edges can be bypassed using an even rectangle.
theorem rectangle (x c d : Int) :
    ((x+c)+d)-c=x+d := by omega

-- Exact low-hole shape in the boundary q=b-2 case, using a=b*q+r.
theorem holeEndpoints (b r : Int) :
    2*(b*b-1)-(b-2)-1-((b-2)*b+r-1) =
      (b*b-1)+b+1-r := by grind

-- The two reflection images of a missing start in the rectangle.
theorem reflectionStarts (b r t : Int) :
    b*(t+(b*b-1)-(2*b-r)) - (b-1)*(b*b-1) =
      b*(t+r-b)-1 := by grind

#print axioms doubleIdentity
#print axioms evenTransfer
#print axioms digitIdentity
#print axioms reflectionIdentity
#print axioms digitShift
#print axioms rectangle
#print axioms holeEndpoints
#print axioms reflectionStarts
end DoubleResonance81
