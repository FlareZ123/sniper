import Lean

/-! Scalar identities used in the eventual minimum theorem. The electrical,
    stability, contraction and perturbation arguments are analytic. -/

def mass (a : Int) : Int := a*(a-1)
def qbar (a b l : Int) : Int := mass a + mass b + 2*l
def mbar (a b l : Int) : Int := (mass b+1)*l+l*(l-1)+b-a
def zbar3 (b l : Int) : Int := 3*(mass b+1)*l^2+6*l*(b-1)+(l-1)*l*(2*l-1)
def expansion384 (n p d : Int) : Int :=
  3*n^4+8*n^3+6*n^2*(18-p^2-6*d^2)+8*n*(9*p*d^2+3*p^2+30*d^2-9*p-10)
def rem2 (p d : Int) : Int :=
  192*d^4-36*d^2*p^2-1776*d^2*p-336*d^2+3*p^4-32*p^3+12*p^2+368*p-576
def rem1 (p d : Int) : Int :=
  -192*d^4-36*d^2*p^2+528*d^2*p-720*d^2+3*p^4-32*p^3+12*p^2+368*p-576
def rem0 (p d : Int) : Int :=
  48*d^4*p^2-192*d^4*p+192*d^4-24*d^2*p^4+64*d^2*p^3+480*d^2*p^2-1408*d^2*p-2304*d^2+3*p^6-68*p^5+444*p^4-288*p^3-4800*p^2+12800*p-9216

theorem harmonicGap (a b : Int) :
  2*(a+b)*(a+b-2)*(mass a+mass b)-16*mass a*mass b =
  (a-b)^2*(3*(a+b)^2-6*(a+b)+4-(a-b)^2) := by
  unfold mass
  grind

theorem squareMassGap (a b : Int) :
  (a+b)^2*(a^2+b^2)-8*a^2*b^2 =
  (a-b)^2*(a^2+4*a*b+b^2) := by
  grind

-- All degrees n^6,...,n^3 cancel, leaving a quadratic numerator
-- for the O(1) remainder after division by qbar.
set_option maxHeartbeats 10000000 in
theorem expansionIdentity (a b l : Int) :
  let n := a+b+l-1
  let p := 2*(a+b)-n
  let d := a-b
  8*(128*qbar a b l*zbar3 b l-384*(mbar a b l)^2-qbar a b l*expansion384 n p d) =
    n^2*rem2 p d+2*n*(p+2)*rem1 p d+rem0 p d := by
  dsimp
  unfold qbar zbar3 mbar expansion384 rem2 rem1 rem0 mass
  grind

theorem halfTie (n : Int) : expansion384 n (-2) 0-expansion384 n 2 0 = 288*n := by
  unfold expansion384
  grind

theorem quadraticPenalty (u v : Int) :
  5*u^2-2*u*v+5*v^2 = 4*(u^2+v^2)+(u-v)^2 := by grind

#print axioms harmonicGap
#print axioms squareMassGap
#print axioms expansionIdentity
#print axioms halfTie
#print axioms quadraticPenalty
