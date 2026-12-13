import Std

namespace LocalCompression79

-- Algebraic compression of two incomparable incidence columns.
-- P and Q are the products of the exclusive-row factors at two labels;
-- w is the common nonnegative factor, invariant under swapping labels.
theorem compression_swap (pa pb qa qb w : Rat)
    (hp : pa <= pb) (hq : qa <= qb) (hw : 0 <= w) :
    w * (pa * qb + pb * qa) <= w * (pa * qa + pb * qb) := by
  have h1 : 0 <= pb-pa := by grind
  have h2 : 0 <= qb-qa := by grind
  have h := Rat.mul_nonneg h1 h2
  have h3 : pa * qb + pb * qa <= pa * qa + pb * qb := by grind
  exact Rat.mul_le_mul_of_nonneg_left h3 hw

theorem compression_potential (a b c : Int) (ha : 0 < a) (hb : 0 < b) :
    (a+c)^2 + (b+c)^2 < (a+b+c)^2+c^2 := by
  have hp := Int.mul_pos ha hb
  have h : (a+b+c)^2+c^2 - ((a+c)^2+(b+c)^2) = 2*a*b := by grind
  have h2 : 0 < 2*(a*b) := Int.mul_pos (by decide) hp
  grind

theorem rat_pow_mono (a b : Rat) (ha : 0 <= a) (hab : a <= b) (n : Nat) :
    a^n <= b^n := by
  have hb : 0 <= b := Rat.le_trans ha hab
  induction n with
  | zero => simp
  | succ n ih =>
    rw [Rat.pow_succ, Rat.pow_succ]
    exact Rat.le_trans (Rat.mul_le_mul_of_nonneg_right ih ha)
      (Rat.mul_le_mul_of_nonneg_left hab (Rat.pow_nonneg hb))

theorem rat_pow_add (x : Rat) (a b : Nat) : x^(a+b) = x^a*x^b := by
  induction b with
  | zero => simp
  | succ b ih =>
    rw [Nat.add_succ, Rat.pow_succ, Rat.pow_succ, ih]
    grind

-- Endpoint split: for r=a+1, s=b+1 the extremal symmetrized
-- product is the (1,r+s-1) split, with no numerical approximation.
theorem endpoint_split (x y : Rat) (hx : 0 <= x) (hy : 0 <= y) (a b : Nat) :
    x^(a+1)*y^(b+1)+x^(b+1)*y^(a+1) <=
    x*y^(a+b+1)+x^(a+b+1)*y := by
  have h : 0 <= (x^a-y^a)*(x^b-y^b) := by
    rcases (Rat.le_total : x <= y ∨ y <= x) with hxy | hyx
    · have h1 := rat_pow_mono x y hx hxy a
      have h2 := rat_pow_mono x y hx hxy b
      have h3 : 0 <= (y^a-x^a)*(y^b-x^b) := Rat.mul_nonneg (by grind) (by grind)
      grind
    · exact Rat.mul_nonneg (by have := rat_pow_mono y x hy hyx a; grind)
        (by have := rat_pow_mono y x hy hyx b; grind)
  have h2 : x^a*y^b+x^b*y^a <= x^a*x^b+y^a*y^b := by grind
  have h3 := Rat.mul_le_mul_of_nonneg_left h2 (Rat.mul_nonneg hx hy)
  rw [Rat.pow_succ, Rat.pow_succ, Rat.pow_succ, Rat.pow_succ,
      Rat.pow_succ, Rat.pow_succ, rat_pow_add, rat_pow_add]
  grind

-- Cleared-denominator evaluation of the exact extremal probability.
theorem sharp_gap_numerator (d : Int) :
    d*(d+1)*(2*d-1)*(2*d+1) -
      ((d+1)*(2*d-1)*(2*d+1) + (d-1)*(2*d-1)*(2*d+1) +
       (d-1)^2*(d+1)*(2*d+1) + (d-1)^2*(d+1)*(2*d-1))
      = 3*d*(d-1) := by grind

-- The strict gap in the triangle-neighborhood case is at least the
-- compression gap. This is the cross-multiplied positive-denominator check.
theorem triangle_dominates (d : Int) (hd : 2 <= d) :
    3*d*(d-1) <= 2*(d+1)*(2*d+1) := by
  have hp : 0 <= d*d := Int.mul_nonneg (by omega) (by omega)
  grind

theorem improves_old_gap (d : Int) (hd : 2 <= d) :
    2*(d+1) < 6*d*(d-1) := by
  have hp : 0 <= (d-2)*d := Int.mul_nonneg (by omega) (by omega)
  grind

#print axioms compression_swap
#print axioms compression_potential
#print axioms rat_pow_mono
#print axioms rat_pow_add
#print axioms endpoint_split
#print axioms sharp_gap_numerator
#print axioms triangle_dominates
#print axioms improves_old_gap
end LocalCompression79
