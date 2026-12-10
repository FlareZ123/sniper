import Std
open Lean.Grind
namespace Bound46Core105
set_option linter.unusedSectionVars false

section Algebra
variable {R : Type} [CommRing R]

-- Star reduction: multiply the difference of the radicands by a+b.
theorem star_identity (a b : R) :
    (a+b)*(2*(a^2+b^2)+4-(a+b-2)^2)-16*a*b =
      (a-b)^2*(a+b+4) := by grind

-- H = 2(a^2+b^2)-l^2+4l; u=l-a.
theorem H_identity (a b l : R) :
    2*(a^2+b^2)-l^2+4*l = (a+b-l)*(a+b+l)+(a-b)^2+4*l := by grind

theorem truncated_diff (a b u : R) :
    u*(a+u)*(2*(a^2+b^2)-(a+u)^2+4*(a+u))-16*a*b^2 =
      (2*u*(a+u)-16*a)*(b^2-u^2)+u*(a+u+4)*(a-u)^2 := by grind

-- Choosing a minimum-degree neighbor of a maximum-degree vertex.
theorem maximum_degree_identity (a b : R) :
    (2*b^2+7*a)*(b^2+a)-16*a*b^2 = 2*b^4-7*a*b^2+7*a^2 := by grind

theorem complete_square (a b : R) :
    8*(2*b^4-7*a*b^2+7*a^2) = (4*b^2-7*a)^2+7*a^2 := by grind

-- If a >= l^2/(l+8), the degree lower bound contradicts l>=22.
theorem cutoff_identity (l : R) :
    2*l^4-7*l^2*(l+8)-(l^2-4*l)*(l+8)^2 =
      l*(l^3-19*l^2-56*l+256) := by grind

theorem cutoff_shift (h : R) :
    (22+h)^3-19*(22+h)^2-56*(22+h)+256 =
      h^3+47*h^2+560*h+476 := by grind

theorem cutoff_compare (a l : R) :
    (2*a^2-7*a-(l^2-4*l))*(l+8)^2 =
      l*(l^3-19*l^2-56*l+256)+
      (a*(l+8)-l^2)*(2*a*(l+8)+2*l^2-7*(l+8)) := by grind

theorem cutoff_factor_shift (h : R) :
    4*(22+h)^2-7*(22+h)-56 = 4*h^2+169*h+1726 := by grind

theorem cutoff_small_degree (a : R) :
    2*a^2-7*a-400 = (a-16)*(2*a+25) := by grind

theorem cutoff_small_lambda (l : R) :
    396-(l^2-4*l) = (22-l)*(l+18) := by grind

-- Exact polynomial sign at z = sqrt(P/Q), after clearing denominators.
theorem radical_reduction (c0 c1 c2 c3 P Q z : R) (h : Q*z^2=P) :
    Q*(c0+c1*z+c2*z^2+c3*z^3) = (c0*Q+c2*P)+(c1*Q+c3*P)*z := by grind

-- Exact two-point mean interpolation, without division.
theorem pair_interpolation (a b e s p q : R)
    (h1 : p+q=a) (h2 : b*p+e*q=s) :
    (e-b)*p=a*e-s ∧ (e-b)*q=s-a*b := by grind

end Algebra
section Order
open Std
variable {R : Type} [CommRing R] [LE R] [LT R] [LawfulOrderLT R]
  [IsLinearOrder R] [OrderedRing R]

private theorem sq_nonneg (x : R) : 0 ≤ x^2 := by
  by_cases h : 0 ≤ x
  · have hh := OrderedRing.mul_nonneg h h
    grind
  · have h' : 0 ≤ -x := by grind
    have hh := OrderedRing.mul_nonneg h' h'
    grind

private theorem pos_product (x y : R) (hx : 0<x) (hy : 0<y) : 0<x*y :=
  OrderedRing.mul_pos hx hy

private theorem square_mono (x y : R) (hx : 0≤x) (hxy : x≤y) : x^2≤y^2 := by
  have h1 : 0≤y-x := by grind
  have h2 : 0≤y+x := by grind
  have hm := OrderedRing.mul_nonneg h1 h2
  grind

private theorem square_strict (x y : R) (hx : 0≤x) (hxy : x<y) : x^2<y^2 := by
  have h1 : 0<y-x := by grind
  have h2 : 0<y+x := by grind
  have hm := OrderedRing.mul_pos h1 h2
  grind

theorem H_positive (a b l : R) (hl : 0<l) (hab : l<a+b) :
    0<2*(a^2+b^2)-l^2+4*l := by
  have hs := OrderedRing.mul_pos (show 0<a+b-l by grind) (show 0<a+b+l by grind)
  have hq := sq_nonneg (a-b)
  have hi := H_identity a b l
  grind

theorem truncated_nonneg (a b u : R) (hu : 0≤u) (ha : 0≤a) (hb : u≤b)
    (hc : 8*a≤u*(a+u)) :
    16*a*b^2≤u*(a+u)*(2*(a^2+b^2)-(a+u)^2+4*(a+u)) := by
  have h1 := square_mono u b hu hb
  have h2 := OrderedRing.mul_nonneg (show 0≤2*u*(a+u)-16*a by grind)
    (show 0≤b^2-u^2 by grind)
  have h3 := OrderedRing.mul_nonneg hu (show 0≤a+u+4 by grind)
  have h4 := OrderedRing.mul_nonneg h3 (sq_nonneg (a-u))
  have hi := truncated_diff a b u
  grind

-- The actual denominator-cleared high-neighbor estimate.
-- H*(c+d)<=16*a*b is the edge assumption. b>u and c>=u.
theorem high_neighbor (a b u c d : R) (ha : 0<a) (hu : 0<u) (hb : u<b)
    (hc : u≤c) (ht : 8*a≤u*(a+u))
    (he : (2*(a^2+b^2)-(a+u)^2+4*(a+u))*(c+d)≤16*a*b) :
    b*d≤u*(a+u-b) := by
  let l := a+u
  let H := 2*(a^2+b^2)-l^2+4*l
  have hl : 0<l := by grind
  have hp : 0<H := H_positive a b l hl (by grind)
  have ht' := truncated_nonneg a b u (by grind) (by grind) (by grind) ht
  have hh : H*(b*(c+d))≤16*a*b^2 := by
    have h := OrderedRing.mul_le_mul_of_nonneg_right he (show 0≤b by grind)
    grind
  have hn : H*(b*(c+d))≤H*(u*l) := by grind
  have hc' : b*(c+d)≤u*l := by
    by_cases h : b * (c+d) ≤ u*l
    · exact h
    ·
      have h' : u*l<b*(c+d) := by grind
      have h'' := OrderedRing.mul_lt_mul_of_pos_right h' hp
      grind
  have hb' := OrderedRing.mul_le_mul_of_nonneg_right hc (show 0≤b by grind)
  grind

-- Strict maximum degree lower bound, before the positive denominator is cleared.
theorem maximum_degree_strict (a b : R) (ha : 0<a) :
    0<(2*b^2+7*a)*(b^2+a)-16*a*b^2 := by
  have hs0 := square_strict 0 a (by grind) ha
  have hs : 0<a^2 := by grind
  have hq := sq_nonneg (4*b^2-7*a)
  have hi := maximum_degree_identity a b
  have hj := complete_square a b
  grind

theorem cutoff_polynomial_positive (l : R) (hl : 22≤l) :
    0<l*(l^3-19*l^2-56*l+256) := by
  let h := l-22
  have hh : 0≤h := by grind
  have h2 := sq_nonneg h
  have h3 := OrderedRing.mul_nonneg hh h2
  have hi := cutoff_shift h
  have he : l=22+h := by grind
  have hp : 0<l^3-19*l^2-56*l+256 := by grind
  exact OrderedRing.mul_pos (by grind) hp

theorem cutoff_bracket_positive (a l : R) (hl : 22≤l)
    (ha : l^2≤a*(l+8)) : 0<2*a*(l+8)+2*l^2-7*(l+8) := by
  let h := l-22
  have hh : 0≤h := by grind
  have h2 := sq_nonneg h
  have hi := cutoff_factor_shift h
  have he : l=22+h := by grind
  grind

theorem large_cutoff (a l : R) (hl : 22≤l) (he : 2*a^2-7*a≤l^2-4*l) :
    a*(l+8)<l^2 := by
  by_cases h : a*(l+8)<l^2
  · exact h
  ·
    have ha : l^2≤a*(l+8) := by grind
    have hp := cutoff_polynomial_positive l hl
    have hb := cutoff_bracket_positive a l hl ha
    have hn := OrderedRing.mul_nonneg (show 0≤a*(l+8)-l^2 by grind) (show 0≤2*a*(l+8)+2*l^2-7*(l+8) by grind)
    have hk := OrderedRing.mul_nonneg (show 0≤l^2-4*l-(2*a^2-7*a) by grind) (sq_nonneg (l+8))
    have hi := cutoff_compare a l
    grind

theorem small_cutoff (a l : R) (hl : 3≤l) (hL : l<22)
    (he : 2*a^2-7*a≤l^2-4*l) : a<16 := by
  by_cases h : a<16
  · exact h
  ·
    have h1 := OrderedRing.mul_nonneg (show 0≤a-16 by grind) (show 0≤2*a+25 by grind)
    have h2 := OrderedRing.mul_pos (show 0<22-l by grind) (show 0<l+18 by grind)
    have hi := cutoff_small_degree a
    have hj := cutoff_small_lambda l
    grind

-- Exact sign branch with positive radical. Neither floating-point nor rounding.
theorem radical_positive_case (A B z : R) (hA : 0≤A) (hB : B<0) (hz : 0<z) :
    0≤A+B*z ↔ B^2*z^2≤A^2 := by
  have hb : 0≤(-B)*z := OrderedRing.mul_nonneg (by grind) (by grind)
  constructor
  · intro h
    have h1 : (-B)*z≤A := by grind
    have h2 := square_mono ((-B)*z) A hb h1
    grind
  · intro h
    by_cases hh : 0≤A+B*z
    · exact hh
    ·
      have h1 : A<(-B)*z := by grind
      have h2 := square_strict A ((-B)*z) hA h1
      grind

theorem radical_negative_case (A B z : R) (hA : A<0) (hB : 0≤B) (hz : 0<z) :
    0≤A+B*z ↔ A^2≤B^2*z^2 := by
  have hb : 0≤B*z := OrderedRing.mul_nonneg hB (by grind)
  constructor
  · intro h
    have h1 : -A≤B*z := by grind
    have h2 := square_mono (-A) (B*z) (by grind) h1
    grind
  · intro h
    by_cases hh : 0≤A+B*z
    · exact hh
    ·
      have h1 : B*z< -A := by grind
      have h2 := square_strict (B*z) (-A) hb h1
      grind

-- Literal four branches of the sign_ge certificate.
theorem radical_sign (A B P Q z : R) (hz : 0<z) (hQ : 0<Q) (h : Q*z^2=P) :
    0≤A+B*z ↔
    (0≤A ∧ 0≤B) ∨ (0≤A ∧ B<0 ∧ B^2*P≤A^2*Q) ∨
    (A<0 ∧ 0≤B ∧ A^2*Q≤B^2*P) := by
  by_cases ha : 0≤A <;> by_cases hb : 0≤B
  · have hp := OrderedRing.mul_nonneg hb (show 0≤z by grind)
    grind
  · have hbn : B<0 := by grind
    have hi := radical_positive_case A B z ha hbn hz
    have he : B^2*P=(B^2*z^2)*Q := by grind
    constructor
    · intro hs
      have ht := OrderedRing.mul_le_mul_of_nonneg_right (hi.mp hs) (show 0≤Q by grind)
      grind
    · intro hs
      by_cases hn : 0≤A+B*z
      · exact hn
      ·
        have ht : A^2<B^2*z^2 := by grind
        have hp := OrderedRing.mul_lt_mul_of_pos_right ht hQ
        grind
  · have han : A<0 := by grind
    have hi := radical_negative_case A B z han hb hz
    have he : B^2*P=(B^2*z^2)*Q := by grind
    constructor
    · intro hs
      have ht := OrderedRing.mul_le_mul_of_nonneg_right (hi.mp hs) (show 0≤Q by grind)
      grind
    · intro hs
      by_cases hn : 0≤A+B*z
      · exact hn
      ·
        have ht : B^2*z^2<A^2 := by grind
        have hp := OrderedRing.mul_lt_mul_of_pos_right ht hQ
        grind
  · have hp := OrderedRing.mul_pos (show 0< -B by grind) hz
    grind

end Order

#print axioms high_neighbor
#print axioms maximum_degree_strict
#print axioms large_cutoff
#print axioms small_cutoff
#print axioms radical_sign
#print axioms radical_reduction
#print axioms pair_interpolation
end Bound46Core105
