import Std
open Lean.Grind

namespace ThreePointCritic

-- Algebraic part of the Lorentz null-vector rigidity argument, in any ordered field.
theorem null_orthogonal_cross {R : Type} [Field R] [LE R] [LT R]
    [Std.LawfulOrderLT R] [Std.IsLinearOrder R] [OrderedRing R]
    (a b c h x y z k : R)
    (hn : a*a + b*b + c*c = h*h)
    (hw : x*x + y*y + z*z = k*k)
    (ho : a*x + b*y + c*z = h*k) :
    h*x = k*a ∧ h*y = k*b ∧ h*z = k*c := by
  have ident : (h*x-k*a)*(h*x-k*a) + (h*y-k*b)*(h*y-k*b) +
      (h*z-k*c)*(h*z-k*c) = 0 := by
    grind
  have hx : 0 ≤ (h*x-k*a)*(h*x-k*a) := by
    by_cases H : 0 ≤ h*x-k*a
    · exact OrderedRing.mul_nonneg H H
    · have H' : h*x-k*a ≤ 0 := by grind
      exact OrderedRing.mul_nonneg_of_nonpos_of_nonpos H' H'
  have hy : 0 ≤ (h*y-k*b)*(h*y-k*b) := by
    by_cases H : 0 ≤ h*y-k*b
    · exact OrderedRing.mul_nonneg H H
    · have H' : h*y-k*b ≤ 0 := by grind
      exact OrderedRing.mul_nonneg_of_nonpos_of_nonpos H' H'
  have hz : 0 ≤ (h*z-k*c)*(h*z-k*c) := by
    by_cases H : 0 ≤ h*z-k*c
    · exact OrderedRing.mul_nonneg H H
    · have H' : h*z-k*c ≤ 0 := by grind
      exact OrderedRing.mul_nonneg_of_nonpos_of_nonpos H' H'
  have hx0 : (h*x-k*a)*(h*x-k*a) = 0 := by grind
  have hy0 : (h*y-k*b)*(h*y-k*b) = 0 := by grind
  have hz0 : (h*z-k*c)*(h*z-k*c) = 0 := by grind
  grind

-- Quadratic vanishing at two distinct nonzero parameters forces both coefficients zero.
theorem null_line {R : Type} [Field R] (s t a b : R)
    (hs : s ≠ 0) (ht : t ≠ 0) (hst : s ≠ t)
    (h1 : s*(2*a+s*b)=0) (h2 : t*(2*a+t*b)=0) : b = 0 ∧ 2*a = 0 := by
  grind

-- Numerators of the exact one-circle maxima (denominator 24).
def evenNumerator (n : Int) := n*(n-2)*(n+8)
def oddNumerator (n : Int) := (n-1)*(n-2)*(n+9)

theorem even_gap (r : Int) : evenNumerator (2*r) - oddNumerator (2*r-1) =
    12*(r-1)*(r+4) := by
  unfold evenNumerator oddNumerator
  grind

theorem odd_gap (r : Int) : oddNumerator (2*r+1) - evenNumerator (2*r) =
    12*r*(r+1) := by
  unfold evenNumerator oddNumerator
  grind

theorem rich_circle_energy (m : Int) (hm : 4 ≤ m) : m*m ≤ 2*m*(m-2) := by
  have h : 0 ≤ m*(m-4) := Int.mul_nonneg (by omega) (by omega)
  grind

-- The exact identity behind the cubic deficit in the stability argument.
theorem cubic_deficit (a b : Int) :
    (a+b)*(a+b-1)*(a+b-2)-a*(a-1)*(a-2)-b*(b-1)*(b-2) =
    3*a*b*(a+b-2) := by grind

-- Tangency to the unit sphere: the squared cross-product distance criterion
-- is equivalent to the squared Lorentz pairing criterion (before normalization).
theorem tangent_identity {R : Type} [CommRing R] (a b c x y z : R) :
    ((a*x+b*y+c*z)-1)*((a*x+b*y+c*z)-1) -
      (a*a+b*b+c*c-1)*(x*x+y*y+z*z-1) =
    (a-x)*(a-x)+(b-y)*(b-y)+(c-z)*(c-z) -
      ((b*z-c*y)*(b*z-c*y)+(c*x-a*z)*(c*x-a*z)+(a*y-b*x)*(a*y-b*x)) := by
  grind

-- A tangent line w+t*e inverts to the radius-1/2 circle centered at w/2.
-- This is the denominator-cleared norm equation, assuming w,e orthonormal.
theorem inverse_tangent_circle {R : Type} [CommRing R]
    (a b c x y z t : R) (hw : a*a+b*b+c*c=1)
    (he : x*x+y*y+z*z=1) (ho : a*x+b*y+c*z=0) :
    ((1-t*t)*a+2*t*x)*((1-t*t)*a+2*t*x) +
    ((1-t*t)*b+2*t*y)*((1-t*t)*b+2*t*y) +
    ((1-t*t)*c+2*t*z)*((1-t*t)*c+2*t*z) =
      (1+t*t)*(1+t*t) := by grind

-- Normalized null vectors with nonzero time coordinate are proportional.
theorem null_orthogonal_proportional {R : Type} [Field R] [LE R] [LT R]
    [Std.LawfulOrderLT R] [Std.IsLinearOrder R] [OrderedRing R]
    (a b c h x y z k : R) (hh : h ≠ 0)
    (hn : a*a + b*b + c*c = h*h)
    (hw : x*x + y*y + z*z = k*k)
    (ho : a*x + b*y + c*z = h*k) :
    ∃ t : R, x=t*a ∧ y=t*b ∧ z=t*c ∧ k=t*h := by
  obtain ⟨hx,hy,hz⟩ := null_orthogonal_cross a b c h x y z k hn hw ho
  refine ⟨k/h, ?_⟩
  grind

-- Check the balanced semicircle sums used in the even and odd cases,
-- multiplying the counted-triple expression by 24 to avoid division.
theorem even_circle_formula (r : Int) :
    4*(2*r)*(2*r-1)*(2*r-2)-12*(2*r)*(r-1)*(r-2) =
      evenNumerator (2*r) := by
  unfold evenNumerator
  grind

theorem odd_circle_formula (r : Int) :
    4*(2*r+1)*(2*r)*(2*r-1) -
      12*(r*(r-1)*(r-2)+(r+1)*r*(r-1)) = oddNumerator (2*r+1) := by
  unfold oddNumerator
  grind

#print axioms null_orthogonal_cross
#print axioms null_line
#print axioms even_gap
#print axioms odd_gap
#print axioms rich_circle_energy
#print axioms cubic_deficit
#print axioms tangent_identity
#print axioms inverse_tangent_circle
#print axioms null_orthogonal_proportional
#print axioms even_circle_formula
#print axioms odd_circle_formula
end ThreePointCritic
