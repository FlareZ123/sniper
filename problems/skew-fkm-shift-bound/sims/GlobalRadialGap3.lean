import Std

namespace GlobalRadialGap3
set_option maxRecDepth 8192
set_option maxHeartbeats 1000000

-- Rational inequalities are checked after multiplying by positive denominators.
theorem root_upper_1 : (11 : Nat)^11 < 7^14 := by decide
theorem root_upper_2 : (15 : Nat)^45 * 8^192 < 9^54 * 5^80 * 14^112 := by decide
theorem log_lower_margin_zero :
  (5*56*11*17*13 + 6*81*17*13 : Int) - 2*81*11*17*13 -
    16*81*11*13 - 12*81*11*17 = 27172 ∧
  (81*11*17*13 : Nat) = 196911 ∧ 0 < (27172 : Nat) := by decide
theorem log_lower_margin_alpha :
  (5*56*26 : Int)-89*81 = 71 ∧ (81*26 : Nat)=2106 ∧ 0 < (71 : Nat) := by decide
theorem argument_bounds : (17 : Nat)*13^2 > 56*7^2 ∧
  4*(5+7)*13^2 > 32*5*7^2 ∧ (7 : Nat)^2 < 2*5^2 := by decide
theorem tail_sign_root_bracket :
  (2 : Nat)*(6-1)^2 > (6+1)^2 ∧
  (2 : Nat)*(5-1)^2 < (5+1)^2 := by decide
theorem arbitrary_shift_relation (C a t s : Int) :
  C*(t+a*s)=(C-a)*t+a*(t+C*s) := by
  have h : C*(a*s)=a*(C*s) := by
    rw [← Int.mul_assoc, Int.mul_comm C a, Int.mul_assoc]
  simp only [Int.mul_add, Int.sub_mul, h]
  omega
theorem arbitrary_shift_carry (C a t s M : Int) :
  C*(t+a*s)*M=((C-a)*t+a*(t+C*s))*M := by rw [arbitrary_shift_relation]
theorem interior_cost_drop (C a b : Nat) (ha : a ≤ C) (hb : 0 < b) :
  (C-a)*(b-1)+a*(b-1)+C = C*b := by
  have h1 : C-a+a=C := Nat.sub_add_cancel ha
  have h2 : b-1+1=b := by omega
  calc
    (C-a)*(b-1)+a*(b-1)+C = (C-a+a)*(b-1)+C := by rw [Nat.add_mul]
    _ = C*(b-1)+C := by rw [h1]
    _ = C*(b-1+1) := by rw [Nat.mul_add,Nat.mul_one]
    _ = C*b := by rw [h2]
theorem odd_index_max (j : Nat) : j ≤ 4^(j-1) := by
  cases j with
  | zero => simp
  | succ k =>
    induction k with
    | zero => decide
    | succ k ih =>
      simp only [Nat.succ_sub_one] at *
      have h := Nat.mul_le_mul_right 4 ih
      rw [Nat.pow_succ]
      omega

end GlobalRadialGap3
#print axioms GlobalRadialGap3.root_upper_1
#print axioms GlobalRadialGap3.root_upper_2
#print axioms GlobalRadialGap3.log_lower_margin_zero
#print axioms GlobalRadialGap3.log_lower_margin_alpha
#print axioms GlobalRadialGap3.argument_bounds
#print axioms GlobalRadialGap3.tail_sign_root_bracket
#print axioms GlobalRadialGap3.arbitrary_shift_carry
#print axioms GlobalRadialGap3.interior_cost_drop
#print axioms GlobalRadialGap3.odd_index_max
