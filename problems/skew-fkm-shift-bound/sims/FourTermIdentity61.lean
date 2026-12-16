import Std
namespace FourTermIdentity61

/-- The Leibniz determinant, with all twenty-four permutations explicit. -/
def det4 (a00 a01 a02 a03 a10 a11 a12 a13 a20 a21 a22 a23 a30 a31 a32 a33 : Rat) : Rat :=
  a00*a11*a22*a33
  - a00*a11*a23*a32
  - a00*a12*a21*a33
  + a00*a12*a23*a31
  + a00*a13*a21*a32
  - a00*a13*a22*a31
  - a01*a10*a22*a33
  + a01*a10*a23*a32
  + a01*a12*a20*a33
  - a01*a12*a23*a30
  - a01*a13*a20*a32
  + a01*a13*a22*a30
  + a02*a10*a21*a33
  - a02*a10*a23*a31
  - a02*a11*a20*a33
  + a02*a11*a23*a30
  + a02*a13*a20*a31
  - a02*a13*a21*a30
  - a03*a10*a21*a32
  + a03*a10*a22*a31
  + a03*a11*a20*a32
  - a03*a11*a22*a30
  - a03*a12*a20*a31
  + a03*a12*a21*a30

def qb (m t s : Rat) : Rat :=
  (m^2+1)*t^2+(3*m^2+3*m-2)*t*s+2*m*(m+1)*s^2
def qd (m t s : Rat) : Rat :=
  (m^2-m-1)*t^2+(2*m^2-3)*t*s+m*(m+1)*s^2

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem generic_compression (a b d e k u v z : Rat) :
    det4 a b (k*b) d e a (u*a) (k*b) (z*e) (v*a) a b 0 (z*e) e a =
      a^4*(1-u*v)+2*a^2*b*e*(k*v-k*z+u*z-1)
      +b^2*e^2*(1-k*z)^2+a*d*e^2*(2*z-u*z^2-v) := by
  unfold det4
  grind

theorem leading_kernel (m t s : Rat) :
    (m+1)*t-m*(t-s)=t+m*s := by grind

theorem cross_kernel (m t s : Rat) :
    2*m*(m+1)*t*(t+s)-m*(m+1)*(t+s)*(t-2*s)
      +(m+1)*t*(t-2*s)-2*m*t*(t-s)=qb m t s := by
  unfold qb
  grind

theorem square_kernel (m t s : Rat) :
    2*m*(t+s)-(t-2*s)=(2*m-1)*t+(2*m+2)*s := by grind

theorem last_kernel (m t s : Rat) :
    m*(m+1)*(t+s)^2-2*(m+1)*t*(t+s)+t*(t-s)=qd m t s := by
  unfold qd
  grind

end FourTermIdentity61
#print axioms FourTermIdentity61.generic_compression
#print axioms FourTermIdentity61.leading_kernel
#print axioms FourTermIdentity61.cross_kernel
#print axioms FourTermIdentity61.square_kernel
#print axioms FourTermIdentity61.last_kernel

