import Lean
open Lean
open Lean.Grind

namespace BinaryEventualFlat110

private theorem sq_nonneg (x : Rat) : 0 <= x*x := by
  rcases (show 0 ≤ x ∨ 0 ≤ -x by grind) with h | h
  . exact Rat.mul_nonneg h h
  . have hh := Rat.mul_nonneg h h
    grind

-- Difference of two square-root leaf terms, after naming the roots.
theorem pivot_difference_clear (a b x y : Rat)
    (hx : x*x = a) (hy : y*y = b) :
    (x-y)*(x+y) = a-b := by grind

-- Variance in the two-anchor central term.
theorem two_anchor_variance (t x y : Rat) :
    t*x*x+(1-t)*y*y-((1-t)*y+t*x)*((1-t)*y+t*x)
      = t*(1-t)*(x-y)*(x-y) := by grind

-- W-sqrt(X) <= H implies X >= W^2-2WH, even if H>W.
theorem overlap_square_relaxation (w x h : Rat)
    (hw : 0 <= w) (hx : 0 <= x) (_hh : 0 <= h) (hle : w-x <= h) :
    w*w-2*w*h <= x*x := by
  rcases (show h <= w ∨ w <= h by grind) with hc | hc
  . have hp := Rat.mul_nonneg (show 0 <= x-(w-h) by grind)
        (show 0 <= x+(w-h) by grind)
    have hs := sq_nonneg h
    grind
  . have hp := Rat.mul_nonneg hw (show 0 <= 2*h-w by grind)
    have hs := sq_nonneg x
    grind

-- Kantorovich AM-GM step: x+ab*y <= a+b.
theorem kantorovich_step (a b x y : Rat)
    (ha : 0 <= a) (hb : 0 <= b) (hx : 0 <= x) (hy : 0 <= y)
    (h : x+a*b*y <= a+b) :
    4*a*b*x*y <= (a+b)*(a+b) := by
  have hab := Rat.mul_nonneg ha hb
  have haby := Rat.mul_nonneg hab hy
  have hp := Rat.mul_nonneg (show 0 <= a+b-(x+a*b*y) by grind)
    (show 0 <= a+b+x+a*b*y by grind)
  have hs := sq_nonneg (x-a*b*y)
  grind

-- Row-weight cover: Q <= u P and P >= u.
theorem cover_bin (p q u : Rat)
    (hu : 0 <= u) (hp : u <= p) (hq : q <= u*p) :
    (p-u)*(p-u) <= p*p-q := by
  have hh := Rat.mul_nonneg hu (show 0 <= p-u by grind)
  grind

-- Binary integrality is used as h>=1 for the nonzero imbalance.
theorem integer_imbalance_cover (h u : Rat)
    (hh : 1 <= h) (hu : 0 <= u) (hu' : u <= 1) :
    h*(1-u)*(1-u) <= (h-u)*(h-u) := by
  have h1 := Rat.mul_nonneg hu (show 0 <= 1-u by grind)
  have h2 := Rat.mul_nonneg (show 0 <= h-1 by grind)
    (show 0 <= h-u*u by grind)
  grind

-- Signed imbalance and odd parity rearrangement.
theorem parity_mass_identity (j k d u : Rat) (h : j=k+2*d+u) :
    2*(d+u)=j-k+u := by grind

-- The maximum ratio of remaining parity budget to X=1-j-v.
theorem parity_ratio_square (v j h : Rat)
    (hroot : h*h-2*(1-v)*h+1-8*v=0) :
    2*h*(1-j-v)-(1-8*v-j*j)=(j-h)*(j-h) := by grind

-- Cross-multiplied strict comparison in the positive-variance limit.
theorem polynomial_expansion (s : Rat) :
    (1-3*s/4)*(1-4*s/3)*(1-4*s/3)
      -s*s*(67/32-s*s-(10/3)*s)
    =1-(41/12)*s+(485/288)*s*s+2*s*s*s+s*s*s*s := by grind

theorem polynomial_shift (s u : Rat) (hs : s=1/2-u) :
    1-(41/12)*s+(485/288)*s*s+2*s*s*s+s*s*s*s
    =u*u*u*u-4*u*u*u+(1781/288)*u*u-(77/288)*u+29/1152 := by grind

theorem quadratic_positive (u : Rat) :
    0 < 4820*u*u-308*u+29 := by
  have hs := sq_nonneg (4820*u-154)
  have hi : 4820*(4820*u*u-308*u+29) =
      (4820*u-154)*(4820*u-154)+116064 := by grind
  grind

theorem polynomial_positive (s : Rat) (hs : 0 <= s) (hs' : s <= 1/2) :
    0 < (1-3*s/4)*(1-4*s/3)*(1-4*s/3)
      -s*s*(67/32-s*s-(10/3)*s) := by
  let u := 1/2-s
  have hu : 0 <= u := by grind
  have hu' : u <= 1/2 := by grind
  have hq := sq_nonneg u
  have h4 := sq_nonneg (u*u)
  have h3 := Rat.mul_nonneg hq (show 0 <= 2-4*u by grind)
  have hpos := quadratic_positive u
  have he := polynomial_expansion s
  have hshift := polynomial_shift s u (by grind)
  grind

-- Signed cardinality functional: w_i h_i=w_i-1.
theorem cardinality_functional (w h : Rat) (hwh : w*h=w-1) :
    w*h+1=w := by grind

#print axioms pivot_difference_clear
#print axioms two_anchor_variance
#print axioms overlap_square_relaxation
#print axioms kantorovich_step
#print axioms cover_bin
#print axioms integer_imbalance_cover
#print axioms parity_mass_identity
#print axioms parity_ratio_square
#print axioms polynomial_expansion
#print axioms polynomial_shift
#print axioms quadratic_positive
#print axioms polynomial_positive
#print axioms cardinality_functional

end BinaryEventualFlat110
