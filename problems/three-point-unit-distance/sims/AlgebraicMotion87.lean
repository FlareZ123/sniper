import Std

set_option warningAsError true

-- Scalar expansion of the unit-sphere circle-curvature identity (5).
def circlePoly (k pJ pA pH eJ eA eH hC hB : Rat) : Rat :=
  (k*k-1)*(pJ+pA+3*k*pH) + 2*k*(eJ+eA+3*k*eH) +
  (1+k*k)*(3*pA-3*hC-3*k*(eA+hB))

theorem circle_expand (k pJ pA pH eJ eA eH hC hB : Rat) :
  circlePoly k pJ pA pH eJ eA eH hC hB =
  (-pJ+2*pA-3*hC) + k*(-3*pH+2*eJ-eA-3*hB) +
  k*k*(pJ+4*pA+6*eH-3*hC) + k*k*k*(3*pH-3*eA-3*hB) := by
  unfold circlePoly
  grind

-- Four evaluations suffice to force the cubic and quadratic/constant constraints.
theorem circle_constraints (pJ pA pH eJ eA eH hC hB : Rat)
    (h0 : circlePoly 0 pJ pA pH eJ eA eH hC hB=0)
    (h1 : circlePoly 1 pJ pA pH eJ eA eH hC hB=0)
    (hm : circlePoly (-1) pJ pA pH eJ eA eH hC hB=0)
    (h2 : circlePoly 2 pJ pA pH eJ eA eH hC hB=0) :
    pH=eA+hB ∧ eH=hC-pA := by
  unfold circlePoly at h0 h1 hm h2
  grind

-- Trace of the symmetrized third derivative in dimension two.
theorem trace_arithmetic (a g : Rat) (h : a+2*g/3=2*a/3) : a = -2*g := by grind

-- This is the scalar coefficient identity in the final symmetrization.
theorem sym_cancel (gi gj gk dij dik djk ai aj ak : Rat)
    (hi : ai = -2*gi) (hj : aj = -2*gj) (hk : ak = -2*gk) :
    (dij*ak+dik*aj+djk*ai)/6 + (gi*djk+gj*dik+gk*dij)/3=0 := by
  grind

#print axioms circle_expand
#print axioms circle_constraints
#print axioms trace_arithmetic
#print axioms sym_cancel
