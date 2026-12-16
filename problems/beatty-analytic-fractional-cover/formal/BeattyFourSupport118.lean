import Std
namespace BeattyFourSupport118

-- All numbers are exact after multiplying phases by 14280.
-- theta=255/14280, c=2296/14280=41/255.
-- A low entry lies in [2041,5099]; a high entry in [9691,11729].

theorem triple_sum (h r : Int) (hh : 0 <= h) (hh' : h <= 3)
    (hl : (3-h)*2041+h*9691 <= 14280*r)
    (hu : 14280*r <= (3-h)*5099+h*11729) :
    r=1 ∧ (h=0 ∨ h=1) := by
  have hc : h=0 ∨ h=1 ∨ h=2 ∨ h=3 := by omega
  rcases hc with rfl | rfl | rfl | rfl <;> omega

-- Effective one-coordinate intervals from the fixed triple total.
theorem all_low_interval (x y z : Rat) (hx : x <= 5099)
    (hy : y <= 5099) (hz : z <= 5099) (ht : x+y+z=14280) :
    4082 <= x ∧ x <= 5099 := by grind

theorem high_interval (x y z : Rat) (hx : 9691 <= x)
    (hy : 2041 <= y) (hz : 2041 <= z) (ht : x+y+z=14280) :
    9691 <= x ∧ x <= 10198 := by grind

theorem low_with_high_interval (x y z : Rat) (hx : 2041 <= x)
    (hy : 9691 <= y) (hz : 2041 <= z) (ht : x+y+z=14280) :
    2041 <= x ∧ x <= 2548 := by grind

-- p entries in one row, a all-low columns, h high entries.
def RowOK (p a h r : Int) : Prop :=
    0 <= a ∧ 0 <= h ∧ a+h <= p ∧
    4082*a+9691*h+2041*(p-a-h) <= 14280*r ∧
    14280*r <= 5099*a+10198*h+2548*(p-a-h)

theorem row5 (a h r : Int) (H : RowOK 5 a h r) :
    (a=0 ∧ h=4 ∧ r=3) ∨ (a=1 ∧ h=0 ∧ r=1) ∨
    (a=1 ∧ h=2 ∧ r=2) ∨ (a=4 ∧ h=1 ∧ r=2) := by
  unfold RowOK at H
  have ac : a=0 ∨ a=1 ∨ a=2 ∨ a=3 ∨ a=4 ∨ a=5 := by omega
  have hc : h=0 ∨ h=1 ∨ h=2 ∨ h=3 ∨ h=4 ∨ h=5 := by omega
  rcases ac with rfl | rfl | rfl | rfl | rfl | rfl <;>
    rcases hc with rfl | rfl | rfl | rfl | rfl | rfl <;> omega

theorem row7 (a h r : Int) (H : RowOK 7 a h r) :
    a >= 2 ∨ (a=1 ∧ h>=3) := by
  unfold RowOK at H
  by_cases ha : a >= 2
  · exact Or.inl ha
  have ac : a=0 ∨ a=1 := by omega
  have hc : h=0 ∨ h=1 ∨ h=2 ∨ h=3 ∨ h=4 ∨ h=5 ∨ h=6 ∨ h=7 := by omega
  rcases ac with rfl | rfl <;>
    rcases hc with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> omega

theorem block5 (a h0 h1 h2 r0 r1 r2 : Int)
    (H0 : RowOK 5 a h0 r0) (H1 : RowOK 5 a h1 r1)
    (H2 : RowOK 5 a h2 r2) (Hs : h0+h1+h2=5-a) : a=1 := by
  have t0 := row5 a h0 r0 H0
  have t1 := row5 a h1 r1 H1
  have t2 := row5 a h2 r2 H2
  omega

theorem block7 (a h0 h1 h2 r0 r1 r2 : Int)
    (H0 : RowOK 7 a h0 r0) (H1 : RowOK 7 a h1 r1)
    (H2 : RowOK 7 a h2 r2) (Hs : h0+h1+h2=7-a) : a>=2 := by
  have t0 := row7 a h0 r0 H0
  have t1 := row7 a h1 r1 H1
  have t2 := row7 a h2 r2 H2
  omega

-- Double count the all-low triples in the 5 x 7 grid.
theorem incompatible_totals (a0 a1 a2 a3 a4 b0 b1 b2 b3 b4 b5 b6 : Int)
    (ha0 : 2 <= a0) (ha1 : 2 <= a1) (ha2 : 2 <= a2)
    (ha3 : 2 <= a3) (ha4 : 2 <= a4)
    (hb0 : b0=1) (hb1 : b1=1) (hb2 : b2=1) (hb3 : b3=1)
    (hb4 : b4=1) (hb5 : b5=1) (hb6 : b6=1)
    (he : a0+a1+a2+a3+a4=b0+b1+b2+b3+b4+b5+b6) : False := by omega

-- Numerical margin gap and the fixed explicit power multiplier threshold.
theorem margin_below_six : (41 : Rat)/255 < 1/6 := by grind

theorem grid_margin (L : Rat) (hL : L >= 64) (v : Rat)
    (hv : v*4*L <= 1) (hpos : 0 <= v) :
    41/255+v < 1/6 := by
  have h := Rat.mul_le_mul_of_nonneg_left hL hpos
  grind

#print axioms triple_sum
#print axioms all_low_interval
#print axioms high_interval
#print axioms low_with_high_interval
#print axioms row5
#print axioms row7
#print axioms block5
#print axioms block7
#print axioms incompatible_totals
#print axioms margin_below_six
#print axioms grid_margin
end BeattyFourSupport118
