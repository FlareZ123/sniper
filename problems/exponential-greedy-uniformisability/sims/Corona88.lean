import Std

namespace Corona88

-- The rational scalar core of the common-neighbour minor.
theorem common_factor_left (x y : Rat) (hx : 0 < x) (hy : 0 < y) :
    1 + x < (1 + x) * (1 + y) := by
  have h : (1 : Rat) < 1 + y := by
    simpa [Rat.add_zero] using (Rat.add_lt_add_left (c := (1 : Rat))).2 hy
  have hpos : (0 : Rat) < 1 + x := by
    have h' : (1 : Rat) < 1 + x := by
      simpa [Rat.add_zero] using (Rat.add_lt_add_left (c := (1 : Rat))).2 hx
    grind
  simpa [Rat.mul_one] using Rat.mul_lt_mul_of_pos_left h hpos

theorem common_factor_right (x y : Rat) (hx : 0 < x) (hy : 0 < y) :
    1 + y < (1 + x) * (1 + y) := by
  rw [Rat.mul_comm]
  exact common_factor_left y x hy hx

-- The uniform-probability minor cannot be strictly positive.
theorem uniform_minor (m a b c d : Rat)
    (ha : a = m) (hb : b = m) (hc : c = m) (hd : d = m) :
    a * b = c * d := by
  simp [ha, hb, hc, hd]

-- Reverse-elimination design: q=1/(1+w), p=w/(1+w), p/q=w.
theorem backward_odds (w : Rat) (hw : 0 < w) :
    let q := 1 / (1 + w)
    let p := w / (1 + w)
    q + p = 1 ∧ p = w * q := by
  dsimp
  have hpos : (0 : Rat) < 1 + w := by
    have h' : (1 : Rat) < 1 + w := by
      simpa [Rat.add_zero] using (Rat.add_lt_add_left (c := (1 : Rat))).2 hw
    grind
  have hn : (1 : Rat) + w ≠ 0 := (Rat.ne_of_lt hpos).symm
  constructor
  · rw [Rat.div_def, Rat.div_def, ← Rat.add_mul, Rat.mul_inv_cancel _ hn]
  · rw [Rat.div_def, Rat.div_def, Rat.one_mul]

#print axioms common_factor_left
#print axioms common_factor_right
#print axioms uniform_minor
#print axioms backward_odds

end Corona88
