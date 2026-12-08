import Std

namespace IsoscelesSweep100

abbrev Point := Rat × Rat

def dot (u p : Point) : Rat := u.1*p.1 + u.2*p.2

def orient (a b c : Point) : Rat :=
  (b.1-a.1)*(c.2-a.2)-(b.2-a.2)*(c.1-a.1)

def a : Point := (5,0)
def b : Point := (-5,0)
def c : Point := (-3,20)
def d : Point := (-3,-10)
def u : Point := (1,0)
def vp : Point := (3/5,4/5)
def vm : Point := (3/5,-4/5)

-- All cyclic corners are strict and all other vertices lie strictly on
-- the interior side of each directed edge of A,C,B,D.
theorem convex_quadrilateral :
  0 < orient a c b ∧ 0 < orient a c d ∧
  0 < orient c b a ∧ 0 < orient c b d ∧
  0 < orient b d a ∧ 0 < orient b d c ∧
  0 < orient d a b ∧ 0 < orient d a c := by
  unfold orient a b c d
  grind

theorem unique_base_supports :
  dot u b < dot u a ∧ dot u c < dot u a ∧ dot u d < dot u a ∧
  dot u b < dot u c ∧ dot u b < dot u d := by
  unfold dot u a b c d
  grind

theorem unique_positive_support :
  dot vp a < dot vp c ∧ dot vp b < dot vp c ∧
  dot vp d < dot vp c := by
  unfold dot vp a b c d
  grind

theorem unique_negative_support :
  dot vm a < dot vm d ∧ dot vm b < dot vm d ∧
  dot vm c < dot vm d := by
  unfold dot vm a b c d
  grind

theorem unit_leg_normals : dot vp vp = 1 ∧ dot vm vm = 1 := by
  unfold dot vp vm
  grind

-- The strict perimeter lower envelope from the two fixed support vertices
-- is 2(30-6k+10sqrt(1+k^2)).  Rational square identity for the
-- supporting line at slope k=3/4.
theorem tangent_square_identity (k s : Rat) (h : s*s = 1+k*k) :
    25*s*s-(3*k+4)*(3*k+4)=(4*k-3)*(4*k-3) := by grind

theorem tangent_lower_bound (k s : Rat) (h0 : 0 <= s)
    (h : s*s = 1+k*k) : 3*k+4 <= 5*s := by
  by_cases hn : 3*k+4 <= 0
  · grind
  · by_cases hk : 3*k+4 <= 5*s
    · exact hk
    · have hpos : 0 < 3*k+4-5*s := by grind
      have hsum : 0 < 3*k+4+5*s := by grind
      have hprod := Rat.mul_pos hpos hsum
      have hsquare : 0 <= (4*k-3)*(4*k-3) := by
        by_cases hh : 0 <= 4*k-3
        · exact Rat.mul_nonneg hh hh
        · have hh' : 0 <= -(4*k-3) := by grind
          have hs' := Rat.mul_nonneg hh' hh'
          grind
      have hid := tangent_square_identity k s h
      grind

theorem tangent_equality (k s : Rat) (h : s*s = 1+k*k)
    (heq : 3*k+4 = 5*s) : k = 3/4 := by
  have hid := tangent_square_identity k s h
  by_cases hh : 4*k-3 = 0
  · grind
  · by_cases hp : 0 < 4*k-3
    · have hsq := Rat.mul_pos hp hp
      grind
    · have hn : 0 < -(4*k-3) := by grind
      have hsq := Rat.mul_pos hn hn
      grind

theorem perimeter_lower_bound (k s : Rat) (h0 : 0 <= s)
    (h : s*s = 1+k*k) : 76 <= 2*(30-6*k+10*s) := by
  have ht := tangent_lower_bound k s h0 h
  grind

theorem exact_perimeter_at_optimal_slope :
    (5/4:Rat)*(5/4)=1+(3/4)*(3/4) ∧
    2*(30-6*(3/4)+10*(5/4):Rat)=76 := by grind

-- Differentiate F = u.G + W*cos(beta)=0 at theta=0. Here
-- G=(-6,10), W=10, W'=0, sin(beta)=4/5. Thus beta'=5/4.
-- The negative leg's actual normal angle theta-beta decreases.
theorem reverse_contact (betaPrime : Rat)
    (h : (10:Rat) - 10*(4/5)*betaPrime = 0) :
    betaPrime = 5/4 ∧ 1-betaPrime = -1/4 := by grind

-- For symmetric leg halfplanes the mean horizontal width is S/q;
-- both base widths have opposite affine corrections.
theorem symmetric_strip_area (w S q k upper lower : Rat)
    (hu : upper*q = S-k*w) (hl : lower*q = S+k*w) :
    (w*(upper+lower)/2)*q = w*S := by
  have hsum : (upper+lower)*q = 2*S := by grind
  grind

theorem symmetric_strip_perimeter (w S q k upper lower leg : Rat)
    (hu : upper*q = S-k*w) (hl : lower*q = S+k*w)
    (he : leg*q = w) :
    (upper+lower+2*leg)*q = 2*(S+w) := by grind

end IsoscelesSweep100
#print axioms IsoscelesSweep100.convex_quadrilateral
#print axioms IsoscelesSweep100.unique_base_supports
#print axioms IsoscelesSweep100.unique_positive_support
#print axioms IsoscelesSweep100.unique_negative_support
#print axioms IsoscelesSweep100.unit_leg_normals
#print axioms IsoscelesSweep100.tangent_square_identity
#print axioms IsoscelesSweep100.tangent_lower_bound
#print axioms IsoscelesSweep100.tangent_equality
#print axioms IsoscelesSweep100.perimeter_lower_bound
#print axioms IsoscelesSweep100.exact_perimeter_at_optimal_slope
#print axioms IsoscelesSweep100.reverse_contact
#print axioms IsoscelesSweep100.symmetric_strip_area
#print axioms IsoscelesSweep100.symmetric_strip_perimeter
