import Std

namespace TiltWidthCritic

-- Squared norm of a cut joining (l+d)B to (l-d)C.
-- The orientation |C| >= |B| makes the linear term nonpositive.
theorem cutNormIdentity (l d bx byy cx cy : Rat) :
    ((l-d)*cx-(l+d)*bx)^2 + ((l-d)*cy-(l+d)*byy)^2 =
      l*l*((cx-bx)^2+(cy-byy)^2) +
      d*d*((cx+bx)^2+(cy+byy)^2) -
      2*l*d*(cx*cx+cy*cy-bx*bx-byy*byy) := by
  grind

theorem cutNormBound (l d base sum dot X2 : Rat)
    (hl : 0 ≤ l) (hd : 0 ≤ d)
    (horient : 0 ≤ dot) (hsum : sum ≤ 4*base)
    (hidentity : X2 = l*l*base + d*d*sum - 2*l*d*dot) :
    X2 ≤ base*(l*l+4*d*d) := by
  have hld := Rat.mul_nonneg hl hd
  have hdot := Rat.mul_nonneg hld horient
  have hdd := Rat.mul_nonneg hd hd
  have hs := Rat.mul_le_mul_of_nonneg_left hsum hdd
  grind

-- The two relevant distance numerators; identities before division by
-- the positive cut length. These are the far endpoint distances.
theorem distanceNumerators (l d t h : Rat)
    (hl : l-t = h) (hh : 1-l = h) :
    (l-d)*(l+d-t) = l*h+t*d-d*d ∧
    (l+d)*(1-l+d) = l*h+d+d*d := by
  constructor <;> grind

-- The key strict inequality: both tilted-cut-normal widths exceed the
-- horizontal half-band width h, when X is the normalized cut length.
theorem bothIncrease (t l h d X : Rat)
    (ht : 0 < t) (ht1 : t < 1)
    (hl : 2*l = 1+t) (hh : 2*h = 1-t)
    (hd : 0 < d) (hsmall : 4*d < t)
    (hX2 : X*X ≤ l*l+4*d*d) :
    h*X < l*h+t*d-d*d ∧ h*X < l*h+d+d*d := by
  have hh0 : 0 < h := by grind
  have hhl : h < l := by grind
  have hsquare : 0 ≤ (X-l)*(X-l) := by
    by_cases h : 0 ≤ X-l
    · exact Rat.mul_nonneg h h
    · have h' : 0 ≤ -(X-l) := by grind
      have hm := Rat.mul_nonneg h' h'
      grind
  have hdd : 0 < d*d := Rat.mul_pos hd hd
  have hsmall' := Rat.mul_lt_mul_of_pos_right hsmall hd
  have hXbound : h*X ≤ l*h+2*d*d := by
    by_cases hcase : X ≤ l
    · have hm := Rat.mul_le_mul_of_nonneg_left hcase (Rat.le_of_lt hh0)
      grind
    · have hp : 0 ≤ X-l := by grind
      have hm := Rat.mul_le_mul_of_nonneg_right (Rat.le_of_lt hhl) hp
      grind
  have h1 : d < 1 := by grind
  have h2 := Rat.mul_lt_mul_of_pos_right h1 hd
  exact ⟨by grind, by grind⟩

-- Monotone nesting of cuts in affine coordinates, after clearing
-- positive denominators: x/(l+d)+y/(l-d) <= 1.
theorem nestedCut (x y a b c e : Rat)
    (hx : 0 ≤ x) (hy : 0 ≤ y)
    (ha : 0 < a) (hb : 0 < b) (hac : a ≤ c) (hbe : b ≤ e)
    (h : x*b + y*a ≤ a*b) : x*e + y*c ≤ c*e := by
  have hyA := Rat.mul_nonneg hy (Rat.le_of_lt ha)
  have hxB := Rat.mul_nonneg hx (Rat.le_of_lt hb)
  have hxa : x ≤ a := by
    by_cases hn : x ≤ a
    · exact hn
    · have hp : a < x := by grind
      have hm := Rat.mul_lt_mul_of_pos_right hp hb
      grind
  have hyb : y ≤ b := by
    by_cases hn : y ≤ b
    · exact hn
    · have hp : b < y := by grind
      have hm := Rat.mul_lt_mul_of_pos_right hp ha
      grind
  have h1 := Rat.mul_le_mul_of_nonneg_right hyb (show 0 ≤ c-a by grind)
  have h2 := Rat.mul_le_mul_of_nonneg_right (show x ≤ c by grind) (show 0 ≤ e-b by grind)
  grind

#print axioms cutNormIdentity
#print axioms cutNormBound
#print axioms distanceNumerators
#print axioms bothIncrease
#print axioms nestedCut
end TiltWidthCritic
