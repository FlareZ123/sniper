import Std
open Lean

/-! Exact scalar implications used in the exposed-face and strict-margin
    capacity theorems. Analytic disintegration, geometry, and MOT are separate. -/
namespace ExposedFaceCapacityAgent18

-- If two boundary-contact planes have equal tangential gradient, a strictly
-- positive normal-slope difference orders them strictly at every interior point.
theorem normal_plane_order (b s t : Rat) (hs : 0 < s) (ht : t < 0) :
    b + s*t < b := by
  have h := Rat.mul_lt_mul_of_pos_left ht hs
  grind

-- A conditional cap is at least the affine moment ratio. The cross-multiplied
-- statement does not require division or a choice of normalization.
theorem conditional_cap_certificate (m v l lstar : Rat) (hv : 0 < v)
    (hatt : m = lstar*v) (hbound : m ≤ l*v) : lstar ≤ l := by
  by_cases hn : lstar ≤ l
  · exact hn
  · have hlt : l < lstar := by grind
    have h := Rat.mul_lt_mul_of_pos_right hlt hv
    grind

-- Removing a small positive share of a reference martingale preserves
-- the convex-order inequality for all normalized nonnegative tests.
theorem residual_order (u v w eta theta H : Rat)
    (hu : 0 ≤ u) (hv : 0 ≤ v) (ht : 0 ≤ theta)
    (hm : u ≤ (1-eta)*v) (hw : w ≤ H*v) (hth : theta*H ≤ eta) :
    (1-theta)*u ≤ v-theta*w := by
  have h1 := Rat.mul_le_mul_of_nonneg_left hw ht
  have h2 := Rat.mul_le_mul_of_nonneg_right hth hv
  have h3 := Rat.mul_nonneg ht hu
  grind

-- A strict margin also allows perturbing the terminal law toward any
-- nonnegative law of matching mass/barycenter with a smaller density cap.
theorem convex_order_perturbation (u v w eta t : Rat)
    (hv : 0 ≤ v) (hw : 0 ≤ w) (ht : 0 ≤ t) (hte : t ≤ eta)
    (hm : u ≤ (1-eta)*v) : u ≤ (1-t)*v+t*w := by
  have h1 := Rat.mul_le_mul_of_nonneg_right hte hv
  have h2 := Rat.mul_nonneg ht hw
  grind

theorem cap_perturbation_strict (L l t : Rat)
    (hl : l < L) (ht : 0 < t) : (1-t)*L+t*l < L := by
  have h := Rat.mul_lt_mul_of_pos_left hl ht
  grind

-- If the source and boundary barycenters match, the radial height bound
-- supplies an explicit convex-order margin for the uniform terminal law.
theorem radial_height_margin (n R V P u v : Rat)
    (hn : 0 < n+1) (hV : 0 < V) (_hP : 0 < P)
    (_hv : 0 ≤ v) (hgeom : R*P < (n+1)*V)
    (hr : u ≤ (R*P/((n+1)*V))*v) :
    0 < 1-R*P/((n+1)*V) ∧
      u ≤ (1-(1-R*P/((n+1)*V)))*v := by
  have hpos := Rat.mul_pos hn hV
  constructor
  · have hlt : R*P/((n+1)*V) < 1 := by
      apply (Rat.div_lt_iff hpos).2
      grind
    grind
  · grind

-- Unit-ball counterexample: w(t)=(1-t)^2/4, while the section-area
-- denominator is 1-t^2. The ratio vanishes linearly at the north pole.
theorem pole_weight_bound (t delta : Rat)
    (hd : 0 < delta) (hd1 : delta < 1)
    (ht : 1-delta ≤ t) (ht1 : t < 1) :
    (1-t)^2/(1-t^2) ≤ delta/(2-delta) := by
  have hpos : 0 < 1-t := by grind
  have hpos2 : 0 < 1+t := by grind
  have hpos3 : 0 < 2-delta := by grind
  have heq : (1-t)^2/(1-t^2) = (1-t)/(1+t) := by grind
  rw [heq]
  have hmul : (1-t)*(2-delta) ≤ delta*(1+t) := by grind
  by_cases hle : (1-t)/(1+t) ≤ delta/(2-delta)
  · exact hle
  · have hlt : delta/(2-delta) < (1-t)/(1+t) := by grind
    have h := (Rat.lt_div_iff hpos2).mp hlt
    have h2 := Rat.mul_lt_mul_of_pos_right h hpos3
    have heq2 : delta/(2-delta)*(1+t)*(2-delta) = delta*(1+t) := by grind
    rw [heq2] at h2
    grind

end ExposedFaceCapacityAgent18

#print axioms ExposedFaceCapacityAgent18.normal_plane_order
#print axioms ExposedFaceCapacityAgent18.conditional_cap_certificate
#print axioms ExposedFaceCapacityAgent18.residual_order
#print axioms ExposedFaceCapacityAgent18.convex_order_perturbation
#print axioms ExposedFaceCapacityAgent18.cap_perturbation_strict
#print axioms ExposedFaceCapacityAgent18.radial_height_margin
#print axioms ExposedFaceCapacityAgent18.pole_weight_bound
