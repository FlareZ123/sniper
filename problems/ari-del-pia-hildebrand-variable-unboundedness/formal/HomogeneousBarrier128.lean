import Lean

/-! Rational finite algebra supporting the exact homogeneous reduction.
The manuscript supplies the complex field embedding, root approximation,
finite DAG construction, and rational-density arguments. -/
namespace HomogeneousBarrier128
abbrev R := Rat

-- A dual Vandermonde row: the omitted roots are b and c.
theorem dual_eval (b c t : R) :
    t*t-(b+c)*t+b*c = (t-b)*(t-c) := by grind

theorem dual_kills (b c : R) :
    b*b-(b+c)*b+b*c = 0 ∧ c*c-(b+c)*c+b*c = 0 := by grind

-- Pure cubic norm-block identity (A115/A130 antecedent).
theorem amgm_identity (u v w : R) :
    2*(u*u*u+v*v*v+w*w*w-3*u*v*w) =
      (u+v+w)*((u-v)*(u-v)+(v-w)*(v-w)+(w-u)*(w-u)) := by grind

-- The residual cube bound requires only a lower bound on the positive
-- real embedding, a bound on the two complex contributions, and a bound
-- on the residual relative to the original orthant coordinates.
theorem scaled_residual_cube (r s z f a b c : R)
    (hr : 0 ≤ r) (hs : 0 ≤ s) (_hz : 0 ≤ z)
    (ha : 0 ≤ a) (hb : 0 ≤ b) (_hc : 0 ≤ c)
    (h1 : r ≤ a*s) (h2 : r*r ≤ b*z) (h3 : s*z ≤ c*f) :
    r*r*r ≤ a*b*c*f := by
  have hr2 := Rat.mul_nonneg hr hr
  have h4 := Rat.mul_le_mul_of_nonneg_right h1 hr2
  have h5 := Rat.mul_le_mul_of_nonneg_left h2 (Rat.mul_nonneg ha hs)
  have h6 := Rat.mul_le_mul_of_nonneg_left h3 (Rat.mul_nonneg ha hb)
  grind

-- A bounded linear gate residual satisfies the same cubic estimate.
theorem gate_penalty (r s h : R) (hr : 0 ≤ r) (hb : r ≤ h*s) :
    r*r*r ≤ h*(s*r*r) := by
  have hh := Rat.mul_le_mul_of_nonneg_right hb (Rat.mul_nonneg hr hr)
  grind

-- Signed channels: positive and negative contributions can be routed
-- independently without subtracting any gate's nonnegative coordinates.
theorem signed_channels (q p n base pp nn : R)
    (h : pp-nn = q*(p-n)) :
    (base+pp)-(base+nn)=q*(p-n) := by grind

theorem positive_routing (q p n : R) : q*p-q*n=q*(p-n) := by grind

theorem negative_routing (q p n : R) : (-q)*n-(-q)*p=q*(p-n) := by grind

-- Uniform correction lemma: no lower bound on the positive or negative
-- value of the algebraic drift is assumed.
theorem homogeneous_correction (r u F ell C L k M : R)
    (hr : 0 ≤ r) (hu : 0 ≤ u) (hC : 0 < C) (hL : 0 ≤ L)
    (hk : 0 ≤ k) (hM : M = L*k)
    (hdom : C*L ≤ k*k) (hF : r*r*r ≤ C*F)
    (hell : -L*r ≤ ell) (hFn : 0 ≤ F) :
    0 ≤ C*(F+u*u*ell+M*u*u*u) := by
  have hu2 := Rat.mul_nonneg hu hu
  have hcu2 := Rat.mul_nonneg (Rat.le_of_lt hC) hu2
  have hlow := Rat.mul_le_mul_of_nonneg_left hell hcu2
  have hm0 : 0 ≤ M := by rw [hM]; exact Rat.mul_nonneg hL hk
  have hM3 := Rat.mul_nonneg hm0 (Rat.mul_nonneg hu2 hu)
  have hCM3 := Rat.mul_nonneg (Rat.le_of_lt hC) hM3
  by_cases hh : k*u ≤ r
  · have hku := Rat.mul_nonneg hk hu
    have hsq1 := Rat.mul_le_mul_of_nonneg_left hh hku
    have hsq2 := Rat.mul_le_mul_of_nonneg_right hh hr
    have hsq : k*k*(u*u) ≤ r*r := by grind
    have hd := Rat.mul_le_mul_of_nonneg_right hdom hu2
    have he : C*L*(u*u) ≤ r*r := Rat.le_trans hd hsq
    have he' := Rat.mul_le_mul_of_nonneg_right he hr
    grind
  · have hsmall : r ≤ k*u := by grind
    have he := Rat.mul_le_mul_of_nonneg_left hsmall (Rat.mul_nonneg (Rat.le_of_lt hC) (Rat.mul_nonneg hL hu2))
    have hCF := Rat.mul_nonneg (Rat.le_of_lt hC) hFn
    subst M
    grind

theorem explicit_kappa (C L : R) (hC : 0 ≤ C) (hL : 0 ≤ L) :
    0 ≤ 1+C*L ∧ C*L ≤ (1+C*L)*(1+C*L) := by
  have ht := Rat.mul_nonneg hC hL
  have ht2 := Rat.mul_nonneg ht ht
  grind

-- Witness on the exact zero ray, using u>0 with M*u< -ell.
theorem negative_on_ray (u ell M : R) (hu : 0 < u) (h : M*u < -ell) :
    u*u*ell+M*u*u*u < 0 := by
  have hu2 := Rat.mul_pos hu hu
  have h' := Rat.mul_lt_mul_of_pos_left h hu2
  grind

#print axioms dual_eval
#print axioms dual_kills
#print axioms amgm_identity
#print axioms scaled_residual_cube
#print axioms gate_penalty
#print axioms signed_channels
#print axioms positive_routing
#print axioms negative_routing
#print axioms homogeneous_correction
#print axioms explicit_kappa
#print axioms negative_on_ray
end HomogeneousBarrier128
