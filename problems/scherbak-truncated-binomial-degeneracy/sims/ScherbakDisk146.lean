import Std
namespace ScherbakDisk146
-- Exact squared-modulus difference at a first imaginary-axis contact.
theorem contactDifference (m q k y : Int) :
    m^2*((k+q)^2+q^2*y^2)-q^2*((m-1+k)^2+(m-1)^2*y^2) =
      ((m-q)*k+q)*((m+q)*k+q*(2*m-1))+q^2*(2*m-1)*y^2 := by grind

theorem gap22Discriminant (b q : Int) :
    (2*b*q-b+q+1)^2-4*b*(b+2)*(q^2-1) =
      (b+q+1)*(-4*b*q+5*b+q+1) := by grind

theorem gap22Modulus (b q : Int) :
    q^2*b*(b+2)-b^2*(q^2-1)=b^2+2*b*q^2 := by grind

-- Horner form of the exact shifted coefficient certificate for the cubic.
def H4 (v : Int) : Int := ((((((5*v+80)*v+517)*v+1712)*v+3043)*v+2744)*v+971)
def H3 (v : Int) : Int := ((((((80*v+1268)*v+8140)*v+26864)*v+47776)*v+43292)*v+15428)
def H2 (v : Int) : Int := ((((((471*v+7392)*v+47067)*v+154344)*v+273165)*v+246360)*v+86817)
def H1 (v : Int) : Int := ((((((1184*v+18356)*v+115492)*v+374120)*v+652936)*v+577508)*v+195764)
def H0 (v : Int) : Int := ((((((1076*v+16472)*v+102364)*v+327440)*v+563500)*v+488984)*v+159044)

def A (b q : Int) : Int := 3*b*(b-1)*(b+2)*q^3
def B (b q : Int) : Int := (6*b^2*q+12*b)*q^2*b
def C (b q : Int) : Int := (4*b*q^2+6*b*q-4*b+2*q^2+6*q+4)*q*b^2
def D (b q : Int) : Int := 2*(q-1)*(q+1)*(q+2)*b^3

set_option maxHeartbeats 0 in
theorem cubicCertificate (b q : Int) :
    (A b q)^2 - A b q * C b q + B b q * D b q - (D b q)^2 =
      b^2 * (((((H4 (q-3))*(b-4)+H3 (q-3))*(b-4)+H2 (q-3))*(b-4)+H1 (q-3))*(b-4)+H0 (q-3)) := by
  unfold A B C D H4 H3 H2 H1 H0
  grind

theorem hornerNonneg (x a b : Int) (hx : 0 ≤ x) (ha : 0 ≤ a) (hb : 0 ≤ b) :
    0 ≤ a*x+b := Int.add_nonneg (Int.mul_nonneg ha hx) hb

#print axioms contactDifference
#print axioms gap22Discriminant
#print axioms gap22Modulus
#print axioms cubicCertificate
#print axioms hornerNonneg
end ScherbakDisk146
