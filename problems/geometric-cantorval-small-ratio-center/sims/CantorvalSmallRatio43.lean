import Std

/-! Rational cores of the geometric Cantorval classification for q <= q0.
The real compact-set, reflection, and scaling arguments are in the manuscript.
The hypothesis 4*q-2*q*q <= 1 is equivalent to q <= q0 for 0<q<1/2. -/
namespace CantorvalSmallRatio43

theorem range_facts (q : Rat) (hq : 0 < q) (hu : q < 3/10)
    (hs : 4*q - 2*q*q <= 1) :
    let h := q*q
    let p := q-h
    let c := 1/2-q
    h > 0 ∧ h < p ∧ 3*h < q ∧ 3*h/2 < p ∧
    p <= c ∧ q+h < 1/2 ∧ q <= 1/2-p ∧
    1/2-h > q ∧ h/2 < p-h ∧ h/2 <= c ∧
    (1-p)/2 < 1/2-h := by
  dsimp
  have hpos : 0 < q*q := Rat.mul_pos hq hq
  have hbound : q*q < (3/10)*q := Rat.mul_lt_mul_of_pos_right hu hq
  grind

theorem small_witness (q a : Rat) (hq : 0 < q) (hu : q < 3/10)
    (ha : q*q/2 < a) (hb : a <= q*q) :
    q*q/2-a < 0 ∧ q*q < q*q/2+a ∧ q*q/2+a < q-q*q := by
  have hbound : q*q < (3/10)*q := Rat.mul_lt_mul_of_pos_right hu hq
  grind

theorem large_witness (q a : Rat) (hq : 0 < q) (hu : q < 3/10)
    (hs : 4*q-2*q*q <= 1) (ha : 1/2-q*q <= a) (hb : a <= 1/2) :
    q <= 1-(q-q*q)-a ∧ 1-(q-q*q)-a < a ∧
    1-(q-q*q)-a < 1-q*q-a := by
  have hbound : q*q < (3/10)*q := Rat.mul_lt_mul_of_pos_right hu hq
  grind

theorem outer_translate (q a x : Rat) (hq : 0 < q) (hu : q < 3/10)
    (hs : 4*q-2*q*q <= 1) (ha : q-q*q <= a)
    (hb : a <= 1/2-(q-q*q)) (hx : q-q*q <= x) (hy : x <= q) :
    q < x+a ∧ x+a < 1-q := by
  have hbound : q*q < (3/10)*q := Rat.mul_lt_mul_of_pos_right hu hq
  grind

theorem large_outer_translate (q a x : Rat) (hq : 0 < q) (hu : q < 3/10)
    (hs : 4*q-2*q*q <= 1) (ha : q <= a)
    (hb : a <= 1/2-(q-q*q)) (hx : 0 <= x) (hy : x <= q) :
    q <= x+a ∧ x+a < 1-q := by
  have hbound : q*q < (3/10)*q := Rat.mul_lt_mul_of_pos_right hu hq
  grind

theorem first_copy_reflection (q a x : Rat) (hq : 0 < q) (hu : q < 3/10)
    (ha : q-q*q <= a) (hb : a <= q) (hx : 0 <= x) (hy : x <= q*q) :
    x-a < 0 ∧ a+x < 1-q ∧ 0 <= q-a ∧ q-a <= q*q ∧
    (x <= q-a → q-q*q <= a+x ∧ a+x <= q ∧
      0 <= q-a-x ∧ q-a-x <= q*q) ∧
    (q-a <= x → q <= a+x) := by
  have hbound : q*q < (3/10)*q := Rat.mul_lt_mul_of_pos_right hu hq
  grind

theorem central_window (q a x : Rat) (hq : 0 < q) (hu : q < 3/10)
    (hs : 4*q-2*q*q <= 1) (ha : q-q*q <= a)
    (hb : a <= 1/2-(q-q*q)) (hm : 0 < 2*(q+a)-1)
    (hx : 1-q-a <= x) (hy : x <= q+a) :
    q <= x ∧ x <= 1-q ∧ 0 <= q+a-x ∧ q+a-x <= 2*(q+a)-1 ∧
    0 <= 2*(q+a)-1 ∧ 2*(q+a)-1 <= 2*q*q ∧
    x-a = q-(q+a-x) ∧
    1-(x+a) = q-(2*(q+a)-1-(q+a-x)) := by
  have hbound : q*q < (3/10)*q := Rat.mul_lt_mul_of_pos_right hu hq
  grind

theorem central_small (q a x : Rat) (hq : 0 < q) (hu : q < 3/10)
    (ha : 0 <= a) (hb : 2*(q+a) <= 1) (hx : q <= x) (hy : x <= 1-q) :
    (q <= x+a ∧ x+a <= 1-q) ∨ (q <= x-a ∧ x-a <= 1-q) := by
  grind

theorem excess_gap (q m s : Rat) (hq : 0 < q) (hu : q < 3/10)
    (hm : q*q < m) (hm2 : m <= 2*q*q) (hs : 0 < s) (hs2 : s < m-q*q) :
    q*q < m-s ∧ m-s < q-q*q ∧ 0 < s ∧ s < q*q := by
  have hbound : q*q < (3/10)*q := Rat.mul_lt_mul_of_pos_right hu hq
  grind

theorem reflection_alignment (q t : Rat)
    (h : t-(q-q*q)=q*q ∨ t-(q-q*q)=1-(q-q*q)) :
    t=q ∨ t=1 := by
  grind

theorem band_bounds (q w : Rat) (hq : 0 < q) (hu : q < 3/10)
    (hw : 0 <= w) (hw2 : w <= 1) :
    1/2-q <= 1/2-q+(q*q/2)*w ∧
    1/2-q+(q*q/2)*w < 1/2-(q-q*q) := by
  have hpos : 0 < q*q := Rat.mul_pos hq hq
  have hprod1 : 0 <= q*q*w := Rat.mul_nonneg (Rat.le_of_lt hpos) hw
  have hprod2 : q*q*w <= q*q*1 := Rat.mul_le_mul_of_nonneg_left hw2 (Rat.le_of_lt hpos)
  grind

#print axioms range_facts
#print axioms small_witness
#print axioms large_witness
#print axioms outer_translate
#print axioms large_outer_translate
#print axioms first_copy_reflection
#print axioms central_window
#print axioms central_small
#print axioms excess_gap
#print axioms reflection_alignment
#print axioms band_bounds
end CantorvalSmallRatio43
