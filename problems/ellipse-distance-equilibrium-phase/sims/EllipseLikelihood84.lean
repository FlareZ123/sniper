import Std
set_option maxHeartbeats 4000000
namespace EllipseLikelihood84

-- Moving-boundary terms in the difference equation cancel exactly
-- because the constrained cumulative vanishes at its moving edge.
theorem moving_boundary_cancel (k v e db : Rat) (h : e = -v) :
    -db*k*v-db*k*e = 0 := by grind

-- Product determinant of the perturbed density and parameter derivative.
theorem determinant_difference (f fa ft fat e ea et eat : Rat) :
    (f+e)*(fat+eat)-(fa+ea)*(ft+et)-(f*fat-fa*ft) =
      f*eat+e*fat+e*eat-fa*et-ea*ft-ea*et := by grind

-- Determinant is unchanged in sign by the positive density factor
-- when taking a fixed-angle derivative.
theorem determinant_scale (f fa ft fat c ca : Rat) :
    (c*f)*(ca*ft+c*fat)-(ca*f+c*fa)*(c*ft) =
      c*c*(f*fat-fa*ft) := by grind

-- Expanded determinant at fixed original angle using z = a tan(t/2),
-- after multiplying the derivative by 2 ell and the square of density.
theorem ordinary_angle_numerator (q qz qzz w wz ell z : Rat) :
    2*ell*(wz*q-w*qz)-qz*q-z*(qzz*q-qz*qz) =
      q*(2*ell*wz-qz-z*qzz)-qz*(2*ell*w-z*qz) := by grind

-- If the perturbation magnitude is at most half the strict margin,
-- the perturbed determinant stays strictly negative.
theorem sign_margin (d e m : Rat) (hm : 0 < m) (hd : d <= -m)
    (he : e <= m/2) : d+e < 0 := by grind

-- Remove the parameter derivative of the positive prefactor when
-- comparing logarithmic slopes (the expanded numerator identity).
theorem prefactor_cancel (q qz w wz alpha : Rat) :
    (wz+alpha*qz)*q-(w+alpha*q)*qz = wz*q-w*qz := by grind

#print axioms moving_boundary_cancel
#print axioms determinant_difference
#print axioms determinant_scale
#print axioms ordinary_angle_numerator
#print axioms sign_margin
#print axioms prefactor_cancel
end EllipseLikelihood84

/-- Branch-1 ordinary-angle LR numerator. q=F_x, qx=F_xx,
    w=F_{x ell}, wx=F_{xx ell}; x=tan(t/2), ell=a^(-2). -/
def lrDet (q qx w wx : Rat) : Rat := q*wx - w*qx

theorem lrDet_expansion (q qx w wx : Rat) :
    lrDet q qx w wx = q*wx - w*qx := rfl

theorem aspect_orientation_identity (c d : Rat) :
    (-c)*d = -(c*d) := by grind

/-- The new interval is [286/2048,287/2048] in ell=1/a^2. -/
def slabLoNumerator : Nat := 286
def slabHiNumerator : Nat := 287
def slabDenominator : Nat := 2048

theorem slab_nonempty_numerators :
    slabLoNumerator < slabHiNumerator := by decide

/-- The upper endpoint is below 1/U^2, where U is the certified
    upper bound 2.60011967505963 for the threshold aspect a_*. -/
theorem slab_below_threshold_upper_bound :
    slabHiNumerator * 260011967505963^2 <
      slabDenominator * 100000000000000^2 := by decide

#print axioms lrDet_expansion
#print axioms aspect_orientation_identity
#print axioms slab_nonempty_numerators
#print axioms slab_below_threshold_upper_bound
