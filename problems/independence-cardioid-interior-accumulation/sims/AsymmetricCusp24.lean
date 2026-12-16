import Std
set_option warningAsError true
open Lean.Grind
namespace AsymmetricCusp24
variable {F : Type} [Field F] [LE F] [LT F] [Std.IsLinearOrder F]
    [Std.LawfulOrderLT F] [OrderedRing F]

-- Ordered-field core of the uniform root modulus bound.
theorem root_modulus_cap (r h k : F) (_hr : 0 ≤ r) (hh : 0 ≤ h)
    (hk : 0 < k) (h2 : h ≤ 2*k) (hb : r*k*k ≤ h*h) : r ≤ 4 := by
  have hk2 : 0 < k*k := OrderedRing.mul_pos hk hk
  have hp : 0 ≤ (2*k-h)*(2*k+h) := OrderedRing.mul_nonneg (by grind) (by grind)
  have he : (2*k-h)*(2*k+h) = 4*k*k-h*h := by grind
  rw [he] at hp
  by_cases hn : r ≤ 4
  · exact hn
  · have hz : 0 < (r-4)*(k*k) := OrderedRing.mul_pos (by grind) hk2
    grind

-- The elementary disk |z|≤1/3 is invariant when |lambda|≤4/27.
theorem disk_trap_scalar (l m n : F) (hl : l ≤ 4/27)
    (hm : 2/3 ≤ m) (hn : 2/3 ≤ n) : l ≤ m*n/3 := by
  have h1 : (2/3:F)*n ≤ m*n := OrderedRing.mul_le_mul_of_nonneg_right hm (by grind)
  have h2 : (2/3:F)*(2/3) ≤ (2/3)*n := OrderedRing.mul_le_mul_of_nonneg_left hn (by grind)
  grind

-- A limiting positive-real factor is strictly beyond the elliptic threshold 1/4.
theorem positive_root_factor (a b : F) (_ha : 0 ≤ a) (hb : 0 ≤ b)
    (hp : 4/27 ≤ a*b) : 1/4 < a ∨ 1/4 < b := by
  by_cases h : 1/4 < a
  · exact Or.inl h
  · by_cases h' : 1/4 < b
    · exact Or.inr h'
    · have ha' : a ≤ 1/4 := by grind
      have hb' : b ≤ 1/4 := by grind
      have h1 : a*b ≤ (1/4:F)*b := OrderedRing.mul_le_mul_of_nonneg_right ha' hb
      have h2 : (1/4:F)*b ≤ (1/4)*(1/4) := OrderedRing.mul_le_mul_of_nonneg_left hb' (by grind)
      grind

-- Real half-plane projection in the limiting no-wrap argument.
theorem halfplane_low_angle (x y : F) (hx : 0 ≤ x) (hx' : x ≤ 1/2)
    (hy : 0 ≤ y) (hy' : y < 1-x) : x*x+y*y < 1 := by
  have h1 : 0 < (1-x-y)*(1-x+y) := OrderedRing.mul_pos (by grind) (by grind)
  have h2 : 0 ≤ x*(1-x) := OrderedRing.mul_nonneg hx (by grind)
  grind

theorem halfplane_high_angle (x y : F) (hx : 0 ≤ x) (hx' : x ≤ 1/2)
    (hy : y*y < 1/8) : x*x+y*y < 3/8 := by
  have h1 : 0 ≤ (1/2-x)*(1/2+x) := OrderedRing.mul_nonneg (by grind) (by grind)
  grind

theorem wrap_tangent_bound (x y r : F) (hx : x ≤ 1/2) (hr : 0 ≤ r)
    (_hs : 0 ≤ x) (hb : r+x ≤ 2) (he : r*r = x*x+y*y) : y*y ≤ 8*(1-x)*(1-x) := by
  have h1 : 0 ≤ (2-x-r)*(2-x+r) := OrderedRing.mul_nonneg (by grind) (by grind)
  have h2 : 0 ≤ (1-x)*(4-8*x) := OrderedRing.mul_nonneg (by grind) (by grind)
  grind

-- Disk centers and radii of the exact largest reciprocal lens.
theorem lens_radius_differences (p q : F) (hp : 0 < p) (hq : 0 < q)
    (_hpq : p*q ≤ 1) :
    4*p*((1+p*p)/(4*p)-(p+q)/4) = 1-p*q ∧
    4*q*((1+q*q)/(4*q)-(p+q)/4) = 1-p*q := by
  have hp' : p ≠ 0 := by grind
  have hq' : q ≠ 0 := by grind
  constructor <;> grind

theorem lens_improves (r R d D L : F) (hr : 0 ≤ r) (hR : r ≤ R)
    (hd : r*L ≤ d) (hD : D ≤ d+(R-r)*L) : r*D ≤ R*d := by
  have h1 : r*D ≤ r*(d+(R-r)*L) := OrderedRing.mul_le_mul_of_nonneg_left hD hr
  have h2 : 0 ≤ (R-r)*(d-r*L) := OrderedRing.mul_nonneg (by grind) (by grind)
  grind

-- Transversality of the normalized trace for the inverse-word limit.
-- x=sqrt(q/|t|), so multiplying the imaginary trace by x gives (1-x²)s.
theorem trace_margin (c s : F) (h : c*c+s*s=1) (hs : s ≠ 0) : (2*c)*(2*c) < 4 := by
  have hp : 0 < s*s := by
    rcases (show s < 0 ∨ 0 < s by grind) with hneg|hpos
    · have h1 := OrderedRing.mul_pos (show 0 < -s by grind) (show 0 < -s by grind)
      grind
    · exact OrderedRing.mul_pos hpos hpos
  grind

theorem trace_signs (x y s : F) (hx : 0 < x) (hx' : x < 1)
    (hy : 1 < y) (hs : 0 < s) : 0 < (1-x*x)*s ∧ (1-y*y)*s < 0 := by
  have h1 : 0 < (1-x)*(1+x) := OrderedRing.mul_pos (by grind) (by grind)
  have h2 : 0 < (y-1)*(y+1) := OrderedRing.mul_pos (by grind) (by grind)
  have h3 : 0 < (1-x*x)*s := OrderedRing.mul_pos (by grind) hs
  have h4 : 0 < (y*y-1)*s := OrderedRing.mul_pos (by grind) hs
  grind

#print axioms root_modulus_cap
#print axioms disk_trap_scalar
#print axioms positive_root_factor
#print axioms halfplane_low_angle
#print axioms halfplane_high_angle
#print axioms wrap_tangent_bound
#print axioms lens_radius_differences
#print axioms lens_improves
#print axioms trace_margin
#print axioms trace_signs
end AsymmetricCusp24
