import Std
namespace WeightMonotone126
set_option maxHeartbeats 0
set_option maxRecDepth 10000

theorem shiftRatio (c t : Rat) (hc : 0 < c) (ht : c <= t)
    (hd : t-c <= c*c) : t*(1-c) < c*(1+t) := by
  have h1 := Rat.mul_le_mul_of_nonneg_left ht (by grind : 0 <= c)
  have h2 := Rat.mul_pos hc hc
  grind
#print axioms shiftRatio

theorem higherDifference (c t k : Rat) :
  (k-c)*(1+t)-(k+t)*(1-c)=(k-1)*(c+t) := by grind
#print axioms higherDifference

theorem productComplement (x y : Rat) (_hx : 0 <= x) (hX : x <= 1)
    (_hy : 0 <= y) (hY : y <= 1) :
    1-x*y <= (1-x)+(1-y) := by
  have hh := Rat.mul_nonneg (by grind : 0 <= 1-x) (by grind : 0 <= 1-y)
  grind
#print axioms productComplement

theorem pow_range (x : Rat) (h0 : 0 <= x) (h1 : x <= 1) (n : Nat) :
    0 <= x^n ∧ x^n <= 1 := by
  induction n with
  | zero => simp <;> grind
  | succ n ih =>
    rw [Rat.pow_succ]
    have hp := Rat.mul_nonneg ih.1 h0
    have hb := Rat.mul_le_mul_of_nonneg_right ih.2 h0
    constructor <;> grind

theorem powComplement (x : Rat) (h0 : 0 <= x) (h1 : x <= 1) (n : Nat) :
    1-x^n <= (n:Rat)*(1-x) := by
  induction n with
  | zero => simp <;> grind
  | succ n ih =>
    rw [Rat.pow_succ]
    have hh := productComplement (x^n) x (pow_range x h0 h1 n).1 (pow_range x h0 h1 n).2 h0 h1
    grind
#print axioms powComplement

theorem geometricMargin : (3:Rat)/4 < 4/5 ∧ (4:Rat)/5 < 5/6 ∧ (5:Rat)/6 < 1 := by decide +kernel
#print axioms geometricMargin
end WeightMonotone126
