import Lean

/-! Exact rational algebra for uniform-leaf stars. The graph coefficient
formula and reduction are in the accompanying prose proof. -/
namespace StarReal114

def gap (h j t v d : Rat) : Rat :=
  (h+1)*(h+t*j*(1-v*(1-d)))^2 -
  h*(h+1+t*(j-1)*(1-v))*(h-1+t*(j+1)*(1-v*(1-d)^2))

theorem quadratic_piece (j h v d : Rat) :
  (h+1)*j^2*(1-v*(1-d))^2 - h*(j^2-1)*(1-v)*(1-v*(1-d)^2) =
  j^2*(1-v*(1-d))^2 + h*(1-v)*(1-v*(1-d)^2) +
  h*j^2*v*d^2 := by grind

theorem gap_identity (h j t v d : Rat) :
  gap h j t v d =
  h*(h+1)*(1-2*t*v*d) + 2*h*t*(j-1)*(1-v) +
  h*t*v*(h+1)*(j+1)*d^2 +
  t^2*(j^2*(1-v*(1-d))^2 + h*(1-v)*(1-v*(1-d)^2) + h*j^2*v*d^2) := by
  unfold gap
  grind

theorem square_nonneg (a : Rat) : 0 ≤ a^2 := by
  rcases (Rat.le_total : (0 : Rat) ≤ a ∨ a ≤ 0) with ha | ha
  · exact Rat.pow_nonneg ha
  · have hn : 0 ≤ -a := by grind
    have H : 0 ≤ (-a)^2 := Rat.pow_nonneg hn
    grind

theorem AMGM_quarter (a b : Rat) : 0 ≤ (a+b)^2-4*a*b := by
  have h := square_nonneg (a-b)
  grind

theorem first_gap (l t w d : Rat) :
  (l+t*(1-w))^2 - (l*(l-1)+2*t*l*(1-w*(1-d))) =
  l*(1-2*t*w*d)+t^2*(1-w)^2 := by grind

theorem gap_positive (h j t v d : Rat)
    (hh : 1 ≤ h) (hj : 2 ≤ j) (ht : 0 ≤ t)
    (hv : 0 ≤ v) (hv1 : v ≤ 1) (hd : 0 ≤ d) (hd1 : d ≤ 1)
    (hq : 4*t*d ≤ 1) : 0 < gap h j t v d := by
  rw [gap_identity]
  have hp : 0 < h := by grind
  have hp1 : 0 < h+1 := by grind
  have hn : 0 ≤ h := Rat.le_of_lt hp
  have hn1 : 0 ≤ h+1 := Rat.le_of_lt hp1
  have hj1 : 0 ≤ j+1 := by grind
  have hjm : 0 ≤ j-1 := by grind
  have hvn : 0 ≤ 1-v := by grind
  have hd2 : 0 ≤ 2-d := by grind
  have h3 : 0 ≤ 1-v*(1-d)^2 := by
    have H3 := Rat.mul_nonneg hd hd2
    have H2 : 0 ≤ 1-(1-d)^2 := by grind
    have H4 := Rat.mul_nonneg hv H2
    grind
  have h4 := Rat.mul_nonneg (Rat.mul_nonneg ht hd) hvn
  have h5 : 0 < 1-2*t*v*d := by grind
  have h6 := Rat.mul_pos (Rat.mul_pos hp hp1) h5
  have h7 := Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg (by decide : (0:Rat) ≤ 2) hn) ht) hjm) hvn
  have h8 := Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg hn ht) hv) hn1) hj1) (square_nonneg d)
  have h9 := Rat.mul_nonneg (square_nonneg j) (square_nonneg (1-v*(1-d)))
  have h10 := Rat.mul_nonneg (Rat.mul_nonneg hn hvn) h3
  have h11 := Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg hn (square_nonneg j)) hv) (square_nonneg d)
  have h12 := Rat.mul_nonneg (square_nonneg t) (Rat.add_nonneg (Rat.add_nonneg h9 h10) h11)
  grind

#print axioms quadratic_piece
#print axioms gap_identity
#print axioms AMGM_quarter
#print axioms first_gap
#print axioms gap_positive
end StarReal114
