import Std
namespace ShiftFourMoments110
set_option maxHeartbeats 0
-- The coefficient of the curvature polynomial, multiplied by two.
theorem pairKernel (i j : Int) :
  (i+j)-2*(i+j)^2+12*i*j = (i+j)*(i+j+1)-3*(i-j)^2 := by grind
-- The two parent birth rates; the factor two removes the halves.
theorem birthSum (i j B : Int) :
  2*((2*i+1)*(B-i*(i+1))+(2*j+1)*(B-j*(j+1))) =
  (i+j+1)*(4*B-(i+j)*(i+j+2)-3*(i-j)^2) := by grind

theorem birthDiff (i j B : Int) :
  2*((2*i+1)*(B-i*(i+1))-(2*j+1)*(B-j*(j+1))) =
  (i-j)*(4*B-3*(i+j)*(i+j+2)-(i-j)^2-2) := by grind
-- C=4B-k(k+2), U=E[d^2], V=E[d^4]. Scaled moment recurrence.
def num (k B U V : Int) : Int :=
  let C := 4*B-k*(k+2)
  (k+1)*(C+(C-3)*U-3*V)+2*(C-2*(k+1)^2)*U-2*V

def den (k B U : Int) : Int := (k+1)*(4*B-k*(k+2)-3*U)

def lin (k B : Int) : Int := 12*B*(k+3)-15*k^2-36*k-15

def const (k B : Int) : Int := -4*B*k^3-16*B*k^2-8*B*k+4*B+k^5+6*k^4+10*k^3+3*k^2-2*k

theorem recurrence (k B U V : Int) :
  3*num k B U V-den k B U*(k+1)*(k+2)=lin k B*U-(9*k+15)*V+const k B := by
  unfold num den lin const
  grind
-- Set t=3U and use V>=U^2. The resulting scaled concave quadratic.
def major (k B t : Int) : Int := lin k B*t-(3*k+5)*t^2+3*const k B

theorem atThreshold (k B : Int) :
  major k B (k*(k+1))=(k+1)*(12*B-8*k^3-26*k^2-21*k) := by
  unfold major lin const
  grind

theorem monotoneDifference (k B t : Int) :
  major k B (k*(k+1))-major k B t =
  (k*(k+1)-t)*(lin k B-(3*k+5)*(k*(k+1)+t)) := by
  unfold major
  grind

theorem derivativeMargin (k B : Int) :
  lin k B-2*(3*k+5)*k*(k+1)=12*B*(k+3)-6*k^3-31*k^2-46*k-15 := by
  unfold lin
  grind

theorem innerMargin (k : Int) :
  12*k*(k+1)*(k+3)-6*k^3-31*k^2-46*k-15=6*k^3+17*k^2-10*k-15 := by grind

theorem innerPositive (u : Int) (hu : 0<=u) :
  0<6*(u+2)^3+17*(u+2)^2-10*(u+2)-15 := by
  have h : 6*(u+2)^3+17*(u+2)^2-10*(u+2)-15=6*u^3+53*u^2+130*u+81 := by grind
  rw [h]
  have h2 : 0 <= u^2 := Int.pow_nonneg hu
  have h3 : 0 <= u^3 := Int.pow_nonneg hu
  omega

theorem outerMargin (k : Int) :
  12*(9*k^2+12*k)*(k+3)-16*(6*k^3+31*k^2+46*k+15)=4*(3*k^3-7*k^2-76*k-60) := by grind

theorem outerPositive (u : Int) (hu : 0<=u) :
  0<3*(u+7)^3-7*(u+7)^2-76*(u+7)-60 := by
  have h : 3*(u+7)^3-7*(u+7)^2-76*(u+7)-60=3*u^3+56*u^2+267*u+94 := by grind
  rw [h]
  have h2 : 0 <= u^2 := Int.pow_nonneg hu
  have h3 : 0 <= u^3 := Int.pow_nonneg hu
  omega
-- The finite exceptional k>N, k<4N/3, k<7 are already
-- in the support-controlled region after one step.
theorem smallOuter : (List.range 7).all (fun k => (List.range 7).all (fun n =>
  if n<k && 3*k<4*n then decide (4*n<=3*(k+1)) else true)) = true := by decide
-- Factorization of the f_i f_(k-i)/f_k logarithmic numerator bound.
theorem weightGap (k i : Int) :
  i*(k-i)^2+(k-i)*i^2=i*(k-i)*k := by grind
#print axioms pairKernel
#print axioms birthSum
#print axioms birthDiff
#print axioms recurrence
#print axioms atThreshold
#print axioms monotoneDifference
#print axioms derivativeMargin
#print axioms innerPositive
#print axioms outerPositive
#print axioms smallOuter
#print axioms weightGap

-- Wronskian identity for a quotient H/P, in cleared derivative variables.
theorem quotientWronskian (p p1 p2 h1 h2 h3 : Int) :
  3*(2*p*p1*h1+p*p*h2)^2 -
  6*(p*p*h1)*((2*p1*p1-p*p2)*h1+p*p1*h2) -
  2*(p*p*h1)*(3*p*p2*h1+3*p*p1*h2+p*p*h3) =
  p^4*(3*h2^2-2*h1*h3) := by grind

-- All compact log-derivative identities have an explicit polynomial witness.
def rel (p q c s B : Int) := 4*s*q*q+4*s*p*q-4*s*B*p*p+p*p-2*p*c+1
def delta (c s B : Int) := c*c-1+4*B*s
def f0 (p q c s B : Int) := delta c s B+s*(p+1)^2+4*s*q
def tf (p q c s B : Int) := f0 p q c s B-s*p*((p+1)^2+2*(c+1)*q)
def g4 (p q c s B : Int) :=
  let D := delta c s B
  p*((4*B*s-1)*D+s*(p*p-3+4*B*s))+2*c*(D+s)-4*s*q*(D+2-c*p+s)
def tg (p q c s B : Int) :=
  let D := delta c s B
  (-2)*g4 p q c s B+c*(D+s*(p*p+1))+4*B*p^3*s^2-2*p*s-2*s*q*(D+2+s*(p*p+1))
def k4 (p c : Int) := 1-p*c
def e2 (p q c s B : Int) := 4*B*p*p*s+3*c*p-p*p-2*p*q*s-2
def a4 (p q c : Int) := 2*c*p*q+p^3-p-4*q
def ell (p q : Int) := p*p+p+2*q
def dk (p q c : Int) := p*p-2*c*q-1
def dl (p q c s B : Int) := 4*s*p*q-2*s*q+4*s*B*p-p+c
def dq (p q c s B : Int) := 4*s*B*p-4*s*q-p+c
def da (p q c s B : Int) := 2*s*(c-p)*p*q+4*s*c*q*q+(c*p-2)*dq p q c s B+6*s*p*p*q-2*s*q
def de (p q c s B : Int) := 8*B*s*s*(p*p+2*p*q)+3*s*(c-p)*p+6*s*c*q-4*s*p*q-4*s*s*(p*q+q*q)-s*p*dq p q c s B

theorem f0Identity (p q c s B : Int) :
  s*(ell p q)^2+(k4 p c)^2-p*p*f0 p q c s B=rel p q c s B := by
  unfold ell k4 f0 delta rel
  grind

theorem g4Identity (p q c s B : Int) :
  s*(a4 p q c)^2+(e2 p q c s B)^2-p^3*g4 p q c s B =
  (c^2*p^2-4*c*p+p^2*s+4)*rel p q c s B := by
  unfold a4 e2 g4 delta rel
  grind

theorem tfIdentity (p q c s B : Int) :
  k4 p c*dl p q c s B-s*ell p q*dk p q c-p*tf p q c s B=c*rel p q c s B := by
  unfold k4 dl ell dk tf f0 delta rel
  grind

theorem tgIdentity (p q c s B : Int) :
  -s*a4 p q c*e2 p q c s B-e2 p q c s B*da p q c s B+a4 p q c*de p q c s B-p*p*tg p q c s B =
  (4*B*c*p^2*s-16*B*p*s-c*p^2-4*c+p^3*s-2*p*s+4*p+4*q*s)*rel p q c s B := by
  unfold a4 e2 da de dq tg g4 delta rel
  grind
#print axioms quotientWronskian
#print axioms f0Identity
#print axioms g4Identity
#print axioms tfIdentity
#print axioms tgIdentity
end ShiftFourMoments110
