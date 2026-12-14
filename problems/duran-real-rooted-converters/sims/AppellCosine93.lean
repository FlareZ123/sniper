import Std

set_option warningAsError true
set_option linter.unusedSectionVars false
set_option maxHeartbeats 2000000
open Lean.Grind Std
namespace AppellCosine93
variable {R : Type} [Field R] [LE R] [LT R] [LawfulOrderLT R]
  [IsLinearOrder R] [OrderedRing R]

-- Modulus difference for a real root and for one conjugate pair.
theorem real_root_comparison (x u y a : R) :
    ((x-u)^2+(y+a)^2)-((x-u)^2+(y-a)^2)=4*a*y := by grind

theorem conjugate_pair_comparison (x u y a v : R) :
    ((x-u)^2+(y+a-v)^2)*((x-u)^2+(y+a+v)^2)
    -((x-u)^2+(y-a-v)^2)*((x-u)^2+(y-a+v)^2)
    =8*a*y*((x-u)^2+y^2+a^2-v^2) := by grind

theorem strip_pair_positive (x u y a v : R)
    (ha : 0 < a) (hy : 0 < y) (hv : v^2 <= a^2+y^2) (hx : x ≠ u) :
    0 < 8*a*y*((x-u)^2+y^2+a^2-v^2) := by
  have hxy : 0 < (x-u)^2 := OrderedRing.sq_pos (by grind)
  have h1 : 0 < 8*a := by grind
  have h2 := OrderedRing.mul_pos h1 hy
  have h3 := OrderedRing.mul_pos h2 (show 0 < (x-u)^2+y^2+a^2-v^2 by grind)
  grind

-- At a double zero of Re(C(x)((x-u+i)^2+v^2)), put
-- c=cos(arg C), s=sin(arg C), w=-(arg C)', d=x-u, k=v^2-1.
-- The value and differentiated equations have no singular case at c=0.
theorem collision_linear_system (c s w d k : R)
    (hunit : c^2+s^2=1)
    (hvalue : c*(d^2+k)-2*s*d=0)
    (hderiv : s*w*(d^2+k)+2*c*d+2*c*w*d-2*s=0) :
    (c^2+w)*d=s*c ∧ (c^2+w)*(d^2+k)=2*s^2 := by
  have h1 := congrArg (fun z : R => c*z) hderiv
  have h2 := congrArg (fun z : R => s*w*z) hvalue
  have h3 := congrArg (fun z : R => s*z) hderiv
  have h4 := congrArg (fun z : R => (1+w)*c*z) hvalue
  have h5 := congrArg (fun z : R => d*z) hunit
  have h6 := congrArg (fun z : R => (d^2+k)*z) hunit
  have h7 := congrArg (fun z : R => w*d*z) hunit
  have h8 := congrArg (fun z : R => w*(d^2+k)*z) hunit
  grind

theorem collision_k_formula (c s w d k M : R)
    (hM : M=c^2+w) (hd : M*d=s*c) (hk : M*(d^2+k)=2*s^2) :
    M^2*k=s^2*(c^2+2*w) := by
  have h1 := congrArg (fun z : R => z^2) hd
  have h2 := congrArg (fun z : R => M*z) hk
  grind

theorem collision_converse (c s w d k M : R)
    (hunit : c^2+s^2=1) (hM : M=c^2+w) (hn : M ≠ 0)
    (hd : M*d=s*c) (hk : M*(d^2+k)=2*s^2) :
    c*(d^2+k)-2*s*d=0 ∧
    s*w*(d^2+k)+2*c*d+2*c*w*d-2*s=0 := by
  have h1 : M*(c*(d^2+k)-2*s*d)=0 := by grind
  have h2 : M*(s*w*(d^2+k)+2*c*d+2*c*w*d-2*s)=0 := by
    have h3 := congrArg (fun z : R => w*s*z) hunit
    grind
  grind

theorem k_d_bound (c s w d k M : R)
    (hM : M=c^2+w) (hw : 0 < w)
    (hd : M*d=s*c) (hk : M^2*k=s^2*(c^2+2*w)) : d^2 <= k := by
  have hsq := congrArg (fun z : R => z^2) hd
  have h1 := OrderedRing.mul_nonneg (OrderedRing.sq_nonneg (a := s)) (show 0 <= 2*w by grind)
  have hc := OrderedRing.sq_nonneg (a := c)
  have hMpos : 0 < M := by grind
  have hM2 := OrderedRing.mul_pos hMpos hMpos
  have h2 : 0 <= M^2*(k-d^2) := by grind
  by_cases h : d^2 <= k
  · exact h
  · have h3 := OrderedRing.mul_pos hM2 (show 0 < d^2-k by grind)
    grind

theorem energy_split (N n u k S S0 : R)
    (hN : N=n+2)
    (hS : N*S=N*S0+2*N*(1+k+u^2)-4*u^2) :
    N*S=2*N+N*S0+2*N*k+2*n*u^2 := by grind

#print axioms real_root_comparison
#print axioms conjugate_pair_comparison
#print axioms strip_pair_positive
#print axioms collision_linear_system
#print axioms collision_k_formula
#print axioms collision_converse
#print axioms k_d_bound
#print axioms energy_split
end AppellCosine93
