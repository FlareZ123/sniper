import Std

/-! Rational checks for the new mixed rare/main-bias tangent repair. The
    analytic real moment-map and separation arguments are in the manuscript. -/
namespace MixedRareMainBias79

-- A quadratic in (z,y,u), chart u=1. D is its y^2 coefficient.
def eval (A B C D E F Z R : Rat) : Rat := A*Z^2+B*Z*R+C*Z+D*R^2+E*R+F

-- The coefficient conditions from value and two gradient equations at the
-- interior rare/main atom, plus the two axis derivative conditions.
theorem pair_coeff_elimination (A B C D E F P beta e g : Rat)
    (he : e ≠ 0) (hg : g ≠ 0) (hP : P = beta+g*e)
    (hD : D = 0) (hz : 2*A*P+B*e+C=0) (hy : B*P+2*D*e+E=0)
    (hp : eval A B C D E F P e=0) (hr : eval A B C D E F beta 0=0) :
    B = -A*g ∧ C = -A*(P+beta) ∧ E = A*g*P ∧ F = A*P*beta := by
  have hC : C = -2*A*P-B*e := by grind
  have hE : E = -B*P := by grind
  have hF : F = A*P^2+B*P*e := by
    simp [eval, hD, hC, hE] at hp
    grind
  have hprod : e*e*g*(A*g+B)=0 := by
    simp [eval, hD, hC, hE, hF] at hr
    grind
  have heg : e*e*g ≠ 0 := by
    grind
  have hb : A*g+B=0 := by grind
  constructor
  · grind
  constructor
  · grind
  constructor
  · grind
  · grind

-- Homogeneous expansion of the odd-pair annihilator after elimination.
theorem annihilator_factor (A P beta g z y u : Int) :
    A*z^2-A*g*z*y-A*(P+beta)*z*u+A*g*P*y*u+A*P*beta*u^2 =
      A*(z-P*u)*(z-g*y-beta*u) := by grind

-- Symmetric duplication leaves the first moment unchanged and the two
-- second-order residuals change by precisely the indicated independent terms.
theorem duplicate_first (m a delta : Rat) :
    (m/2)*(a+delta)+(m/2)*(a-delta)=m*a := by grind

theorem duplicate_cost (m C a delta : Rat) :
    (m/2)*C*(a+delta)^2+(m/2)*C*(a-delta)^2-m*C*a^2=m*C*delta^2 := by grind

theorem duplicate_pair (m a b delta v : Rat) :
    (m/2)*(a+delta)*(b+v)+(m/2)*(a-delta)*(b-v)-m*a*b=m*delta*v := by grind

-- Nonzero mass and rare velocity make the mixed residual freely correctable.
theorem exact_pair_repair (m delta residual : Rat)
    (hm : m ≠ 0) (hd : delta ≠ 0) :
    residual + m*delta*(-residual/(m*delta)) = 0 := by
  have h : m*delta ≠ 0 := by grind
  grind

-- Algebra of the exact signed cross term in a common Hessian square.
theorem cross_completion (h11 h12 h22 x1 x2 y1 y2 : Int) :
    h11*(x1+y1)^2+2*h12*(x1+y1)*(x2+y2)+h22*(x2+y2)^2 =
      (h11*x1^2+2*h12*x1*x2+h22*x2^2)+
      (h11*y1^2+2*h12*y1*y2+h22*y2^2)+
      2*(h11*x1*y1+h12*(x1*y2+x2*y1)+h22*x2*y2) := by grind

-- The mixed pair character of q1 A' is 4 X^4 Vi Y, whose apolar
-- factorial weight 4!*1!*1!/48 is exactly 1/2.
theorem odd_pair_apolar (eta zeta ai ar : Rat) :
    (24/48 : Rat)*4*(eta*ar+zeta*ai)=2*(eta*ar+zeta*ai) := by grind

abbrev Vec4 := Fin 4 → Rat
abbrev Mat4 := Fin 4 → Vec4

def dot (v w : Vec4) : Rat := v 0*w 0+v 1*w 1+v 2*w 2+v 3*w 3
def mul (M : Mat4) (v : Vec4) : Vec4 := fun i => dot (M i) v

def D : Mat4 := fun i j =>
  #[#[40088/253125,0,0,0],#[0,32/3375,0,0],
    #[0,0,338/193,382/193],#[0,0,382/193,450/193]][i.val]![j.val]!
def ell : Vec4 := fun i => #[5696/75,-24/5,8,0][i.val]!
def l : Vec4 := fun i => #[352/135,-80/9,12,4][i.val]!
def vstar : Vec4 := fun i => #[-12438019125/53128094,-29369346525/425024752,
  -3115739997/212512376,2770224661/212512376][i.val]!
def k : Rat := 73041993/212512376

theorem central_constraint : dot l vstar = -120 := by decide +kernel

theorem central_stationary : ∀ i : Fin 4, 2*mul D vstar i+ell i=2*k*l i := by decide +kernel

theorem central_PD_pivots : D 0 0>0 ∧ D 1 1>0 ∧ D 2 2>0 ∧
    D 2 2*D 3 3-(D 2 3)^2>0 := by decide +kernel

def Qhat : Rat := dot vstar (mul D vstar)+dot ell vstar

theorem central_min_value : Qhat = -937618484139/106256188 := by decide +kernel

-- e*L_tau = (4336 sqrt(15)/15)*(4/sqrt(15)).
theorem central_threshold : -((17344/15 : Rat)+(32/225)*Qhat)/30 =
    98340900932/29884552875 := by decide +kernel

#print axioms pair_coeff_elimination
#print axioms annihilator_factor
#print axioms duplicate_first
#print axioms duplicate_cost
#print axioms duplicate_pair
#print axioms exact_pair_repair
#print axioms cross_completion
#print axioms odd_pair_apolar
#print axioms central_constraint
#print axioms central_stationary
#print axioms central_PD_pivots
#print axioms central_min_value
#print axioms central_threshold
end MixedRareMainBias79
