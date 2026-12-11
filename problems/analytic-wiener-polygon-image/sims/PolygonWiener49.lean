import Std

/- Arithmetic core of the fixed-base polygon covering lemma. The actual
   geometric slacks and Hölder estimates are proved analytically in the note.
   These statements concern arbitrary rational parameters and every step. -/
namespace PolygonWiener49

-- A safe facet incident to the chosen vertex stays safe: h is its new
-- nonnegative normalized facet slack; y is the new residual slack.
theorem near_safe (d lam q x h y : Rat)
    (hq : 0 < q) (hlam : 0 <= lam) (hsum : q + lam = 1)
    (hx : d <= x) (hh : h <= d) (heq : q*y = x-lam*h) : d <= y := by
  have hm := Rat.mul_le_mul_of_nonneg_left hh hlam
  have hqd : q*d + lam*d = d := by
    rw [← Rat.add_mul, hsum, Rat.one_mul]
  apply Rat.le_of_mul_le_mul_left (c := q) _ hq
  grind

-- A safe facet far from its supporting line stays safe regardless of
-- the chosen vertex, provided the variation and the subtraction are small.
theorem far_safe (d lam q D eps x0 x h y : Rat)
    (hd : 0 <= d) (hq : 0 < q) (hlam : 0 <= lam) (hsum : q + lam = 1)
    (hfar : 2*d <= x0) (hvar : x0-eps <= x)
    (heps : eps <= d/4) (hD : lam*D <= d/4) (hh : h <= D)
    (heq : q*y = x-lam*h) : d <= y := by
  have hm := Rat.mul_le_mul_of_nonneg_left hh hlam
  have hqd : q*d + lam*d = d := by
    rw [← Rat.add_mul, hsum, Rat.one_mul]
  have hld := Rat.mul_nonneg hlam hd
  apply Rat.le_of_mul_le_mul_left (c := q) _ hq
  grind

-- A facet which is not yet safe receives exactly zero new boundary slack.
-- Its residual is nonnegative, and is either released or stays below d.
theorem unreleased (d q x y : Rat)
    (hq : 0 < q) (hx : 0 <= x) (heq : q*y = x) :
    0 <= y ∧ (d <= y ∨ y < d) := by
  constructor
  · apply Rat.le_of_mul_le_mul_left (c := q) _ hq
    simpa [heq] using hx
  · grind

-- Minimal initial scaling of two incident slacks, followed by at most d/2
-- loss in the larger coordinate, leaves it safe and both in the near-vertex box.
theorem corner_scaling (d q large small loss big' small' : Rat)
    (hd : 0 < d) (hq : (3:Rat)/4 <= q)
    (hlarge : 2*d <= large) (hprev : q*large < 2*d)
    (hsmall : 0 <= small ∧ small <= large)
    (hloss : 0 <= loss ∧ loss <= d/2)
    (hb : big' = large-loss) (hs : small' = small) :
    d <= big' ∧ big' <= 3*d ∧ 0 <= small' ∧ small' <= 3*d := by
  have hmul := Rat.mul_le_mul_of_nonneg_right hq (by grind : 0 <= large)
  have hthree : (3:Rat)/4 * large < 2*d := by grind
  grind

-- Square author's exact numerical inequalities, independently evaluated.
theorem square_margin : ((22:Rat)/7)*(25/371+99/1120) < 49/100 := by grind

theorem square_initial : ((1:Rat)/100)*(22/7)*(99/70)*(25/371) < 1/200 := by grind

#print axioms near_safe
#print axioms far_safe
#print axioms unreleased
#print axioms corner_scaling
#print axioms square_margin
#print axioms square_initial
end PolygonWiener49
