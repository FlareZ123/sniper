import Std

/-!
Scalar algebra for the spectral-overlap theorem, over an arbitrary linearly
ordered commutative ring.  The geometric height-contact/no-gap theorem is
analytic and is not assumed to be formalized by these declarations.
-/

namespace SpectralOverlap5

open Std Lean.Grind

variable {R : Type u} [CommRing R] [LE R] [LT R]
  [IsLinearOrder R] [LawfulOrderLT R] [OrderedRing R]

theorem small_upper_eigenvalue_bound
    (x y z p r : R)
    (hxr : -r ≤ x) (hxy : x ≤ y) (hyz : y ≤ z)
    (hz : 0 ≤ z) (hzp : z ≤ p) (hpr : p ≤ r) :
    -(x*y + x*z + y*z) ≤ 2*r*p - p^2 := by
  by_cases h : 0 ≤ y + z
  · have h1 := OrderedRing.mul_nonneg (a := r+x) (b := y+z) (by grind) h
    have h2 := OrderedRing.mul_nonneg (a := r-z) (b := z-y) (by grind) (by grind)
    have h3 := OrderedRing.mul_nonneg (a := p-z) (b := 2*r-p-z) (by grind) (by grind)
    grind
  · have h1 := OrderedRing.mul_nonneg_of_nonpos_of_nonpos
      (a := x-y) (b := y+z) (by grind) (by grind)
    have h2 := OrderedRing.sq_nonneg (a := y+z)
    have h3 := OrderedRing.mul_nonneg (a := p-z) (b := p+z) (by grind) (by grind)
    have h4 := OrderedRing.mul_nonneg (a := p) (b := r-p) (by grind) (by grind)
    grind

theorem deficit_bound
    (x y z p r d : R)
    (hxr : -r ≤ x) (hxy : x ≤ y) (hyz : y ≤ z)
    (hz : 0 ≤ z) (hzp : z ≤ p) (hpr : p ≤ r)
    (hd : d ≤ -(x*y + x*z + y*z)) :
    d ≤ 2*r*p - p^2 := by
  have := small_upper_eigenvalue_bound x y z p r hxr hxy hyz hz hzp hpr
  grind

theorem square_completion (p r d : R)
    (hd : d ≤ 2*r*p-p^2) :
    (r-p)^2 ≤ r^2-d := by
  grind

theorem determinant_comparison (p z d : R)
    (hp : 0 ≤ p) (hz : p ≤ z) (hd : 0 ≤ d) :
    p*(d+p^2)*(p+z) ≤ 2*p*z*(d+p*z) := by
  have h1 : 0 ≤ z-p := by grind
  have h2 : 0 ≤ 2*z+p := by grind
  have h3 := OrderedRing.mul_nonneg hp h2
  have h4 : 0 ≤ d+p*(2*z+p) := by grind
  have h5 := OrderedRing.mul_nonneg hp h1
  have h6 := OrderedRing.mul_nonneg h5 h4
  grind

theorem cubic_margin_monotone (p t d : R)
    (ht : 0 ≤ t) (htp : t ≤ p) (hd : 0 ≤ d) :
    t*(d+t^2) ≤ p*(d+p^2) := by
  have hp : 0 ≤ p := by grind
  have h1 := OrderedRing.sq_nonneg (a := p)
  have h2 := OrderedRing.sq_nonneg (a := t)
  have h3 := OrderedRing.mul_nonneg hp ht
  have h4 : 0 ≤ d+p^2+p*t+t^2 := by grind
  have h5 : 0 ≤ p-t := by grind
  have h6 := OrderedRing.mul_nonneg h5 h4
  grind

theorem literal_determinant_bound (x p z d : R)
    (hp : 0 ≤ p) (hxp : x ≤ p) (hpz : p ≤ z)
    (hd : d ≤ -(x*p+x*z+p*z)) :
    p*(d+p^2) ≤ -(2*x*p*z) := by
  have h1 : 0 ≤ -(x*p+x*z+p*z)-d := by grind
  have h2 := OrderedRing.mul_nonneg hp h1
  have h3 : 0 ≤ z-p := by grind
  have h4 : 0 ≤ p-x := by grind
  have h5 := OrderedRing.mul_nonneg h3 h4
  have h6 := OrderedRing.mul_nonneg hp h5
  grind

omit [LE R] [LT R] [IsLinearOrder R] [LawfulOrderLT R] [OrderedRing R] in
theorem determinant_threshold_identity (r t d : R)
    (hd : d = 2*r*t-t^2) :
    t*(d+t^2) = 2*r*t^2 := by
  grind

end SpectralOverlap5

#print axioms SpectralOverlap5.small_upper_eigenvalue_bound
#print axioms SpectralOverlap5.deficit_bound
#print axioms SpectralOverlap5.square_completion
#print axioms SpectralOverlap5.determinant_comparison
#print axioms SpectralOverlap5.cubic_margin_monotone
#print axioms SpectralOverlap5.literal_determinant_bound
#print axioms SpectralOverlap5.determinant_threshold_identity
