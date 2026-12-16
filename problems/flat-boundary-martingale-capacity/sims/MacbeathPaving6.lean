import Std
open Lean.Grind Std
namespace MacbeathPaving6
set_option maxHeartbeats 600000
set_option linter.unusedSectionVars false

section Ordered
variable {R : Type} [Field R] [LE R] [LT R] [LawfulOrderLT R]
  [IsLinearOrder R] [OrderedRing R]

-- Convex central-gap control after subtracting a supporting plane.
theorem central_nonnegative (a gp gm : R) (hp : 0 <= gp)
    (hm : 0 <= gm) (h : gp+gm <= 2*a) : gp <= 2*a ∧ gm <= 2*a := by grind

-- The chosen affine representative is nonnegative, with value <= 1 at x.
theorem representative_bound (a gx gp gm : R)
    (hx : gx <= 1) (hp : 0 <= gp) (hm : 0 <= gm)
    (h : gp+gm-2*gx <= 2*a) : gp <= 2+2*a ∧ gm <= 2+2*a := by grind

-- The product epigraph projection eliminates one vertical variable per gap.
theorem vertical_interval (fx fp fm a : R) (h : fp+fm-2*fx <= 2*a) :
    ∃ s : R, fp <= fx+a+s ∧ fm <= fx+a-s := by
  refine ⟨fp-fx-a, ?_⟩
  grind

theorem vertical_interval_converse (fx fp fm a s : R)
    (hp : fp <= fx+a+s) (hm : fm <= fx+a-s) : fp+fm-2*fx <= 2*a := by grind

-- If u is one eighth of a vector from S, 2u is one quarter;
-- the normalized epigraph shift and both gap values are <= a/2.
theorem outer_epigraph_shift (a gy gp gm : R) (ha : 0 <= a)
    (hg : 0 <= gy) (hy : 4*gy <= a) (hp : 2*gp <= a) (hm : 2*gm <= a) :
    gp <= a+2*gy ∧ gm <= a-2*gy := by grind

-- If u is one sixteenth of a vector from S, 4u is one quarter.
theorem inner_epigraph_shift (a gy gp gm : R) (ha : 0 <= a)
    (hg : 0 <= gy) (hy : 8*gy <= a) (hp : 2*gp <= a) (hm : 2*gm <= a) :
    gp <= a+4*gy ∧ gm <= a-4*gy := by grind

-- The inner 1/16 section is inside the reverse 1/8 section when
-- S(y) contains 3/4 S(x). The strict slack is deliberate.
theorem reciprocal_membership (u : R) (hu : 0 <= u) :
    (1/16 : R)*u <= (1/8 : R)*(3/4 : R)*u := by
  have h : (0 : R) <= (1/32 : R) := by grind
  have h2 := OrderedRing.mul_le_mul_of_nonneg_right h hu
  grind

-- Macbeath lower-inclusion algebra, coordinatewise.
theorem engulf_lower (q w u c : R) (hc : 0 < c) :
    (1-c)*(q+u)+c*(q+w/c)=q+w+(1-c)*u := by
  have hcn : c ≠ 0 := by grind
  grind

-- Upper inclusion is the corresponding barycentric identity after
-- clearing the positive denominator 1+c.
theorem engulf_upper (q w u c : R) (hc : 0 < c) :
    (q+w+u)+c*(q-w/c)=(1+c)*q+u := by
  have hcn : c ≠ 0 := by grind
  grind

end Ordered

-- Pure rational versions of row scaling constants; all dimensions follow
-- by taking the d-th power of the underlying positive scale identity.
theorem row_scale : (1/16 : Rat) / (5/4 : Rat) = 1/20 := by grind

theorem reciprocal_slack : (1/16 : Rat) < (1/8 : Rat)*(3/4 : Rat) := by grind

#print axioms central_nonnegative
#print axioms representative_bound
#print axioms vertical_interval
#print axioms vertical_interval_converse
#print axioms outer_epigraph_shift
#print axioms inner_epigraph_shift
#print axioms reciprocal_membership
#print axioms engulf_lower
#print axioms engulf_upper
#print axioms row_scale
#print axioms reciprocal_slack
end MacbeathPaving6
