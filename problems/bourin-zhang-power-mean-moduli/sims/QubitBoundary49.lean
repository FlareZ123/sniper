import Std

namespace QubitBoundary49
set_option maxRecDepth 100000
set_option maxHeartbeats 0
set_option exponentiation.threshold 12000

def p : Rat := 3/2
def q : Rat := 5504/1563
def u : Rat := 27522068/100000000
def R : Rat := 8163187/100000000
def k : Rat := 39817348/10000000
def zhi : Rat := 27890602521/10000000000000

def s : Rat := (1-u^2)/(1+u^2)
def rho : Rat := u^3
def c : Rat := (1-R)*(1+rho)/((1+R)*(1-rho))
def D : Rat := 1-c^2
def a (e : Rat) : Rat := (1+e*c)/2
def b (e : Rat) : Rat := 1-a e
def L (e : Rat) : Rat := a e+b e*rho
def Ls (e : Rat) : Rat := p*(a e/(1+s)-b e*rho/(1-s))
def Lc (e : Rat) : Rat := e*(1-rho)/2
def Lss (e : Rat) : Rat := p*(p-1)*(a e/(1+s)^2+b e*rho/(1-s)^2)
def Lsc (e : Rat) : Rat := e*p*(1/(1+s)+rho/(1-s))/2
def d (e : Rat) : Rat := (Lc e-k*Ls e)/L e
def lam (e : Rat) : Rat := d e/p
def mu (e : Rat) : Rat := 1+(-s*Ls e-c*Lc e+D*(k^2*Lss e-2*k*Lsc e))/(p*L e)+(1/p)*(1/p-1)*D*(d e)^2
def V : Rat := D*(lam 1-lam (-1))^2
def M : Rat := mu 1+mu (-1)+(q-1)*V
def N (z : Rat) : Rat := mu 1+M*z+mu (-1)*z^2

theorem interior : 0 < u ∧ u < 1 ∧ u^3 < R ∧ R < 1/8 ∧ 0 < s ∧ s < 1 ∧ 0 < c ∧ c < 1 := by decide +kernel

theorem power_ratio : q/p = (11008/4689 : Rat) := by decide +kernel

theorem root_upper : (8163187 : Nat)^11008 * 10000000000000^4689 < 100000000^11008 * 27890602521^4689 := by decide +kernel

theorem z_bound : 0 < zhi ∧ zhi < 1/300 := by decide +kernel

theorem derivative_bounds : mu 1 < -1/10 ∧ 0 < mu (-1) ∧ 0 ≤ V ∧ V < 3 ∧ 0 < M := by decide +kernel

theorem negative_numerator : N zhi < -1/10000000000 := by decide +kernel

theorem bracket_width : q - (33517/9518 : Rat) = 1/14876634 := by decide +kernel

#print axioms interior
#print axioms power_ratio
#print axioms root_upper
#print axioms z_bound
#print axioms derivative_bounds
#print axioms negative_numerator
#print axioms bracket_width

end QubitBoundary49

namespace QubitBoundary49

theorem weight_concavity_identity (a b w v t q l : Rat) :
  ((1-t)*w+t*v)*a + (1-((1-t)*w+t*v))*b + (q-1)*((1-t)*w+t*v)*(1-((1-t)*w+t*v))*l^2
  = (1-t)*(w*a+(1-w)*b+(q-1)*w*(1-w)*l^2) + t*(v*a+(1-v)*b+(q-1)*v*(1-v)*l^2)
    + (q-1)*t*(1-t)*(v-w)^2*l^2 := by grind

#print axioms weight_concavity_identity
end QubitBoundary49
