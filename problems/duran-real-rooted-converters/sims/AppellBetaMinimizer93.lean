import Std

set_option warningAsError true
set_option linter.unusedSectionVars false
set_option maxHeartbeats 2000000
open Lean.Grind Std
namespace AppellBetaMinimizer93
variable {R : Type} [Field R] [LE R] [LT R] [LawfulOrderLT R]
  [IsLinearOrder R] [OrderedRing R]

-- Determinant of a coefficient row and its derivative under the exact
-- angular two-vector ODE. Derivatives of row entries are Ap,Bp.
theorem angular_collision_det (m nu t s A B Ap Bp : R) :
    A*(s*Bp-m*A-nu*t*B)-B*(s*Ap+m*t*A+nu*B)
    =s*(A*Bp-B*Ap)-(m*A^2+(m+nu)*t*A*B+nu*B^2) := by grind

theorem determinant_split (m nu t A B : R) :
    m*A^2+(m+nu)*t*A*B+nu*B^2
    =m*(A^2+2*t*A*B+B^2)+(nu-m)*(t*A*B+B^2) := by grind

theorem angular_basis_wronskian (m nu t h k : R) :
    h*(nu*(h-t*k))-k*(m*(t*h-k))
    =nu*h^2+m*k^2-(m+nu)*t*h*k := by grind

-- Pure pair recurrence collision equations, including the derivative
-- of c-b(1+x^2). T is the correction to the pair's real-center parameter.
theorem beta_pair_collision (b x a c g gp T : R)
    (hg : gp ≠ 0) (hT : gp*T=(1+b)*g-2*b*x)
    (hv : ((1+b)*x-a)*g+c-b*(1+x^2)=0)
    (hd : (1+b)*g+((1+b)*x-a)*gp-2*b*x=0) :
    a=(1+b)*x+T ∧ c=b*(1+x^2)+g*T := by
  have h : gp*((1+b)*x-a+T)=0 := by grind
  grind

theorem beta_pair_converse (b x g gp T : R)
    (hT : gp*T=(1+b)*g-2*b*x) :
    ((1+b)*x-((1+b)*x+T))*g+(b*(1+x^2)+g*T)-b*(1+x^2)=0 ∧
    (1+b)*g+((1+b)*x-((1+b)*x+T))*gp-2*b*x=0 := by grind

-- Unscaled Riccati equation with denominators cleared.
theorem beta_riccati (m n lam x g gp : R)
    (h : (1+x^2)*(gp-m)=-g*(2*(n+lam)*x-(n+2*lam)*g)) :
    (1+x^2)*gp=m*(1+x^2)+(n+2*lam)*g^2-2*(n+lam)*x*g := by grind

-- Lower bound by completing the square in the pure correction numerator.
theorem numerator_lower (b x g : R) (hb : 0 <= b) (hb1 : b <= 1) :
    g^2/2-2*x^2 <= (1+b)*g^2-2*b*x*g := by
  have h1 := OrderedRing.sq_nonneg (a := g-2*b*x)
  have h2 := OrderedRing.sq_nonneg (a := g)
  have h3 := OrderedRing.mul_nonneg hb h2
  have h4 := OrderedRing.mul_nonneg hb (show 0 <= 1-b by grind)
  have hb2 : 0 <= 1-b^2 := by grind
  have h5 := OrderedRing.mul_nonneg hb2 (OrderedRing.sq_nonneg (a := x))
  grind

-- At a zero of g, the c parameter has identically zero derivative:
-- this cancellation is why the odd minimizer displacement is O(N^-3).
theorem c_derivative_at_basic_zero (b x gp T : R)
    (hT : gp*T=-2*b*x) : 2*b*x+gp*T=0 := by grind

-- Strict energy removal after O(S0/N) comparison; used when all lower
-- transfer rows share the same matrix up to the O(S0/N) remainder.
theorem background_strict (N S S0 Sp K : R)
    (hN : 0 < N) (hK : K < N) (hS0 : 0 < S0)
    (hcmp : N*(Sp-S+S0)<=K*S0) : Sp<S := by
  have h := OrderedRing.mul_lt_mul_of_pos_right hK hS0
  by_cases hn : Sp<S
  · exact hn
  · have hh := OrderedRing.mul_nonneg (show 0<=Sp-S by grind) (show 0<=N by grind)
    grind

#print axioms angular_collision_det
#print axioms determinant_split
#print axioms angular_basis_wronskian
#print axioms beta_pair_collision
#print axioms beta_pair_converse
#print axioms beta_riccati
#print axioms numerator_lower
#print axioms c_derivative_at_basic_zero
#print axioms background_strict
end AppellBetaMinimizer93
