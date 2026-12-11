import Std
set_option warningAsError true
open Lean.Grind
namespace AsymmetricRadial17

section Algebra
variable {F : Type} [Field F]

-- Polynomial identity at the stationary radius of the sector trap.
theorem trap_stationary_value (r c : F) (h : 4*c*r = 1+3*r*r) :
    2*(r*(1-2*c*r+r*r)) = r-r*r*r := by grind

-- Compare the interior stationary radius with the endpoint radius 1.
theorem trap_transition (r c : F) (h : 4*c*r = 1+3*r*r) :
    16*r*r*(r*(1-2*c*r+r*r)-(1-c*c)) =
      (1-r*r)*(r-1)*(8*r*r-r-1) := by grind

-- Derivative-free difference formula used to maximize the radius polynomial.
theorem trap_difference (x y c : F) :
    y*(1-2*c*y+y*y)-x*(1-2*c*x+x*x) =
    (y-x)*(1-2*c*(x+y)+x*x+x*y+y*y) := by grind

-- Cosines of x+y and x-y.  s,c are sin and cos of x, t,d of y.
-- This is the denominator-free product-of-half-angle identity.
theorem chord_product (c s d t : F) (hx : c*c+s*s=1) (hy : d*d+t*t=1) :
    (1-(c*d-s*t))*(1-(c*d+s*t)) = (c-d)^2 := by grind

-- Inverse disk denominator and squared norm (complex coordinates).
theorem inverse_disk_identity (x y p q r : F) :
    (x*x+y*y-r*r)*(p*p+q*q)-2*(x*p-y*q)+1 =
    (x*p-y*q-1)^2+(x*q+y*p)^2-r*r*(p*p+q*q) := by grind
end Algebra

section Ordered
variable {F : Type} [Field F] [LE F] [LT F] [Std.IsLinearOrder F]
    [Std.LawfulOrderLT F] [OrderedRing F]

-- General product gate obtained by multiplying two nonnegative radial bounds.
theorem product_lower (a b l m n w : F) (_ha : 0 ≤ a) (hb : 0 ≤ b)
    (hl : 0 < l) (hm : 0 ≤ m) (_hn : 0 ≤ n) (hw : 0 < w)
    (h1 : l*m ≤ a) (h2 : l*n ≤ b) (hp : a*b*w=l) :
    l*w*m*n ≤ 1 := by
  have h3 : (l*m)*b ≤ a*b := OrderedRing.mul_le_mul_of_nonneg_right h1 hb
  have h4 : (l*m)*(l*n) ≤ (l*m)*b := OrderedRing.mul_le_mul_of_nonneg_left h2 (OrderedRing.mul_nonneg (by grind) hm)
  have h5 : ((l*m)*(l*n))*w ≤ (a*b)*w := OrderedRing.mul_le_mul_of_nonneg_right (by grind) (by grind)
  by_cases hh : l*w*m*n ≤ 1
  · exact hh
  · have h6 : 0 < l*(l*w*m*n-1) := OrderedRing.mul_pos hl (by grind)
    have he : l*(l*w*m*n-1) = ((l*m)*(l*n))*w-l := by grind
    rw [he] at h6
    grind

-- Product gate in the projection form, avoiding division by a cosine.
theorem projection_product (a b l w c d h : F)
    (_ha : 0 ≤ a) (hb : 0 ≤ b) (hw : 0 ≤ w)
    (_hc : 0 ≤ c) (hd : 0 ≤ d) (_hh : 0 ≤ h)
    (h1 : w*a*c ≤ h/2) (h2 : w*b*d ≤ h/2)
    (hp : a*b*w=l) : 4*l*w*c*d ≤ h*h := by
  have h3 : 0 ≤ w*b*d := OrderedRing.mul_nonneg (OrderedRing.mul_nonneg hw hb) hd
  have h4 : (w*a*c)*(w*b*d) ≤ (h/2)*(w*b*d) := OrderedRing.mul_le_mul_of_nonneg_right h1 h3
  have h5 : (h/2)*(w*b*d) ≤ (h/2)*(h/2) := OrderedRing.mul_le_mul_of_nonneg_left h2 (by grind)
  have h6 : 4*((w*a*c)*(w*b*d)) ≤ 4*((h/2)*(h/2)) := OrderedRing.mul_le_mul_of_nonneg_left (by grind) (by grind)
  have he : 4*((w*a*c)*(w*b*d)) = 4*l*w*c*d := by grind
  have he2 : 4*((h/2)*(h/2)) = h*h := by grind
  rw [he,he2] at h6
  exact h6

-- If both lower bounds are positive, the two closed intervals meet the
-- product hyperbola exactly when their endpoint products straddle it.
theorem positive_interval_product (a b c d p : F)
    (ha : 0 < a) (hc : 0 < c) (hab : a ≤ b) (hcd : c ≤ d)
    (hp : a*c ≤ p) (hp' : p ≤ b*d) :
    ∃ x y : F, a ≤ x ∧ x ≤ b ∧ c ≤ y ∧ y ≤ d ∧ x*y=p := by
  have hb : 0 < b := by grind
  have hd : 0 < d := by grind
  have ha0 : a ≠ 0 := by grind
  have hd0 : d ≠ 0 := by grind
  by_cases h : p ≤ a*d
  · have he : (p/a)*a=p := by grind
    refine ⟨a,p/a,by grind,hab,?_,?_,?_⟩
    · by_cases hh : c ≤ p/a
      · exact hh
      · have hy : 0 < (c-p/a)*a := OrderedRing.mul_pos (by grind) ha
        have hz : (c-p/a)*a=c*a-p := by grind
        rw [hz] at hy
        grind
    · by_cases hh : p/a ≤ d
      · exact hh
      · have hy : 0 < (p/a-d)*a := OrderedRing.mul_pos (by grind) ha
        have hz : (p/a-d)*a=p-d*a := by grind
        rw [hz] at hy
        grind
    · grind
  · have he : (p/d)*d=p := by grind
    refine ⟨p/d,d,?_,?_,hcd,by grind,?_⟩
    · by_cases hh : a ≤ p/d
      · exact hh
      · have hy : 0 < (a-p/d)*d := OrderedRing.mul_pos (by grind) hd
        have hz : (a-p/d)*d=a*d-p := by grind
        rw [hz] at hy
        grind
    · by_cases hh : p/d ≤ b
      · exact hh
      · have hy : 0 < (p/d-b)*d := OrderedRing.mul_pos (by grind) hd
        have hz : (p/d-b)*d=p-b*d := by grind
        rw [hz] at hy
        grind
    · exact he

-- The quadratic minimizer on [0,r] is min(r,c) when c >= 0.
theorem quadratic_min_left (c r x : F) (hx : x ≤ r) (hr : r ≤ c) :
    1-2*c*r+r*r ≤ 1-2*c*x+x*x := by
  have h : 0 ≤ (r-x)*(2*c-r-x) := OrderedRing.mul_nonneg (by grind) (by grind)
  grind

theorem quadratic_min_vertex (c x : F) :
    1-c*c ≤ 1-2*c*x+x*x := by
  have h : 0 ≤ (x-c)*(x-c) := by
    by_cases hc : 0 ≤ x-c
    · exact OrderedRing.mul_nonneg hc hc
    · have h' : 0 ≤ (c-x)*(c-x) := OrderedRing.mul_nonneg (by grind) (by grind)
      grind
  grind

end Ordered

-- Exact rational witness: elementary root bounds hold, but the half-plane
-- no-wrap child projection inequality fails. No claim about other word gates.
theorem example_root_projection :
    let h : Rat := 12/13
    let j : Rat := 5/13
    let ar : Rat := 21/20
    let ai : Rat := -5/2
    let br : Rat := 17/100
    let bi : Rat := 3/40
    0 ≤ ar*h+ai*j ∧ ar*h+ai*j ≤ h/2 ∧
    0 ≤ br*h+bi*j ∧ br*h+bi*j ≤ h/2 := by grind

theorem example_no_wrap_margin :
    let h : Rat := 12/13
    let p : Rat := -183/500
    let q : Rat := 277/800
    let ur : Rat := 119/169
    let ui : Rat := 120/169
    let x := p*ur+q*ui
    let y := q*ur-p*ui
    x < 0 ∧ 0 < y ∧ 0 < y*(-1/20)-x*(5/2) ∧
    h*h/4 < (5/2)*y := by grind

theorem example_sector_trap_not_enough :
    let p : Rat := -183/500
    let q : Rat := 277/800
    1/4 < p*p+q*q ∧ q*q < p*p ∧ 4*p*p < 3*(p*p+q*q) := by grind

theorem example_two_letter_root_bounds :
    let ur : Rat := 119/169
    let ui : Rat := 120/169
    let ar : Rat := 21/20
    let ai : Rat := -5/2
    let br : Rat := 17/100
    let bi : Rat := 3/40
    let x := 1+ur-ar*ur-ai*ui
    let y := 1+ur-br*ur-bi*ui
    0 < x ∧ ar*ar+ai*ai ≤ x*x ∧ 0 < y ∧ br*br+bi*bi ≤ y*y := by grind

#print axioms trap_stationary_value
#print axioms trap_transition
#print axioms trap_difference
#print axioms chord_product
#print axioms inverse_disk_identity
#print axioms product_lower
#print axioms projection_product
#print axioms positive_interval_product
#print axioms quadratic_min_left
#print axioms quadratic_min_vertex
#print axioms example_root_projection
#print axioms example_no_wrap_margin
#print axioms example_sector_trap_not_enough
#print axioms example_two_letter_root_bounds
end AsymmetricRadial17
