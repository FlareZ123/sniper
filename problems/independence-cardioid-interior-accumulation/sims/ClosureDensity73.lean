import Std
set_option warningAsError true

namespace ClosureDensity73
open Lean.Grind
variable {F : Type} [Field F]

/-- Coefficient A/(1+c) composed with coefficient A is the
    denominator-cleared affine-limit identity. -/
theorem affine_limit_identity (A b x : F) (hA : A ≠ 0) (hb : b ≠ 0)
    (hx : x+1 ≠ 0) (hden : A+x+1 ≠ 0) :
    (A/b)/(1+A/(1+x)) = (1+x)/(b*(1+(1+x)/A)) := by
  grind

theorem reverse_affine_limit (A b x : F) (hA : A ≠ 0) (hb : b ≠ 0)
    (hx : x+1 ≠ 0) (hden : A+b*(1+x) ≠ 0) :
    A/(1+(A/b)/(1+x)) = b*(1+x)/(1+b*(1+x)/A) := by
  grind

/-- General comparable-pole coefficients (binary degree). -/
theorem comparable_pole_identity (A B x : F) (hB : B ≠ 0)
    (hx : x+1 ≠ 0) (hden : B+x+1 ≠ 0) :
    A/(1+B/(1+x)) = (A/B)*(1+x)/(1+(1+x)/B) := by
  grind

/-- Affine maps L_a(z)=a(1+z) and L_(1/a) compose to a
    translation. Inserting a translation gives a rotated one. -/
def L (a z : F) : F := a*(1+z)

def Trans (t z : F) : F := z+t

theorem L_pair (a z : F) (ha : a ≠ 0) :
    L a (L (1/a) z) = Trans (1+a) z := by
  simp [L, Trans]
  grind

theorem L_translation (a t z : F) (ha : a ≠ 0) :
    L a (Trans t (L (1/a) z)) = Trans (1+a+a*t) z := by
  simp [L, Trans]
  grind

/-- If two affine maps have reciprocal slopes, the translation
    between them has slope one, with rotated translation vector. -/
theorem affine_sandwich (a b c t z : F) (ha : a ≠ 0) :
    a*((1/a)*z+c+t)+b = z+(a*c+b)+a*t := by grind

/-- Exact algebra behind the translation group argument: once
    translation inverses are available, affine sandwiches imply
    invariance of all translation vectors under the slope. -/
theorem translation_slope (P : F → Prop) (a : F) (ha : a ≠ 0)
    (hL : ∀ z, P z → P (L a z))
    (hR : ∀ z, P z → P (L (1/a) z))
    (hT : ∀ z, P z → P (Trans (-(1+a)) z))
    (t : F) (ht : ∀ z, P z → P (Trans t z)) :
    ∀ z, P z → P (Trans (a*t) z) := by
  intro z hz
  have h := hL _ (ht _ (hR _ hz))
  rw [L_translation a t z ha] at h
  have h' := hT _ h
  simpa only [Trans, show ∀ x : F, x+(1+a+a*t)+ -(1+a) = x+a*t by intro x; grind] using h'

/-- Negative-real ray argument uses the two-child operation:
    lambda/w = r+s*lambda, r!=0. Then factors r,1+(s/r)lambda
    realize w. This denominator-cleared identity is over any field. -/
theorem real_line_factor (r s lam : F) (hr : r ≠ 0) :
    r*(1+(s/r)*lam) = r+s*lam := by grind

#print axioms affine_limit_identity
#print axioms reverse_affine_limit
#print axioms comparable_pole_identity
#print axioms L_pair
#print axioms L_translation
#print axioms affine_sandwich
#print axioms translation_slope
#print axioms real_line_factor

end ClosureDensity73
