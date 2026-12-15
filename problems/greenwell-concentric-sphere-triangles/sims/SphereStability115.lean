import Std

/-! Rational algebra for the explicit all-d radius-spread stability bound.
The real density, power inequalities, integration and probability are separate
analytic obligations, not asserted by this file. -/
namespace SphereStability115
set_option maxHeartbeats 0

theorem pair_component_bound (u v t : Rat) (hu : 0 ≤ u) (huv : u ≤ v)
    (ht : 0 ≤ t) (ht2 : t ≤ 1/2) :
    (u-v*t)*(u-v*t) ≤ v*v*(1-t*t) := by
  have hv : 0 ≤ v := by grind
  have h0 : 0 ≤ v*(1-t) := Rat.mul_nonneg hv (by grind)
  have hx : 0 ≤ v*(1-2*t) := Rat.mul_nonneg hv (by grind)
  have hl : -(v*(1-t)) ≤ u-v*t := by grind
  have hr : u-v*t ≤ v*(1-t) := by grind
  have hprod : 0 ≤ (v*(1-t)-(u-v*t))*(v*(1-t)+(u-v*t)) :=
    Rat.mul_nonneg (by grind) (by grind)
  have hsq : (u-v*t)*(u-v*t) ≤ (v*(1-t))*(v*(1-t)) := by grind
  have hrest : 0 ≤ 2*t*(1-t) := Rat.mul_nonneg (by grind) (by grind)
  have hh : 0 ≤ v*v*(2*t*(1-t)) := Rat.mul_nonneg (Rat.mul_nonneg hv hv) hrest
  grind

theorem cleared_half_threshold (u v w t s : Rat) (hu : 0 ≤ u) (huv : u ≤ v)
    (huw : u ≤ w) (ht : 0 ≤ t) (ht2 : t ≤ 1/2)
    (hs : s = u*u+v*v-2*u*v*t) :
    2*(u*u-u*v*t)*(u*u-u*v*t) ≤ w*w*s := by
  have h := pair_component_bound u v t hu huv ht ht2
  have hv : 0 ≤ v := by grind
  have ht0 : 0 ≤ 1-t*t := by
    have hp := Rat.mul_nonneg (show 0 ≤ 1-t by grind) (show 0 ≤ 1+t by grind)
    grind
  have hsq := Rat.mul_nonneg (Rat.mul_nonneg hv hv) ht0
  have hpos : 0 ≤ (u-v*t)*(u-v*t) := by
    by_cases h : 0 ≤ u-v*t
    · exact Rat.mul_nonneg h h
    · have hneg : 0 ≤ -(u-v*t) := by grind
      have hn := Rat.mul_nonneg hneg hneg
      grind
  have hs0 : 0 ≤ s := by grind
  have h1 : 0 ≤ u*u*(v*v*(1-t*t)-(u-v*t)*(u-v*t)) := Rat.mul_nonneg (Rat.mul_nonneg hu hu) (by grind)
  have hwsub : 0 ≤ w*w-u*u := by
    have hh := Rat.mul_nonneg (show 0 ≤ w-u by grind) (show 0 ≤ w+u by grind)
    grind
  have h2 : 0 ≤ (w*w-u*u)*s := Rat.mul_nonneg hwsub hs0
  have heq : w*w*s - 2*(u*u-u*v*t)*(u*u-u*v*t) =
      u*u*(v*v*(1-t*t)-(u-v*t)*(u-v*t)) + (w*w-u*u)*s := by
    rw [hs]
    grind
  have hn : 0 ≤ w*w*s - 2*(u*u-u*v*t)*(u*u-u*v*t) := by
    rw [heq]
    grind
  grind

theorem kernel_numerator_bound (u v t : Rat) (hu : 1 ≤ u) (hv : 1 ≤ v)
    (ht : 0 ≤ t) (ht2 : t ≤ 1/2) :
    3/4 ≤ u*u*v*v*(1-t*t) := by
  have ht3 : 3/4 ≤ 1-t*t := by
    have hh := Rat.mul_nonneg (show 0 ≤ 1/2-t by grind) (show 0 ≤ 1/2+t by grind)
    grind
  have huu : 1 ≤ u*u := by
    have hh := Rat.mul_nonneg (show 0 ≤ u-1 by grind) (show 0 ≤ u+1 by grind)
    grind
  have hvv : 1 ≤ v*v := by
    have hh := Rat.mul_nonneg (show 0 ≤ v-1 by grind) (show 0 ≤ v+1 by grind)
    grind
  have huv : 1 ≤ u*u*v*v := by
    have hh := Rat.mul_nonneg (show 0 ≤ u*u-1 by grind) (show 0 ≤ v*v by grind)
    grind
  have hh : 0 ≤ (u*u*v*v-1)*(1-t*t) := Rat.mul_nonneg (by grind) (by grind)
  grind

theorem kernel_denominator_bound (w D : Rat) (_hw : 0 ≤ w) (hw2 : w ≤ 2)
    (hD : 0 ≤ D) (hD4 : D ≤ 4) : w*D*D*D ≤ 128 := by
  have h1 : D*D ≤ 16 := by
    have hh := Rat.mul_nonneg (show 0 ≤ 4-D by grind) (show 0 ≤ 4+D by grind)
    grind
  have h2 : D*D*D ≤ 64 := by
    have hh := Rat.mul_nonneg (show 0 ≤ 16-D*D by grind) hD
    grind
  have h3 := Rat.mul_nonneg (show 0 ≤ 2-w by grind) (Rat.mul_nonneg (Rat.mul_nonneg hD hD) hD)
  grind

theorem cleared_kernel_lower (num den : Rat) (hn : 3/4 ≤ num)
    (hd : den ≤ 128) : (3/512)*den ≤ num := by grind

theorem cleared_delta_lower (r w : Rat) (hr : 1 ≤ r) (_hr2 : r ≤ 2)
    (_hw : 0 ≤ w) (hw2 : w ≤ 2) :
    ((r-1)/2)*w*w ≤ r*r-1 := by
  have h : w*w ≤ 4 := by
    have hh := Rat.mul_nonneg (show 0 ≤ 2-w by grind) (show 0 ≤ 2+w by grind)
    grind
  have h1 : 0 ≤ (r-1)*(4-w*w) := Rat.mul_nonneg (by grind) (by grind)
  have h2 : 0 ≤ (r-1)*(r-1) := Rat.mul_nonneg (by grind) (by grind)
  grind

theorem clipped_delta_lower (r delta : Rat) (_hr : 1 ≤ r) (_hr2 : r ≤ 2)
    (hd : (r-1)/2 ≤ delta) : (r-1)/2 ≤ min delta (1/2) := by
  rw [Rat.min_def]
  split <;> grind

theorem constants (C k : Rat) :
    (3/512)*C*(k*(1/2))*(1/2) = 3*C*k/2048 := by grind

#print axioms pair_component_bound
#print axioms cleared_half_threshold
#print axioms kernel_numerator_bound
#print axioms kernel_denominator_bound
#print axioms cleared_kernel_lower
#print axioms cleared_delta_lower
#print axioms clipped_delta_lower
#print axioms constants
end SphereStability115
