import Std

namespace ConductanceCutoffDirector
def m0 : Rat := 9000000
def k : Rat := 212
def eps : Rat := k*(k-1)/(2*m0)
def D : Rat := 1/(k+1)+k/(2*m0)
def r : Rat := 3219/10000
def kap : Rat := (1-3*r)/(1-r)
def alpha : Rat := 6*r/(1+3*r)
def beta : Rat := r*(1-eps)
def a : Rat := 1/3-beta+1/m0
def eta : Rat := 1-alpha+3/m0
def R : Rat := 6*eta+6/m0
def g : Rat := alpha-R
def X : Rat := 7/12*(1+1/m0)
def Z : Rat := 2*X-1+kap*(1-X)
def lam : Rat := 3/10

theorem parameter_domains : 0 < m0 ∧ 0 < k ∧ k*(k-1)/2 < m0 ∧
    0 < eps ∧ eps < 1/2 ∧ 0 < D ∧ D < 1 ∧ 1 <= m0*D ∧
    0 < r ∧ r < 1/3 ∧ 0 <= kap ∧ kap < 2 ∧ 0 < alpha ∧
    0 < beta ∧ 0 < a ∧ 0 < eta ∧ 0 < R ∧ 0 < g ∧ 0 < lam ∧ lam < 1 := by
  decide +kernel

theorem discrepancy_gap : eps+(19/18)*D+1/(2*m0) < 1/9-r*r := by
  decide +kernel
theorem three_heavy_impossible : (1+eps)/(5*(1-eps)) < r := by
  decide +kernel
theorem singleton_small_gap : 5-7*kap > 0 ∧
    1/4-(63/20)*kap > 9/m0+9*(2-2*r/(1+r))*D/(1-D) := by
  decide +kernel
theorem singleton_large_gap : X < 2/3 ∧ Z < 1-X ∧
    (5/7)*(11/20)*m0 > k ∧ 4/81 > 2*k/m0+19*D/36+1/(4*m0) := by
  decide +kernel
theorem heavy_identities : 2-(1+r)/(1-r)=kap ∧
    ((1-3*r)*alpha+6*r)/2=alpha := by
  decide +kernel
theorem perturbation_lower : 1-(1+lam)*(1+3/m0-2*beta) > 0 := by
  decide +kernel
theorem perturbation_upper : (1-lam)*g > 1-(1+lam)*beta+lam*R := by
  decide +kernel
theorem variance_coefficients : 3+27/(2*lam)=48 ∧
    (6/lam+6)*6=156 ∧ 6/lam+12=32 := by
  decide +kernel
theorem residual_cutoff : 7*eta+48/m0+(156*a*a+32*a*R+4*R*R)/g < 1/4 := by
  decide +kernel
theorem clean_tail_count (m z M : Int) (hm : 1 <= m)
    (h : m = 3*z+M) (hM : 4*M < m) (hn : 0 <= M) :
    z >= M ∧ z >= 1 := by omega
theorem forest_rearrange (m w b S loss : Int)
    (h : 9*(b-1-S-loss) <= 2*(2*(m-w)+b-S)) :
    7*(b-S) <= 4*(m-w)+9*(1+loss) := by omega

#print axioms parameter_domains
#print axioms discrepancy_gap
#print axioms three_heavy_impossible
#print axioms singleton_small_gap
#print axioms singleton_large_gap
#print axioms heavy_identities
#print axioms perturbation_lower
#print axioms perturbation_upper
#print axioms variance_coefficients
#print axioms residual_cutoff
#print axioms clean_tail_count
#print axioms forest_rearrange
end ConductanceCutoffDirector
