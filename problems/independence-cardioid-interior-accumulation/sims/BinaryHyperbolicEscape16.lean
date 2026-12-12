import Std
set_option warningAsError true
open Lean.Grind
namespace BinaryHyperbolicEscape16
variable {F : Type} [Field F]

-- Schwarz--Pick radial bound q = r(r+k)/(1+kr).  The cross-ratio
-- quotient for the hyperbolic deficit is (1+r)^2/(1+r^2+2kr).
theorem deficit_num (r k q : F) (h : q*(1+k*r)=r*(r+k)) :
    (1-q)*(1+k*r)=1-r*r := by grind

theorem deficit_den (r k q : F) (h : q*(1+k*r)=r*(r+k)) :
    (1+q)*(1+k*r)=1+r*r+2*k*r := by grind

theorem deficit_margin_identity (r k : F) :
    (1+r)*(1+r)-(1+r*r+2*k*r)=2*r*(1-k) := by grind

variable [LE F] [LT F] [Std.IsLinearOrder F]
    [Std.LawfulOrderLT F] [OrderedRing F]

-- Uniform margin for r in [1/2,1) and k in [0,1).
theorem uniform_margin (r k : F) (hr : 1/2 <= r) (hr1 : r < 1)
    (_hk : 0 <= k) (hk1 : k < 1) :
    (1+r)*(1+r) >= (1+(1-k)/4)*(1+r*r+2*k*r) := by
  have hr0 : 0 <= r := by grind
  have hrle : r <= 1 := by grind
  have hk0 : 0 <= 1-k := by grind
  have hk' : k <= 1 := by grind
  have hrr := OrderedRing.mul_le_mul_of_nonneg_right hrle hr0
  have hkr := OrderedRing.mul_le_mul_of_nonneg_right hk' hr0
  have hD : 1+r*r+2*k*r <= 4 := by grind
  have hDmul := OrderedRing.mul_le_mul_of_nonneg_right hD (show 0 <= (1-k)/4 by grind)
  have hR : 1 <= 2*r := by grind
  have hRmul := OrderedRing.mul_le_mul_of_nonneg_right hR hk0
  have he := deficit_margin_identity r k
  grind

-- A negative path increment can only be unary; costs and downward
-- drift can be aggregated without knowing a bound on tree depth.
theorem drift_budget (P N A U H : F) (_hP : 0 <= P)
    (hN : N <= A*U) (hfall : P-N <= -H) : P+H <= A*U := by grind

-- The block selection in the proof is a pigeonhole argument: if
-- disjoint paired-unary blocks have total positive cost <= A U,
-- and U <= 3 b, not every one can exceed 3 A.
theorem mean_block_budget (A U b T : F) (hA : 0 <= A)
    (hU : U <= 3*b) (hT : T <= A*U) : T <= (3*A)*b := by
  have h := OrderedRing.mul_le_mul_of_nonneg_left hU hA
  grind

-- floor(U/2) disjoint consecutive pairs, U >= 2.
theorem pair_count (u : Nat) (hu : 2 <= u) : u <= 3*(u/2) := by omega

-- Crossing an escaping path's half-height cannot be binary.
theorem crossing_edge (parent child half delta A : F)
    (hparent : half < parent) (hchild : child <= half)
    (hdelta : 0 < delta) (hedge : child-parent >= delta ∨ child-parent >= -A) :
    child-parent >= -A ∧ half-A < child := by
  grind

#print axioms deficit_num
#print axioms deficit_den
#print axioms deficit_margin_identity
#print axioms uniform_margin
#print axioms drift_budget
#print axioms mean_block_budget
#print axioms pair_count
#print axioms crossing_edge
end BinaryHyperbolicEscape16
