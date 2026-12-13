import Lean

namespace CopheneticCubicKernel3

-- The merge generator is k(k-1) times the conditional increment.
def gq (n q : Int) := n*(n-1)-2*q
def gq2 (n q p4 : Int) := n^2+2*n*(n+1)*q-p4
def gp3 (n q p3 : Int) := 6*n^2+12*n*q-6*p3
def gp4 (n q p3 p4 : Int) := 6*n^2+24*n*q+24*q^2+8*n*p3-14*p4

def e1 (n q : Int) := 2*q-n*(n-1)
def e2 (n q p3 : Int) := 2*p3-6*n*q+n^2*(n-3)
def e4 (n q p3 p4 : Int) := p4+2*n*p3-12*q^2+n^2*(3-6*n)
def e3 (n q p3 p4 : Int) := 6*p4-8*n*p3-12*q^2+12*n*(n-1)*q+n^2*(-n^2+6*n-3)

theorem eigenOne (n q : Int) : 2*gq n q = -2*e1 n q := by
  unfold gq e1; grind

theorem eigenTwo (n q p3 : Int) : 2*gp3 n q p3-6*n*gq n q = -6*e2 n q p3 := by
  unfold gp3 gq e2; grind

theorem eigenFour (n q p3 p4 : Int) :
  gp4 n q p3 p4+2*n*gp3 n q p3-12*gq2 n q p4 = -2*e4 n q p3 p4 := by
  unfold gp4 gp3 gq2 e4; grind

theorem eigenThree (n q p3 p4 : Int) :
  6*gp4 n q p3 p4-8*n*gp3 n q p3-12*gq2 n q p4+12*n*(n-1)*gq n q = -12*e3 n q p3 p4 := by
  unfold gp4 gp3 gq2 gq e3; grind

theorem squareDecomposition (n q p3 p4 : Int) :
  60*q^2=15*n^2*(n-1)^2+6*n*(4*n+1)*e1 n q+10*n*e2 n q p3-6*e4 n q p3 p4+e3 n q p3 p4 := by
  unfold e1 e2 e3 e4; grind

-- t=i/n, u=j/n, e=1/n. Clear the rational kernel denominator.
def n0 (t u : Int) := t*(t^2*u^2-6*t^2*u+6*t^2-4*t*u^2+4*u^2)
def n1 (t u : Int) := -3*t*(t^2*u+2*t*u^2+16*t*u-8*t-4*u^2-4*u)
def n2 (t u : Int) := -4*t^3-78*t^2*u-20*t^2-t*u^2+18*t*u+14*t+12*u^2-24*u
def n3 (t u : Int) := -3*(32*t^2+31*t*u-20*t-2*u^2-8*u+28)
def n4 (t u : Int) := -2*(58*t+9*u)
def nPoly (t u e : Int) := n0 t u+e*n1 t u+e^2*n2 t u+e^3*n3 t u+e^4*n4 t u-24*e^5

set_option maxHeartbeats 1000000 in
theorem kernelNumerator (t u e : Int) :
  e*nPoly t u e =
    e*(u^2-6*u-3*u*e+6-4*e^2)*(t+e)*(t+2*e)*(t+3*e)
    -2*(1+e)*(t+2*e)*(t+3*e)*(u+4*e)*(u+5*e)
    +4*(u+2*e)*(1+2*e)*(2*u+3*u*e+8*e+9*e^2)*(t+e)*(t+3*e)
    -6*(u+2*e)*(u+3*e)*(1+2*e)*(1+3*e)*(t+e)*(t+2*e) := by
  unfold nPoly n0 n1 n2 n3 n4
  grind

-- t^3 u^3 times the first correction f1(t,u).
def f1Num (t u : Int) := -12*t^3*u^2+54*t^3*u-54*t^3-12*t^2*u^3+24*t^2*u^2-12*t^2*u+36*t*u^3-24*t*u^2-24*u^3

theorem firstCoefficient (t u : Int) :
  t*u*n1 t u-(6*u+9*t)*n0 t u=t*f1Num t u := by
  unfold n1 n0 f1Num; grind

-- After z=sqrt(t), the two inner integrals have the numerators below.
def i0poly (z : Int) := 5*z^4-16*z^3-22*z^2+12*z+26
def i1poly (z : Int) := 105*z^8+547*z^7+149*z^6-4688*z^5-4660*z^4+11384*z^3+9886*z^2-7432*z-5396

-- C_A integrand W(z) P(z)+Q(z); both sides clear all denominators.
set_option maxHeartbeats 1000000 in
theorem topologyP (z : Int) :
  4*i1poly z+210*z^2*(1-z^2)*i0poly z =
  (-630*z^3+6808*z^2-6720*z-18000)*z^3*(z+1)^2
    -25708*z^3*(z+1)-1092*z^3+39708*z^2*(z+1)^2
    +13440*z*(z+1)^2-21584*(z+1)^2 := by
  unfold i1poly i0poly; grind

set_option maxHeartbeats 1000000 in
theorem topologyQ (z : Int) :
  4*z^2*(8-5*z^2)*i0poly z =
  (-100*z^6+520*z^5-340*z^4-592*z^3+300*z^2+376*z-220)*(z+1)^2
  +64*(z+1)+156 := by
  unfold i0poly; grind

-- The quadratic mixed contribution after integrating the repeated-stage kernel.
theorem mixedQ (z : Int) :
  4*z^2*i0poly z =
  (20*z^4-104*z^3+100*z^2-48*z+100)*(z+1)^2-152*(z+1)+52 := by
  unfold i0poly; grind

-- Exact arithmetic of the integration coefficients (cleared denominators).
theorem topologyPi : (39708 : Int)*3-25708=23354*4 := by decide
-- Full C_A + 3 C_AB + C_B coefficient collection.
theorem totalPi : (23354 : Int)*4-63*105=86801 := by decide
theorem totalLog : (-3488 : Int)*5+244+30=-17166 := by decide
theorem totalRational : (65188 : Int)+2132*21+19*63=111157 := by decide

#print axioms eigenOne
#print axioms eigenTwo
#print axioms eigenFour
#print axioms eigenThree
#print axioms squareDecomposition
#print axioms kernelNumerator
#print axioms firstCoefficient
#print axioms topologyP
#print axioms topologyQ
#print axioms mixedQ
#print axioms topologyPi
#print axioms totalPi
#print axioms totalLog
#print axioms totalRational
end CopheneticCubicKernel3
