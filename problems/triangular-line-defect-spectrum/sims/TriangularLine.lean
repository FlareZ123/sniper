import Std

namespace TriangularLine

-- The coefficient b = |1+exp(i theta)| lies in [0,2].
-- A fiber bulk interval is [b^2-2-2b, b^2-2+2b].
theorem lower_bulk (b : Rat) : -3 ≤ b*b - 2 - 2*b := by
  rcases Rat.le_total (a := b) (b := 1) with h | h
  · have h' : 0 ≤ 1-b := by grind
    have hs := Rat.mul_nonneg h' h'
    grind
  · have h' : 0 ≤ b-1 := by grind
    have hs := Rat.mul_nonneg h' h'
    grind

theorem upper_bulk (b : Rat) (h0 : 0 ≤ b) (h2 : b ≤ 2) : b*b - 2 + 2*b ≤ 6 := by
  have h := Rat.mul_le_mul_of_nonneg_left h2 h0
  grind

-- No square roots are assumed rational; these check polynomial implications.
theorem upper_extension (A e : Rat) (hA : 0 < A) (he : 0 ≤ e)
    (h : e*e = A*A+16) : 4 < e := by
  by_cases hn : 4 < e
  · exact hn
  · have h4 : e ≤ 4 := by grind
    have hmul := Rat.mul_le_mul_of_nonneg_left h4 he
    have hp := Rat.mul_pos hA hA
    grind

theorem square_order (x y : Rat) (hx : 0 ≤ x) (hy : 0 ≤ y)
    (h : x*x ≤ y*y) : x ≤ y := by
  by_cases hn : x ≤ y
  · exact hn
  · have hd : 0 < x-y := by grind
    have hs : 0 < x+y := by grind
    have hp := Rat.mul_pos hd hs
    grind

theorem positive_edge_monotone (A x y u v : Rat)
    (hxy : x ≤ y) (hu : 0 ≤ u) (hv : 0 ≤ v)
    (h1 : u*u = A*A+8+4*x) (h2 : v*v = A*A+8+4*y) : x+u ≤ y+v := by
  have h : u*u ≤ v*v := by grind
  have huv := square_order u v hu hv h
  grind

theorem negative_edge_lower_small (A x u : Rat)
    (hu : 0 ≤ u) (h1 : u*u = A*A+8+4*x) : -3-A*A/4 ≤ x-u := by
  have h : 0 ≤ (u-2)*(u-2) := by
    rcases Rat.le_total (a := u) (b := 2) with h | h
    · have h' : 0 ≤ 2-u := by grind
      have hp := Rat.mul_nonneg h' h'
      grind
    · have h' : 0 ≤ u-2 := by grind
      exact Rat.mul_nonneg h' h'
  grind

theorem negative_edge_lower_large (A x u : Rat)
    (hA : 2 ≤ A) (hx : -2 ≤ x) (hu : 0 ≤ u)
    (h1 : u*u = A*A+8+4*x) : -2-A ≤ x-u := by
  have h0 : 0 ≤ x+2 := by grind
  have ha : 0 ≤ A-2 := by grind
  have hp := Rat.mul_nonneg h0 ha
  have hq := Rat.mul_nonneg h0 h0
  have hv : 0 ≤ x+2+A := by grind
  have hh : u*u ≤ (x+2+A)*(x+2+A) := by grind
  have h2 := square_order u (x+2+A) hu hv hh
  grind

-- For the negative branch, its right endpoint is at x=2.
theorem negative_edge_upper (A x u v : Rat)
    (hx : -2 ≤ x) (hx2 : x ≤ 2) (hA : 0 ≤ A)
    (hu : 0 ≤ u) (hv : 0 ≤ v)
    (h1 : u*u = A*A+8+4*x) (h2 : v*v = A*A+16) : x-u ≤ 2-v := by
  -- A convenient proof uses v >= 4 and difference-of-squares.
  have hsq := Rat.mul_nonneg hA hA
  have h4 := square_order 4 v (by decide) hv (by grind)
  have ha : 0 ≤ 2-x := by grind
  have hb : 0 ≤ 2+x := by grind
  have hp := Rat.mul_nonneg ha hb
  have hc : 0 ≤ v-4 := by grind
  have hq := Rat.mul_nonneg ha hc
  have hz : 0 ≤ v-2+x := by grind
  have hh : (v-2+x)*(v-2+x) ≤ u*u := by grind
  have hz2 := square_order (v-2+x) u hz hu hh
  grind

theorem negative_gap (A v : Rat) (hA : 0 ≤ A) (hv : 0 ≤ v)
    (h : v*v = A*A+16) : (2-v < -3) ↔ (3 < A) := by
  constructor
  · intro hn
    have hp : 5 < v := by grind
    by_cases h3 : 3 < A
    · exact h3
    · have hA3 : A ≤ 3 := by grind
      have hs := Rat.mul_le_mul_of_nonneg_left hA3 hA
      have hv5 : 0 < v-5 := by grind
      have hvp : 0 < v+5 := by grind
      have hprod := Rat.mul_pos hv5 hvp
      grind
  · intro hn
    by_cases hp : 2-v < -3
    · exact hp
    · have h5 : v ≤ 5 := by grind
      have hs := Rat.mul_le_mul_of_nonneg_left h5 hv
      have ha : 0 < A-3 := by grind
      have hb : 0 < A+3 := by grind
      have hprod := Rat.mul_pos ha hb
      grind

#print axioms lower_bulk
#print axioms upper_bulk
#print axioms upper_extension
#print axioms square_order
#print axioms positive_edge_monotone
#print axioms negative_edge_lower_small
#print axioms negative_edge_lower_large
#print axioms negative_edge_upper
#print axioms negative_gap

end TriangularLine
