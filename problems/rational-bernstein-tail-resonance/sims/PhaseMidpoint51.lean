import Std

namespace PhaseMidpoint51

/-- The arithmetic midpoint of reflected flat denominators is the projected
    denominator, with width squared increased by the squared normal offset. -/
theorem flat_midpoint (Q a y : Rat) :
    ((Q - 2*a*y) + (Q + 2*a*y))/2 = Q := by
  grind

theorem flat_difference (Q a y : Rat) :
    (Q + 2*a*y) - (Q - 2*a*y) = 4*a*y := by
  grind

/-- Kelvin reflection of a quadratic whose parameter radius squared is A.
    Here r is physical radius squared and B is the center dot product. -/
theorem radial_midpoint (r A B : Rat) :
    ((r+A-2*B) + (1+A*r-2*B))/2 = ((1+A)/2)*(r+1)-2*B := by
  grind

theorem radial_difference (r A B : Rat) :
    (1+A*r-2*B) - (r+A-2*B) = (A-1)*(r-1) := by
  grind

/-- The normalized midpoint atom on the unit parameter hemisphere has
    positive squared width whenever the input atom has positive width. -/
theorem radial_radius_slack (A : Rat) :
    ((1+A)/2)^2 - A = (A-1)^2/4 := by
  grind

theorem square_nonnegative (a : Rat) : 0 <= a*a := by
  by_cases ha : 0 <= a
  · exact Rat.mul_nonneg ha ha
  · have hn : 0 <= -a := by grind
    have hh := Rat.mul_nonneg hn hn
    grind

theorem radial_midpoint_width (A b2 : Rat) (h : b2 < A) :
    b2 < ((1+A)/2)^2 := by
  have hh := square_nonnegative (A-1)
  have hs0 : 0 <= (4 : Rat)⁻¹ := by grind
  have hs1 := Rat.mul_nonneg hh hs0
  have hs : 0 <= (A-1)^2/4 := by grind
  have he := radial_radius_slack A
  grind

theorem flat_midpoint_width (w2 a : Rat) (hw : 0 < w2) :
    0 < w2 + a*a := by
  have hh := square_nonnegative a
  grind

/-- For an antitone real-valued scalar function on the rationals, the
    difference from a midpoint is dominated by the full difference.  This
    uses only order and so the analytic proof applies to t^(-N), real N>0. -/
theorem antitone_midpoint (f : Rat -> Rat)
    (hf : forall x y, x <= y -> f y <= f x)
    (x y m : Rat) (hxm : x <= m) (hmy : m <= y) :
    0 <= f x - f m /\ f x - f m <= f x - f y := by
  have h1 := hf x m hxm
  have h2 := hf m y hmy
  grind

theorem midpoint_between (x y : Rat) (h : x <= y) :
    x <= (x+y)/2 /\ (x+y)/2 <= y := by
  grind

/-- Algebraic factorization for the Kelvin distance relation.  The scalar
    variables encode squared distances and a dot product. -/
theorem kelvin_distance (r A B : Rat) (hr : r != 0) (_hA : A != 0) :
    (1 + A*r - 2*B)/A = r/A * (1/r + A - 2*B/r) := by
  grind

#print axioms flat_midpoint
#print axioms flat_difference
#print axioms radial_midpoint
#print axioms radial_difference
#print axioms radial_radius_slack
#print axioms square_nonnegative
#print axioms radial_midpoint_width
#print axioms flat_midpoint_width
#print axioms antitone_midpoint
#print axioms midpoint_between
#print axioms kelvin_distance
end PhaseMidpoint51
