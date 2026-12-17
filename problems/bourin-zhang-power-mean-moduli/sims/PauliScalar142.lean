import Std

set_option maxHeartbeats 0
set_option maxRecDepth 4096
set_option linter.unusedSimpArgs false

namespace PauliScalar142

theorem pivot_rearrangement (s T U S F : Rat)
    (hU : U*T = F*T-S*S) (hT : F-2*s*S=(1-s*s)*T) :
    U*T+(s*T-S)^2=T*T := by grind

theorem square_completion (a b z h : Rat) :
    h*(h*z*z-2*b*z+a)+(b*b-h*a)=(h*z-b)^2 := by grind

theorem orientation_det (E0 E1 J0 J1 a b x y : Rat)
    (ha : a*a=E0*J0) (hb : b*b=E1*J1) :
    (E0*y+E1*x)*(J0*y+J1*x)-(E0*J1+E1*J0+2*a*b)*x*y =
      (a*y-b*x)^2 := by grind

theorem transverse_det (A P B s x y : Rat) :
    (A+B*s*s*y*y)*(P+B*x*x)-(B*s*x*y)^2 =
      A*P+B*(A*x*x+P*s*s*y*y) := by grind

def pp : Rat := 3/2
def qq : Rat := 9/2
def ss : Rat := 4/5
def cc : Rat := 4/5
def rho : Rat := 1/27
def lp (z : Rat) : Rat := ((1+z*cc)+(1-z*cc)*rho)/2
def ls (z : Rat) : Rat := pp*((1+z*cc)/(1+ss)-(1-z*cc)*rho/(1-ss))/2
def lc (z : Rat) : Rat := z*(1-rho)/2
def lss (z : Rat) : Rat := pp*(pp-1)*((1+z*cc)/(1+ss)^2+(1-z*cc)*rho/(1-ss)^2)/2
def lsc (z : Rat) : Rat := z*pp*(1/(1+ss)+rho/(1-ss))/2
def avg (f : Rat → Rat) : Rat := ((lp 1)^3*f 1+(lp (-1))^3*f (-1))/((lp 1)^3+(lp (-1))^3)
def S : Rat := avg (fun z => ls z/lp z)/pp
def C : Rat := avg (fun z => lc z/lp z)/pp
def H : Rat := avg (fun z => lss z/lp z+2*(ls z/lp z)^2)/pp+(1-qq)*S*S
def I : Rat := avg (fun z => lsc z/lp z+2*ls z*lc z/(lp z)^2)/pp+(1-qq)*S*C
def K : Rat := avg (fun z => 2*(lc z/lp z)^2)/pp+(1-qq)*C*C
def A : Rat := 1-ss*S-cc*C

theorem ratio_exact : rho^2=((1-ss)/(1+ss))^3 ∧ 0 < rho := by
  simp [rho,ss]
  grind

theorem derivative_values :
    S=24065/45542 ∧ C=3380/9759 ∧ H=55048125/592592504 ∧
    I=76501100/222222189 ∧ K=1246375/95238081 ∧ A=20507/68313 := by
  decide +kernel

theorem strict_intermediate_hessian :
    A+(3/5)^2*K-2*(3/5)*I+H = -27216377/1777777512 ∧
    A+(3/5)^2*K-2*(3/5)*I+H < 0 := by
  have h := derivative_values
  obtain ⟨_,_,hH,hI,hK,hA⟩ := h
  rw [hH,hI,hK,hA]
  grind

#print axioms pivot_rearrangement
#print axioms square_completion
#print axioms orientation_det
#print axioms transverse_det
#print axioms ratio_exact
#print axioms derivative_values
#print axioms strict_intermediate_hessian
end PauliScalar142
