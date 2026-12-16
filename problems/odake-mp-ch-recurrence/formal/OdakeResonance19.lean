import Std
namespace OdakeResonance19
set_option maxHeartbeats 4000000

def E (n : Rat) := n*(n+4)
def u (n : Rat) := (n+2)*(3*n^3+6*n^2-49*n-84)/(144*(n+1))
def v (n : Rat) := (n-1)*(45*n^6+117*n^5-1641*n^4-7641*n^3-5116*n^2+16412*n+18480)/(207360*(n+1))
def r2 (n : Rat) := u n - 4/3 - u (n+4)
def diag (n : Rat) := v n - 4/3*u n - v (n+4) - r2 n*u (n+2)
def R (z : Rat) := (81*z^3+666*z^2+1401*z+268)/(3456*(z+3))
def D (z : Rat) := (1-4*z-16)*4*(4-4*z-16)*9*(9-4*z-16)*16*(16-4*z-16)
def I (z : Rat) := -(8/3)*z*(4*z+7)*(4*z+15)*(81*z^3+666*z^2+1401*z+268)

theorem central_difference (t : Rat) :
  ((t+1/2)^4-4/3*(t+1/2)^2)-((t-1/2)^4-4/3*(t-1/2)^2) = 4*t*(t^2-5/12) := by grind

theorem denominator_factor (z : Rat) : D z = 9216*z*(z+3)*(4*z+7)*(4*z+15) := by unfold D; grind

theorem multiplied_identity (z : Rat) (h : z+3 ≠ 0) : I z = -D z * R z := by
  rw [denominator_factor]
  unfold I R
  grind

theorem boundary_jump :
  v 0 = -77/864 ∧ diag 0 = 67/2592 ∧ diag 0-v 0=149/1296 ∧ R 0=67/2592 ∧ D 0=0 ∧ I 0=0 ∧ diag 0-v 0 ≠ R 0 := by
  unfold diag r2 u v R D I
  grind

theorem strip_margin : (5:Rat)/12 > (1/2)^2 ∧ 2 < 2*(5/3:Rat)-1 ∧ 2*((5/3:Rat)+5/6)=5 := by grind


theorem diag_formula (n : Rat) (h1 : n+1 ≠ 0) (h3 : n+3 ≠ 0) (h5 : n+5 ≠ 0) : diag n = R (E n) := by
  have hz : E n+3 = (n+1)*(n+3) := by unfold E; grind
  have hn : E n+3 ≠ 0 := by rw [hz]; grind
  have hu (x : Rat) (hx : x+1 ≠ 0) : u x = (x^3/48+x^2/16-23*x/72-17/18) - 2/9/(x+1) := by unfold u; grind
  have hv (x : Rat) (hx : x+1 ≠ 0) : v x = (x^6/4608+x^5/7680-119*x^4/13824-281*x^3/13824+337*x^2/10368+3697*x/51840-53/864)-1/36/(x+1) := by unfold v; grind
  have hr (z : Rat) (hz : z+3 ≠ 0) : R z = 3*z^2/128+47*z/384+11/288-1/27/(z+3) := by unfold R; grind
  unfold diag r2
  rw [hu n h1, hu (n+2) (by grind), hu (n+4) (by grind), hv n h1, hv (n+4) (by grind), hr _ hn, hz]
  grind


def A (n : Rat) := n*(n-1)*(3*n^2+15*n+8)/(144*(n+1))
def B (n : Rat) := (n-3)*(n-2)*(n-1)*(45*n^4+342*n^3+699*n^2-78*n-280)/(207360*(n+1))
def h1 (n : Rat) := n*(n-1)*(3*n^2+15*n+8)/36
def h2 (n : Rat) := n*(n-3)*(n-2)*(n-1)*(3*n^2+18*n+5)/1080
def F0 (n : Rat) := (3*n+1)/3
def F1 (n : Rat) := (3*n^3-6*n^2-93*n-28)/72
def F2 (n : Rat) := n*(n-1)*(3*n^3-22*n^2-267*n+318)/5760

theorem ordinary_first (n : Rat) (h : n+1 ≠ 0) : (E n-E (n-2))*A n=h1 n := by
  unfold E A h1; grind

theorem ordinary_second (n : Rat) (h : n+1 ≠ 0) : (E n-E (n-4))*B n=h2 n+A n*h1 (n-2) := by
  unfold E A B h1 h2; grind

theorem deformed_first (n : Rat) (h : n+1 ≠ 0) : F0 n*u n=F1 n+A n*F0 (n-2) := by
  unfold F0 F1 u A; grind

theorem deformed_second (n : Rat) (h : n+1 ≠ 0) : F0 n*v n=F2 n+A n*F1 (n-2)+B n*F0 (n-4) := by
  unfold F0 F1 F2 v A B; grind

def H (a b : Rat) (f : Rat → Rat) (t : Rat) := (t+a)*(t+b)*(f (t+1)-f t)+(a-t)*(b-t)*(f (t-1)-f t)
def xi (t : Rat) := t^2-5/12
def F (f : Rat → Rat) (t : Rat) := (5/3+t-1/2)*xi (t-1/2)*f (t+1/2)+(5/3-t-1/2)*xi (t+1/2)*f (t-1/2)
def p0 (_ : Rat) : Rat := 1
def p2 (t : Rat) := t^2+A 2
def p4 (t : Rat) := t^4+A 4*t^2+B 4
def q0 (t : Rat) := t^2-7/6
def q2 (t : Rat) := t^4-67/54*t^2-13/162
def q4 (t : Rat) := t^6+t^4/15-3767/2160*t^2-931/12960

theorem seed_eigen (t : Rat) : H (-2/3) (5/6) xi t=8/3*xi t := by unfold H xi; grind

theorem ordinary_boundary (t : Rat) : H (5/3) (5/6) p0 t=0 ∧ H (5/3) (5/6) p2 t=12*p2 t ∧ H (5/3) (5/6) p4 t=32*p4 t := by
  unfold H p0 p2 p4 A B; grind

theorem deformed_boundary (t : Rat) : F p0 t=q0 t/3 ∧ F p2 t=7/3*q2 t ∧ F p4 t=13/3*q4 t := by
  unfold F p0 p2 p4 A B q0 q2 q4 xi; grind

theorem exact_boundary_recurrence (t : Rat) : (t^4-4/3*t^2)*q0 t=q4 t-77/30*q2 t+149/1296*q0 t := by
  unfold q0 q2 q4; grind

#print axioms ordinary_first
#print axioms ordinary_second
#print axioms deformed_first
#print axioms deformed_second
#print axioms seed_eigen
#print axioms ordinary_boundary
#print axioms deformed_boundary
#print axioms exact_boundary_recurrence

#print axioms diag_formula
#print axioms central_difference
#print axioms denominator_factor
#print axioms multiplied_identity
#print axioms boundary_jump
#print axioms strip_margin
end OdakeResonance19
