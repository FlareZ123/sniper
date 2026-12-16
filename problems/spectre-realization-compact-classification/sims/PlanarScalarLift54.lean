import Std

/-! Rational checks for simultaneous scalar thickening and planar exposed-face lifting.
The real parameter-space compactness and geodesic argument are proved in prose. -/
namespace PlanarScalarLift54

def Central (K : Rat → Prop) (s : Rat) : Prop :=
  ∀ x, K x → K (x-s) ∨ K (x+s)

def Thick (K : Rat → Prop) (R rho x : Rat) : Prop :=
  -R <= x ∧ x <= R ∧ ∃ z, K z ∧ z-rho <= x ∧ x <= z+rho

/-- Thickening preserves centrality, even after clipping, because each
outer flank has length at least twice the maximal allowed step. -/
theorem thick_central (K : Rat → Prop) (R rho s : Rat)
    (hR : 1 <= R) (hrho : 0 <= rho) (hs : 0 <= s) (hs1 : s <= 1)
    (hL : ∀ x, -R <= x → x <= -R+2 → K x)
    (hU : ∀ x, R-2 <= x → x <= R → K x)
    (hc : Central K s) : Central (Thick K R rho) s := by
  intro x hx
  rcases hx with ⟨hl,hu,z,hz,hzl,hzu⟩
  rcases hc z hz with hm | hp
  · by_cases h : -R <= x-s
    · left; exact ⟨h,by grind,z-s,hm,by grind,by grind⟩
    · right
      have hxL : -R <= x+s := by grind
      have hxU : x+s <= -R+2 := by grind
      exact ⟨hxL,by grind,x+s,hL (x+s) hxL hxU,by grind,by grind⟩
  · by_cases h : x+s <= R
    · right; exact ⟨by grind,h,z+s,hp,by grind,by grind⟩
    · left
      have hxL : R-2 <= x-s := by grind
      have hxU : x-s <= R := by grind
      exact ⟨by grind,hxU,x-s,hU (x-s) hxL hxU,by grind,by grind⟩

/-- Once thickness reaches the half-width, the two fixed extreme
coefficients fill the entire clipped interval. -/
theorem full_if_thick (K : Rat → Prop) (R rho x : Rat)
    (hR : 0 <= R) (hrho : R <= rho) (hl : -R <= x) (hu : x <= R)
    (h1 : K (-R)) (h2 : K R) : Thick K R rho x := by
  by_cases hx : x <= 0
  · exact ⟨hl,hu,-R,h1,by grind,by grind⟩
  · exact ⟨hl,hu,R,h2,by grind,by grind⟩

/-- A contraction of x toward zero costs no more than the convex
combination of its original thickness and the extreme half-width. -/
theorem radial_budget (R rho rho' lam d x : Rat)
    (h0 : 0 <= lam) (h1 : lam <= 1)
    (hdl : -R <= d) (hdu : d <= R)
    (hxl : d-rho <= x) (hxu : x <= d+rho)
    (hbudget : lam*rho+(1-lam)*R <= rho') :
    d-rho' <= lam*x ∧ lam*x <= d+rho' := by
  have p1 := Rat.mul_le_mul_of_nonneg_left hxl h0
  have p2 := Rat.mul_le_mul_of_nonneg_left hxu h0
  have p3 := Rat.mul_le_mul_of_nonneg_left hdl (show 0 <= 1-lam by grind)
  have p4 := Rat.mul_le_mul_of_nonneg_left hdu (show 0 <= 1-lam by grind)
  grind

/-- The selected thickness grows at least as fast as the contraction
budget, including the boundary height u=1. -/
theorem thickness_scaling (R u lam : Rat)
    (hR : 0 <= R) (h0 : 0 <= lam) (h1 : lam <= 1) :
    lam*(2*R*(1-u))+(1-lam)*R <= 2*R*(1-lam*u) := by
  have h := Rat.mul_nonneg (show 0 <= 1-lam by grind) hR
  grind

/-- Distances between the middle scalar source in [-D,D] and the two
length-two marker blocks occupy three disjoint bands. No short allowed
step can cross blocks; no overlong step can reach all three blocks. -/
theorem marker_bands (D a b : Rat) (hD : 0 <= D)
    (ha : a=D+4) (hb : b=3*D+7) :
    1 < a-D-1 ∧ a+D+1 < b-D-1 ∧ b+D+1 < a+b-2 := by grind

/-- On inward radial movement by tau, a perturbation of at most tau/4
cannot tighten any restriction whose original normalized height is at
least 1/2. -/
theorem inward_slack (u v tau : Rat)
    (h0 : 0 <= tau) (h1 : tau <= 1) (hu : 1/2 <= u)
    (hv : v <= (1-tau)*u+tau/4) : v <= u-tau/4 := by
  have hm := Rat.mul_le_mul_of_nonneg_left hu h0
  grind

/-- At small original height the perturbed normalized height remains
below 1/2, in the full-box regime. -/
theorem inward_full (u v tau : Rat)
    (h0 : 0 <= tau) (h1 : tau <= 1) (hu : u <= 1/2)
    (hv : v <= (1-tau)*u+tau/4) : v <= 1/2 := by
  have hm := Rat.mul_le_mul_of_nonneg_left hu (show 0 <= 1-tau by grind)
  grind

#print axioms thick_central
#print axioms full_if_thick
#print axioms radial_budget
#print axioms thickness_scaling
#print axioms marker_bands
#print axioms inward_slack
#print axioms inward_full
end PlanarScalarLift54
