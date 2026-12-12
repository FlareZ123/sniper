import Std

/-! Exact scalar identities and inequalities for the uniform Fox-Wright
large-zero theorem.  The analytic contour, convolution and zero counting
arguments are proved in the accompanying manuscript, not by these checks. -/
namespace GapUniform12

theorem slope_balance (a c k : Rat) (h : k = 1 + c - a) :
    c + 1 - a - k = 0 := by grind

theorem shift_balance (r d b : Rat) (h : b = d + (3-r)/2) :
    (1/2-(d+1)) + (1/2-1) - r*(1/2-1) - (1/2-b) = 0 := by grind

theorem stirling_balance (r d b : Rat) (h : b = d + (3-r)/2) :
    r/2 + (b-1/2) - (d+1/2) - 1/2 = 0 := by grind

theorem beta_one (d b : Rat) (hd : d=0) (h : b=d+(3-1)/2) : b=1 := by grind

theorem beta_two (d b : Rat) (hd0 : 0 ≤ d) (hd1 : d ≤ 1/2)
    (h : b=d+(3-2)/2) : 1/2 ≤ b ∧ b ≤ 1 := by grind

theorem grid_positive (j p q : Rat) (hj : 1 ≤ j) (hp : p ≤ 1/2) (hq : 0 < q) :
    0 < (j-p)/q := by
  have h : 0 < j-p := by grind
  exact Rat.mul_pos h (Rat.inv_pos.mpr hq)

theorem winding (j p q R : Rat) (hq : q ≠ 0) (h : R=(j-p)/q) :
    2*(R*q+p)=2*j := by
  have he : (j-p)/q*q=j-p := Rat.div_mul_cancel hq
  grind

theorem damped_real_part (x y w : Rat) (hxy : x ≤ y) (hy : 0 ≤ y)
    (hw0 : 0 ≤ w) (hw1 : w ≤ 1) : w*x-y ≤ 0 := by
  have ha := Rat.mul_nonneg hw0 (show 0 ≤ y-x by grind)
  have hb := Rat.mul_nonneg (show 0 ≤ 1-w by grind) hy
  grind

theorem envelope (R w : Rat) (hR : 1 ≤ R) (hw : w ≤ 1) :
    1+w*R ≤ 2*R := by
  have h := Rat.mul_nonneg (show 0 ≤ 1-w by grind) (show 0 ≤ R by grind)
  grind

/-- q a is the amount of gap absorbed by q additional copies of a. -/
theorem gap_lift_one (a g q : Rat) (_ha : 0 < a) (hlo : q*a ≤ g-1)
    (hhi : g-1 < (q+1)*a) :
    g-1 < (q+1)*a ∧ (q+1)*a ≤ g-1+a ∧
      1 ≤ g-q*a ∧ g-q*a < 1+a := by grind

/-- Two independent Gauss lifts absorb a prescribed split of the gap. -/
theorem gap_lift_two (a b u v g q r : Rat) (h : g-1=u+v)
    (hqa : q*a ≤ u) (hqa' : u < (q+1)*a)
    (hrb : r*b ≤ v) (hrb' : v < (r+1)*b) :
    u < (q+1)*a ∧ (q+1)*a ≤ u+a ∧
    v < (r+1)*b ∧ (r+1)*b ≤ v+b ∧
    1 ≤ g-q*a-r*b ∧ g-q*a-r*b < 1+a+b := by grind

#print axioms slope_balance
#print axioms shift_balance
#print axioms stirling_balance
#print axioms beta_one
#print axioms beta_two
#print axioms grid_positive
#print axioms winding
#print axioms damped_real_part
#print axioms envelope
#print axioms gap_lift_one
#print axioms gap_lift_two
end GapUniform12
