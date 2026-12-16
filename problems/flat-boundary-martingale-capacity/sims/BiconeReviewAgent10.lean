import BiconeAgent102
open BiconeAgent102

theorem negative_order (p b x y : Rat) (hb : 0 <= b)
    (hxy : x <= y) (hy : y < 0) :
    phi p b x * (-y) <= phi p b y * (-x) := by
  have hpos : 0 < -y := by grind
  have hle : -y <= -x := by grind
  have h := positive_order (-p) b (-y) (-x) hb hpos hle
  have hpx : (-p) * (-x) = p * x := by grind
  have hpy : (-p) * (-y) = p * y := by grind
  simpa [phi, hpx, hpy] using h

theorem rat_pow_mono_nonneg (a b : Rat) (ha : 0 <= a)
    (hab : a <= b) (n : Nat) : a^n <= b^n := by
  induction n with
  | zero => simp
  | succ n ih =>
      change a^(n+1) <= b^(n+1)
      rw [Rat.pow_succ, Rat.pow_succ]
      calc
        a^n * a <= b^n * a := Rat.mul_le_mul_of_nonneg_right ih ha
        _ <= b^n * b := Rat.mul_le_mul_of_nonneg_left hab (Rat.pow_nonneg (Rat.le_trans ha hab))

theorem likelihood_power (A B x y : Rat) (hA : 0 < A) (hB : 0 <= B)
    (hxy : x <= y) (hxA : A < x) (n : Nat) :
    ((y+B)*(x-A))^n <= ((x+B)*(y-A))^n := by
  have hbase := likelihood_factor A B x y (Rat.add_nonneg (Rat.le_of_lt hA) hB) hxy
  have hyB : 0 <= y+B := by grind
  have hxA' : 0 <= x-A := by grind
  have hnonneg : 0 <= (y+B)*(x-A) := Rat.mul_nonneg hyB hxA'
  exact rat_pow_mono_nonneg _ _ hnonneg hbase n

theorem rational_asymmetric_flat_point :
    (439/359 : Rat) ≠ 287/359 ∧
    (439/359 : Rat)^2 + (287/359 : Rat)^2
      + 6*(439/359)*(287/359) = 8 := by
  constructor <;> grind

#print axioms negative_order
#print axioms rat_pow_mono_nonneg
#print axioms likelihood_power
#print axioms rational_asymmetric_flat_point
