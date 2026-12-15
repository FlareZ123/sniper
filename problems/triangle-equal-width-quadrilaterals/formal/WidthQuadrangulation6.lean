import Std

namespace WidthQuadrangulation6

-- The exact scalar boundary margin in the Sperner proof. A missing
-- coordinate has width at most 3 eps D; a widest cell has S <= 3 D W.
theorem boundaryMargin (eps D S W w : Rat)
    (hD : 0 < D) (he : 9 * eps * D * D < S)
    (hW : S ≤ 3 * D * W) (hw : w ≤ 3 * eps * D) : w < W := by
  have h3D : 0 < 3 * D := Rat.mul_pos (by decide) hD
  by_cases hn : w < W
  · exact hn
  · have hle : W ≤ 3 * eps * D := by grind
    have hm := Rat.mul_le_mul_of_nonneg_left hle (Rat.le_of_lt h3D)
    grind

-- If the weight of i is eps and j's weight is >= 1/3, its cell
-- lies within lambda_j <= 3 eps (lambda_i <= 1).
theorem missingCoordinate (eps wi wj li lj : Rat)
    (he : 0 ≤ eps) (hi : wi = eps) (hj : (1 : Rat)/3 ≤ wj)
    (hli : li ≤ 1) (hlj : 0 ≤ lj) (hcell : wj * lj ≤ wi * li) :
    lj ≤ 3 * eps := by
  have h1 := Rat.mul_le_mul_of_nonneg_right hj hlj
  have h2 := Rat.mul_le_mul_of_nonneg_left hli he
  rw [hi] at hcell
  have h2' : eps * li ≤ eps := by simpa using h2
  have h3 : (1:Rat)/3 * lj ≤ eps := Rat.le_trans h1 (Rat.le_trans hcell h2')
  have h4 := Rat.mul_le_mul_of_nonneg_left h3 (show (0:Rat) ≤ 3 by decide)
  grind

-- The side cutpoint between two vertices and its exact weighted tie.
theorem sideTie (a b : Rat) (ha : 0 < a) (hb : 0 < b) :
    a * (b / (a+b)) = b * (a / (a+b)) ∧
    b / (a+b) + a / (a+b) = 1 := by
  have h : a + b ≠ 0 := by grind
  constructor
  · rw [Rat.div_def, Rat.div_def]
    grind
  · have hi := Rat.mul_inv_cancel (a+b) h
    rw [Rat.div_def, Rat.div_def]
    grind

-- The apex strip includes the three vertices of a translated scaled copy.
-- Coordinate statement: the third vertex of the smaller copy is on the
-- bottom segment, parameter r/s in (0,1).
theorem stripThirdVertex (r s B C : Rat)
    (hs : 0 < s) : (r/s)*(s*B) + ((s-r)/s)*(s*C) = r*B + (s-r)*C := by
  have hn : s ≠ 0 := by grind
  have h1 : (r/s)*s = r := Rat.div_mul_cancel hn
  have h2 : ((s-r)/s)*s = s-r := Rat.div_mul_cancel hn
  grind

-- t = H/(H+k*w) makes the top width equal the width of each strip.
theorem stripScale (H w k : Rat) (hH : 0 < H) (hw : 0 < w) (hk : 0 < k) :
    let t := H / (H+k*w)
    0 < t ∧ t < 1 ∧ k*t*w = (1-t)*H := by
  dsimp
  have hkw := Rat.mul_pos hk hw
  have hden : 0 < H+k*w := by grind
  have ht0 : 0 < H / (H+k*w) := by
    apply (Rat.lt_div_iff hden).2
    grind
  have ht1 : H / (H+k*w) < 1 := by
    apply (Rat.div_lt_iff hden).2
    grind
  have hm : (H/(H+k*w))*(H+k*w) = H := Rat.div_mul_cancel (by grind)
  exact ⟨ht0, ht1, by grind⟩

-- A119's polynomial positivity lemma, independently certified here.
theorem shortPositive (x y z : Rat) (hx : 0 ≤ x) (hy : 0 ≤ y) (hz : 0 < z) :
  0 < 32*x^3*y+4*x^3*z+64*x^2*y^2+2*x^2*y*z+24*x^2*z^2+
      40*x*y^3+12*x*y^2*z+3*x*y*z^2+17*x*z^3+
      8*y^4+6*y^3*z-3*y^2*z^2+4*y*z^3+3*z^4 := by
  have hzz : 0 < z*z := Rat.mul_pos hz hz
  have hzzzz : 0 < (z*z)*(z*z) := Rat.mul_pos hzz hzz
  have hsq : 0 ≤ (y*y-z*z)*(y*y-z*z) := by
    by_cases h : 0 ≤ y*y-z*z
    · exact Rat.mul_nonneg h h
    · have hneg : 0 ≤ -(y*y-z*z) := by grind
      have hn := Rat.mul_nonneg hneg hneg
      grind
  have hxx : 0 ≤ x*x := Rat.mul_nonneg hx hx
  have hyy : 0 ≤ y*y := Rat.mul_nonneg hy hy
  have hxxx := Rat.mul_nonneg hxx hx
  have hyyy := Rat.mul_nonneg hyy hy
  have hyyyy := Rat.mul_nonneg hyy hyy
  have hzzz := Rat.mul_nonneg (Rat.le_of_lt hzz) (Rat.le_of_lt hz)
  have h1 := Rat.mul_nonneg hxxx hy
  have h2 := Rat.mul_nonneg hxxx (Rat.le_of_lt hz)
  have h3 := Rat.mul_nonneg hxx hyy
  have h4 := Rat.mul_nonneg (Rat.mul_nonneg hxx hy) (Rat.le_of_lt hz)
  have h5 := Rat.mul_nonneg hxx (Rat.le_of_lt hzz)
  have h6 := Rat.mul_nonneg hx hyyy
  have h7 := Rat.mul_nonneg (Rat.mul_nonneg hx hyy) (Rat.le_of_lt hz)
  have h8 := Rat.mul_nonneg (Rat.mul_nonneg hx hy) (Rat.le_of_lt hzz)
  have h9 := Rat.mul_nonneg hx hzzz
  have h10 := Rat.mul_nonneg hyyy (Rat.le_of_lt hz)
  have h11 := Rat.mul_nonneg hy hzzz
  grind

#print axioms boundaryMargin
#print axioms missingCoordinate
#print axioms sideTie
#print axioms stripThirdVertex
#print axioms stripScale
#print axioms shortPositive

end WidthQuadrangulation6
