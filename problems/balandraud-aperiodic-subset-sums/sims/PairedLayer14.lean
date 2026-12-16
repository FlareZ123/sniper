import Std

namespace PairedLayer14

/-- An interior selection from a block with both binary labels has
    two adjacent possible numbers of label-one terms. -/
theorem interior_bits (p0 p1 k : Int)
    (hp0 : 1 <= p0) (hp1 : 1 <= p1)
    (hk : 1 <= k) (hkt : k < p0+p1) :
    max 0 (k-p0) + 1 <= min p1 k := by
  omega

private theorem square_nonneg (a : Int) : 0 <= a*a := by
  by_cases h : 0 <= a
  · exact Int.mul_nonneg h h
  · have hn : 0 <= -a := by omega
    have hh := Int.mul_nonneg hn hn
    grind

/-- Four layer squares, with the first two layers identical. -/
theorem four_layer_square (t v w m : Int) (hm : m = 2*t+v+w) :
    m*m <= 4*(2*t*t+v*v+w*w) := by
  have h1 := Int.mul_nonneg (square_nonneg (t-v)) (show 0 <= (2:Int) by decide)
  have h2 := Int.mul_nonneg (square_nonneg (t-w)) (show 0 <= (2:Int) by decide)
  have h3 := square_nonneg (v-w)
  have hid : 4*(2*t*t+v*v+w*w)-m*m = 2*(t-v)*(t-v)+2*(t-w)*(t-w)+(v-w)*(v-w) := by grind
  grind

/-- Even with the two-unit restricted-doubling loss and the two
    Kneser joins, the strong triangular layer bounds exceed F(m). -/
theorem four_layer_exclusion (t v w m y : Int)
    (hm : m = 2*t+v+w) (hm23 : 23 <= m)
    (hy : 2*t*(t+1)+v*(v+1)+w*(w+1)-10 <= 2*y) :
    m*m+2*m+5 <= 8*y := by
  have hs := four_layer_square t v w m hm
  have hid : 4*(2*t*(t+1)+v*(v+1)+w*(w+1)-10) = 4*(2*t*t+v*v+w*w)+4*m-40 := by grind
  omega

#print axioms interior_bits
#print axioms four_layer_square
#print axioms four_layer_exclusion
end PairedLayer14
