import Std

/-! Rational kernels for the additive low-gap obstruction and the
zero-width birth sharpness construction. Real topology in prose. -/
namespace PlanarGapArithmetic54

/-- The gap containing the half-length of a component must contain the
entire adjacent witness interval. If its right endpoint b is at most
2a, the two non-halved upper bounds exceed b, forcing the flank sum. -/
theorem narrow_gap_budget (a b d alpha beta : Rat)
    (ha : a <= d/2) (hb : b <= 2*a) (h1 : 0 < alpha) (h2 : 0 < beta)
    (hupper : d+alpha <= b ∨ d+beta <= b ∨ (d+alpha+beta)/2 <= b) :
    d+alpha+beta <= 2*b := by grind

/-- Exterior holes cannot flank a component whose adjacent witness
interval must fit into a narrow gap. -/
theorem exterior_impossible (a b d alpha : Rat)
    (ha : a <= d/2) (hb : b <= 2*a) (hpos : 0 < alpha)
    (hupper : d+alpha <= b) : False := by grind

/-- Once a chain of m component budgets has been summed, its outer
witness lies in the sum of the low gaps. Internal holes are charged
 twice, which only strengthens the upper bound. -/
theorem chain_projection (s lower upper ds inner left right : Rat)
    (hlo : 2*lower <= ds) (hi : 0 <= inner)
    (hmin : ds+inner < 2*s) (hmax : 2*s < ds+inner+left+right)
    (hsum : ds+2*inner+left+right <= 2*upper) :
    lower < s ∧ s < upper := by grind

/-- Each component crossed by a nonadjacent witness has half-length
strictly below the witness length minus the minimum half-length of
another crossed component. -/
theorem half_length_low (s c d others internal : Rat)
    (ho : 2*c <= others) (hi : 0 <= internal)
    (hs : d+others+internal < 2*s) : d/2 < s-c := by grind

/-- Normalized zero-birth hole endpoints and two retained lengths.
The width parameter w is t/10, while h is at most t/100. -/
theorem birth_budget (y t w h : Rat)
    (ht : 0 < t) (ht2 : t <= 1/100) (hy : y=1+t)
    (hw : w=t/10) (hh : 0 <= h) (hh2 : h <= t/100) :
    0 < 2*w ∧ 0 < 3*w-h ∧ 2*h < 2*w ∧
    6-2*w < 6-w ∧ 6+w < 8-w ∧
    0 < (1+w-h/2)-(1-3*w/2) ∧
    0 < (1+3*w/2)-(1-w+h/2) := by grind

/-- The physical retained widths remain strictly above two, with
uniform slack proportional to the birth-height increment. -/
theorem active_thickness (t y w h : Rat)
    (ht : 0 <= t) (ht2 : t <= 1/100) (hy : y=1+t)
    (hw : w=t/10) (hh : 0 <= h) :
    2+3*t/2 <= y*(2-3*w) ∧ 2+3*t/2 <= y*(2-2*w+h) := by
  have hY : y <= 101/100 := by grind
  have hW : 0 <= w := by grind
  have p := Rat.mul_le_mul_of_nonneg_left hY hW
  have q := Rat.mul_nonneg (show 0 <= y by grind) hh
  have p' : w*y <= (101/100)*w := by simpa [Rat.mul_comm] using p
  have e1 : y*(2-3*w) = 2*y-3*(w*y) := by grind
  have e2 : y*(2-2*w+h) = 2*y-2*(w*y)+y*h := by grind
  grind

/-- A short buffer consumes at most seven times its height in retained
width. Taking delta=k/100 leaves both components longer than two. -/
theorem buffer_thickness (k delta d d' loss : Rat)
    (hk : 0 < k) (hd : delta=k/100) (h1 : 2+3*k/2 <= d)
    (h2 : loss <= 7*delta) (h3 : d'=d-loss) : 2 < d' := by grind

/-- During the buffer the midpoint guard remains in place and the
largest adjacent upper bound is the second half-difference. -/
theorem buffer_overlap (h k delta w r1 r2 r3 l1 l2 l3 : Rat)
    (hh : h=1+k) (hk : 0 < k) (hk2 : k < 1/100)
    (hd : delta=k/100) (hw : w=k/10)
    (h1 : r1=(h+delta)*(4+w))
    (h2 : r2=(h+delta)*(6+w))
    (h3 : r3=(h+delta)*(8+w))
    (hl1 : l1=h*(4-w)) (hl2 : l2=h*(6-2*w)) (hl3 : l3=h*(8-w)) :
    l2 < (l1+l3)/2 ∧ r2=(r1+r3)/2 ∧ (r1+r3)/2 < l3 ∧
    (r2-l1)/2 < (r3-l2)/2 ∧ (r3-l2)/2 < 2 := by
  have hwpos : 0 < w := by grind
  have hpos : 0 < h := by grind
  have hhW := Rat.mul_pos hpos hwpos
  have hhmax : h+delta <= 102/100 := by grind
  have wmax : w <= 1/1000 := by grind
  have hp := Rat.mul_le_mul_of_nonneg_left hhmax (show 0 <= w by grind)
  have hwH := Rat.mul_le_mul_of_nonneg_left (show h <= 102/100 by grind) (show 0 <= w by grind)
  have e1 : (l1+l3)/2-l2=h*w := by grind
  have e2 : r3-r2=2*(h+delta) := by grind
  have e3 : l2-l1=2*h-h*w := by grind
  have e4 : l3-(r1+r3)/2=2*h-6*delta-2*(w*h)-w*delta := by grind
  have e5 : (r3-l2)/2=h+4*delta+(3*(w*h)+w*delta)/2 := by grind
  have e6 : w*delta + w*h = w*(h+delta) := by grind
  have hq := Rat.mul_nonneg (show 0 <= w by grind) (show 0 <= delta by grind)
  grind

#print axioms narrow_gap_budget
#print axioms exterior_impossible
#print axioms chain_projection
#print axioms half_length_low
#print axioms birth_budget
#print axioms active_thickness
#print axioms buffer_thickness
#print axioms buffer_overlap
end PlanarGapArithmetic54
