import Std

set_option maxHeartbeats 0
set_option maxRecDepth 10000

namespace UniformMomentHeight58

def C (a b c d e f : Int) : Int := a^3+b^3+c^3+d^3+e^3+f^3

def B (a b c d e f u v w x y z r s t p q k : Int) : Int :=
  a*u*r+b*v*s+c*w*t+d*x*p+e*y*q+f*z*k

def Q (a b c d e f u v w x y z : Int) : Int :=
  a*u^2+b*v^2+c*w^2+d*x^2+e*y^2+f*z^2

-- A nonzero integer bilinear pairing yields a cross-normalized
-- difference whose quadratic value is not zero.
theorem crossQuad (a b c d e f u v w x y z r s t p q k m n : Int)
    (hu : Q a b c d e f u v w x y z=0)
    (hr : Q a b c d e f r s t p q k=0) :
  Q a b c d e f (n*u-m*r) (n*v-m*s) (n*w-m*t)
     (n*x-m*p) (n*y-m*q) (n*z-m*k) =
  -2*m*n*B a b c d e f u v w x y z r s t p q k := by
  unfold Q B at *
  calc
    a*(n*u-m*r)^2+b*(n*v-m*s)^2+c*(n*w-m*t)^2+
      d*(n*x-m*p)^2+e*(n*y-m*q)^2+f*(n*z-m*k)^2 =
      n^2*(a*u^2+b*v^2+c*w^2+d*x^2+e*y^2+f*z^2)+
      m^2*(a*r^2+b*s^2+c*t^2+d*p^2+e*q^2+f*k^2)-
      2*m*n*(a*u*r+b*v*s+c*w*t+d*x*p+e*y*q+f*z*k) := by grind
    _ = _ := by rw [hu,hr]; grind

-- Rational translation gauge cleared by one slope coordinate.
theorem gaugeCube (a b c d e f u v w x y z A K : Int)
    (ha : C a b c d e f=0)
    (hl : a^2*u+b^2*v+c^2*w+d^2*x+e^2*y+f^2*z=0)
    (hq : Q a b c d e f u v w x y z=0) :
    C (A*u-K*a) (A*v-K*b) (A*w-K*c)
      (A*x-K*d) (A*y-K*e) (A*z-K*f) = A^3*C u v w x y z := by
  unfold C Q at *
  calc
    (A*u-K*a)^3+(A*v-K*b)^3+(A*w-K*c)^3+
      (A*x-K*d)^3+(A*y-K*e)^3+(A*z-K*f)^3 =
      A^3*(u^3+v^3+w^3+x^3+y^3+z^3)-
      3*A^2*K*(a*u^2+b*v^2+c*w^2+d*x^2+e*y^2+f*z^2)+
      3*A*K^2*(a^2*u+b^2*v+c^2*w+d^2*x+e^2*y+f^2*z)-
      K^3*(a^3+b^3+c^3+d^3+e^3+f^3) := by grind
    _ = _ := by rw [ha,hl,hq]; grind

theorem gaugeQuadratic (a b c d e f u v w x y z A K : Int)
    (ha : C a b c d e f=0)
    (hl : a^2*u+b^2*v+c^2*w+d^2*x+e^2*y+f^2*z=0)
    (hq : Q a b c d e f u v w x y z=0) :
    Q a b c d e f (A*u-K*a) (A*v-K*b) (A*w-K*c)
      (A*x-K*d) (A*y-K*e) (A*z-K*f)=0 := by
  unfold C Q at *
  calc
    a*(A*u-K*a)^2+b*(A*v-K*b)^2+c*(A*w-K*c)^2+
      d*(A*x-K*d)^2+e*(A*y-K*e)^2+f*(A*z-K*f)^2 =
      A^2*(a*u^2+b*v^2+c*w^2+d*x^2+e*y^2+f*z^2)-
      2*A*K*(a^2*u+b^2*v+c^2*w+d^2*x+e^2*y+f^2*z)+
      K^2*(a^3+b^3+c^3+d^3+e^3+f^3) := by grind
    _ = _ := by rw [ha,hl,hq]; grind

-- The rational hyperbolic mate formula uses no denominator.
theorem hyperbolicMate (u v : Int) :
    (2*u)^2*v - 2*(2*u)*v*u = 0 := by grind
theorem hyperbolicPairing (u : Int) (hu : u≠0) : 2*u*u ≠ 0 := by
  exact Int.mul_ne_zero (Int.mul_ne_zero (by decide) hu) hu

-- A rank-one matrix has the expected determinant bilinear separation.
theorem rankOneCross (u v r s U V R S : Int) :
    (u*r)*(V*S)+(U*R)*(v*s)-(u*s)*(V*R)-(U*S)*(v*r) =
    (u*V-U*v)*(r*S-R*s) := by grind

#print axioms crossQuad
#print axioms gaugeCube
#print axioms gaugeQuadratic
#print axioms hyperbolicMate
#print axioms hyperbolicPairing
#print axioms rankOneCross

end UniformMomentHeight58
