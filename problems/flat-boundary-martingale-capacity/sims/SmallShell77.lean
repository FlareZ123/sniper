import Std
set_option maxHeartbeats 2000000
namespace SmallShell77

def P (a b : Rat) := a*a*b*b-2*a*a*b+a*a-4*a*b*b+2*a*b+3*b*b

theorem stress_identity (a b h p : Rat) :
  let D := b-a
  let R := 1-a+a*h
  let z := (1-h)*(b-D*p)
  let W := (2*a*b/3-4*z)*(b*R-D*p)
  let Khh := a*b/3*(2-12*h+12*h*h)*(b-D*p)
  let Mpp := (1-h)/3*(2*(P b a-2*P a b-D*D)+6*(P a b-P b a+2*D*D)*p-12*D*D*p*p)
  W=Khh+Mpp := by
  unfold P
  grind

theorem positive_angular_endpoint (a b : Rat) :
  P b a-(b-a)*(b-a)=a*(a*(b*b-4*b+2)+2*b*(2-b)) := by
  unfold P
  grind

theorem compare_endpoints (a b : Rat) :
  P a b-P b a=2*(b-a)*(a+b-a*b) := by
  unfold P
  grind

theorem derivative_b (a b : Rat) :
  let Pb := 2*a*a*b-2*a*a-8*a*b+2*a+6*b
  3*P a b-b*Pb=a*a*(1-b)*(3-b)+4*a*b*(1-b)+3*b*b := by
  unfold P
  grind

def Knum (a b : Rat) := 3*a+3*b-a*b
def U0num (a b : Rat) := a*(a*(b*b-3*b+3)+b*(3-b))
def U1num (a b : Rat) := b*(b*(a*a-3*a+3)+a*(3-a))

theorem slice_U0 (a b : Rat) :
  3*P a b-(1-a)*b*(3*a+9*b-2*a*b)=U0num a b := by
  unfold P U0num
  grind

theorem slice_U1 (a b : Rat) :
  3*P b a-(1-b)*a*(9*a+3*b-2*a*b)=U1num a b := by
  unfold P U1num
  grind

theorem slice_product (a b : Rat) :
  U0num a b*U1num a b-a*b*(1-a)*(1-b)*Knum a b*Knum a b =
   3*a*b*(2*a+2*b-a*b)*(a*a*(1-b)+a*b*(1-b)+b*b) := by
  unfold U0num U1num Knum
  grind

#print axioms stress_identity
#print axioms positive_angular_endpoint
#print axioms compare_endpoints
#print axioms derivative_b
#print axioms slice_U0
#print axioms slice_U1
#print axioms slice_product
end SmallShell77
