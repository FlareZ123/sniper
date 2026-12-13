import Std.Tactic

-- Exact scalar loss identity, before applying positivity bounds.
theorem trim_deficit_identity (a b c d : Rat) :
    1-a*b*c*d = (1-a)+a*(1-b)+a*b*(1-c)+a*b*c*(1-d) := by
  grind

-- Local product trim never increases a nonnegative edge weight.
theorem trim_edge_nonincrease (w a b c d : Rat)
    (hw : 0 <= w) (ha : 0 <= a ∧ a <= 1) (hb : 0 <= b ∧ b <= 1)
    (hc : 0 <= c ∧ c <= 1) (hd : 0 <= d ∧ d <= 1) :
    w*a*b*c*d <= w := by
  have hwa := Rat.mul_nonneg hw ha.1
  have hwab := Rat.mul_nonneg hwa hb.1
  have hwabc := Rat.mul_nonneg hwab hc.1
  have stepD := Rat.mul_le_mul_of_nonneg_left hd.2 hwabc
  have stepC := Rat.mul_le_mul_of_nonneg_left hc.2 hwab
  have stepB := Rat.mul_le_mul_of_nonneg_left hb.2 hwa
  have stepA := Rat.mul_le_mul_of_nonneg_left ha.2 hw
  simp only [Rat.mul_one] at stepD stepC stepB stepA
  exact Rat.le_trans stepD (Rat.le_trans stepC (Rat.le_trans stepB stepA))

-- The three artificial marginals are restored by the product reset.
theorem product_reset (a B C D : Rat) (hD : D ≠ 0)
    (hB : B=D) (hC : C=D) : a*B*C/(D*D)=a := by
  subst B C
  grind

-- The new exponent budget for robust prime averaging:
-- t<=n^(17/24), so t^2/n^(3/2)<=n^(-1/12).
theorem deletion_exponent : (2:Int)*17-36 = -2 := by decide

-- Marked-token weight exponents telescope over resets and selection,
-- canceling the cube in the survival factor; remaining denominator is N_*.
theorem token_exponents : (2:Int)-3 = -1 := by decide

#print axioms trim_deficit_identity
#print axioms trim_edge_nonincrease
#print axioms product_reset
#print axioms deletion_exponent
#print axioms token_exponents
