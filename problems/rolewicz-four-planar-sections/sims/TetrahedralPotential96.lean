import Std

/-! Exact rational checks supporting the tetrahedral potential gluing theorem.
The real convex geometry and second-derivative argument remain analytic. -/
namespace TetrahedralPotential96

def b : Rat := 22/21
def r : Rat := 9389/10000
def R2 : Rat := 11301/10000
def k : Rat := 3124/10000

theorem inner_radius : r*r ≤ (4/(b*b)-1)/3 := by decide +kernel

theorem outer_radius : (4*b*b-1)/3 ≤ R2 := by decide +kernel

theorem contact_width : 3*(R2-1)/4 ≤ k*k := by decide +kernel

theorem range_threshold : 3*R2/4 ≤ r*r := by decide +kernel

theorem endpoint_bound : 4*(1/2+k)*(1/2+k)/3 ≤ r*r := by decide +kernel

theorem derivative_bounds :
    0 < r ∧ r < 1 ∧ 0 < k ∧ k < 1/2 ∧
    (7/20 : Rat)*(7/20) < R2-1 ∧ R2 < 1131/1000 ∧
    11/2 < 1/2+k/(1-r) ∧
    (7/8 : Rat)*(1131/1000) < 24*(7/20)*(7/20)*(7/20) := by decide +kernel

def Q (s d : Rat) : Rat := 4*(s*s+d*d-s*d)/3

-- The worst corner of the symmetric rectangle of deviations occurs with
-- both deviations positive, because each deviation is at most t/2.
theorem corner_flip_s (t u v : Rat) (_ht : 0 ≤ t) (hu : 0 ≤ u)
    (_hv : 0 ≤ v) (hvmax : 2*v ≤ t) :
    Q (t/2-u) (t/2+v) ≤ Q (t/2+u) (t/2+v) := by
  have h : 0 ≤ u*(t-2*v) := Rat.mul_nonneg hu (by grind)
  unfold Q
  grind

theorem corner_flip_d (t u v : Rat) (_ht : 0 ≤ t) (_hu : 0 ≤ u)
    (hv : 0 ≤ v) (humax : 2*u ≤ t) :
    Q (t/2+u) (t/2-v) ≤ Q (t/2+u) (t/2+v) := by
  have h : 0 ≤ v*(t-2*u) := Rat.mul_nonneg hv (by grind)
  unfold Q
  grind

theorem corner_flip_both (t u v : Rat) (ht : 0 ≤ t) (hu : 0 ≤ u)
    (hv : 0 ≤ v) :
    Q (t/2-u) (t/2-v) ≤ Q (t/2+u) (t/2+v) := by
  have h : 0 ≤ t*(u+v) := Rat.mul_nonneg ht (by grind)
  unfold Q
  grind

theorem midpoint_bound (h s : Rat) (hh : 0 ≤ h) (hs : 0 ≤ s) (hst : s ≤ 2*h) :
    Q s h ≤ 4*h*h := by
  have hprod : 0 ≤ (s+h)*(2*h-s) := Rat.mul_nonneg (by grind) (by grind)
  unfold Q
  grind

theorem square_corner_bound (a s d : Rat) (ha : 0 ≤ a) (hs : 0 ≤ s)
    (hd : 0 ≤ d) (hsa : s ≤ a) (hda : d ≤ a) : Q s d ≤ 4*a*a/3 := by
  by_cases h : s ≤ d
  · have h1 : 0 ≤ s*(d-s) := Rat.mul_nonneg hs (by grind)
    have h2 : 0 ≤ (a-d)*(a+d) := Rat.mul_nonneg (by grind) (by grind)
    unfold Q
    grind
  · have h1 : 0 ≤ d*(s-d) := Rat.mul_nonneg hd (by grind)
    have h2 : 0 ≤ (a-s)*(a+s) := Rat.mul_nonneg (by grind) (by grind)
    unfold Q
    grind

-- This is the scalar bound used for the positive second derivative.
theorem convexity_margin (sp dp spp s d : Rat)
    (hsp : sp ≤ 0) (hdp : 11/2 ≤ dp)
    (hspp : -24 ≤ spp) (hspp0 : spp ≤ 0)
    (hs : s ≤ 1) (hd : 0 ≤ d) :
    0 < 2*(sp*sp+dp*dp-sp*dp)+(2*s-d)*spp := by
  have h1a : 0 ≤ -sp := by grind
  have h1b : 0 ≤ (-sp)*(-sp) := Rat.mul_nonneg h1a h1a
  have h1 : 0 ≤ sp*sp := by grind
  have h2 : 0 ≤ (dp-11/2)*(dp+11/2) := Rat.mul_nonneg (by grind) (by grind)
  have h3 : 0 ≤ (-sp)*dp := Rat.mul_nonneg (by grind) (by grind)
  have h4 : 0 ≤ (2-2*s+d)*(-spp) := Rat.mul_nonneg (by grind) (by grind)
  grind

#print axioms inner_radius
#print axioms outer_radius
#print axioms contact_width
#print axioms range_threshold
#print axioms endpoint_bound
#print axioms derivative_bounds
#print axioms corner_flip_s
#print axioms corner_flip_d
#print axioms corner_flip_both
#print axioms midpoint_bound
#print axioms square_corner_bound
#print axioms convexity_margin
end TetrahedralPotential96
